"use strict";

const express = require("express");
const path = require("node:path");
const crypto = require("node:crypto");

function hashPassword(password) {
  const salt = crypto.randomBytes(16).toString("hex");
  const derivedKey = crypto.scryptSync(password, salt, 64);
  return `${salt}:${derivedKey.toString("hex")}`;
}

function verifyPassword(password, storedHash) {
  try {
    const [salt, key] = storedHash.split(":");
    if (!salt || !key) return false;
    const derivedKey = crypto.scryptSync(password, salt, 64);
    return crypto.timingSafeEqual(Buffer.from(key, "hex"), derivedKey);
  } catch {
    return false;
  }
}

function parseCookies(req) {
  const list = {};
  const cookieHeader = req.headers?.cookie;
  if (!cookieHeader) return list;
  cookieHeader.split(";").forEach((cookie) => {
    let [name, ...rest] = cookie.split("=");
    name = name?.trim();
    if (!name) return;
    let value = rest.join("=").trim();
    if (value.startsWith('"') && value.endsWith('"')) {
      value = value.slice(1, -1);
    }
    try {
      list[name] = decodeURIComponent(value);
    } catch {
      list[name] = value;
    }
  });
  return list;
}

function createApp(pool) {
  const app = express();
  app.use(express.json({ limit: "10kb" }));
  app.use(express.static(path.join(__dirname, "public")));

  // In-memory session store: token -> { userId, username }
  const sessions = new Map();

  // Middleware to attach user if authenticated
  async function authMiddleware(req, res, next) {
    const cookies = parseCookies(req);
    const token = cookies.session_token || req.headers["x-session-token"];
    if (token && sessions.has(token)) {
      req.user = sessions.get(token);
    }
    next();
  }

  app.use(authMiddleware);

  // Health check
  app.get("/health", async (_request, response) => {
    try {
      await pool.query("SELECT 1");
      response.json({ status: "ok" });
    } catch (error) {
      console.error("Health check could not reach the database:", error.code || "unknown");
      response.status(503).json({ status: "unavailable" });
    }
  });

  // Get all books
  app.get("/api/books", async (_request, response) => {
    try {
      const result = await pool.query(
        "SELECT id, title, author, price_cents FROM books ORDER BY id",
      );
      response.json(result.rows);
    } catch (error) {
      console.error("Book list query failed:", error.code || "unknown");
      response.status(503).json({ error: "Book catalog is temporarily unavailable" });
    }
  });

  // Add a new book (requires login)
  app.post("/api/books", async (request, response) => {
    if (!request.user) {
      return response.status(401).json({ error: "Authentication required" });
    }
    const { title, author, price_cents } = request.body;
    if (!title || typeof title !== "string" || !author || typeof author !== "string" || typeof price_cents !== "number" || price_cents < 0) {
      return response.status(400).json({ error: "Invalid book details: title, author, and non-negative price_cents are required" });
    }
    try {
      const result = await pool.query(
        "INSERT INTO books (title, author, price_cents) VALUES ($1, $2, $3) RETURNING id, title, author, price_cents",
        [title.trim(), author.trim(), Math.round(price_cents)]
      );
      response.status(201).json(result.rows[0]);
    } catch (error) {
      console.error("Failed to add book:", error);
      response.status(500).json({ error: "Failed to add book" });
    }
  });

  // Register user
  app.post("/api/register", async (request, response) => {
    const { username, password } = request.body;
    if (!username || typeof username !== "string" || username.trim().length < 3 || !password || typeof password !== "string" || password.length < 6) {
      return response.status(400).json({ error: "Username (min 3 chars) and password (min 6 chars) are required" });
    }
    const cleanUsername = username.trim().toLowerCase();
    try {
      const existing = await pool.query("SELECT id FROM users WHERE username = $1", [cleanUsername]);
      if (existing.rows.length > 0) {
        return response.status(409).json({ error: "Username already taken" });
      }
      const passwordHash = hashPassword(password);
      const result = await pool.query(
        "INSERT INTO users (username, password_hash) VALUES ($1, $2) RETURNING id, username",
        [cleanUsername, passwordHash]
      );
      const user = result.rows[0];
      const token = crypto.randomBytes(32).toString("hex");
      sessions.set(token, { id: user.id, username: user.username });

      response.setHeader("Set-Cookie", `session_token=${token}; HttpOnly; Path=/; SameSite=Lax; Max-Age=86400`);
      response.status(201).json({ id: user.id, username: user.username, token });
    } catch (error) {
      console.error("Registration failed:", error);
      response.status(500).json({ error: "Registration failed" });
    }
  });

  // Login user
  app.post("/api/login", async (request, response) => {
    const { username, password } = request.body;
    if (!username || !password) {
      return response.status(400).json({ error: "Username and password are required" });
    }
    const cleanUsername = username.trim().toLowerCase();
    try {
      const result = await pool.query("SELECT id, username, password_hash FROM users WHERE username = $1", [cleanUsername]);
      if (result.rows.length === 0) {
        return response.status(401).json({ error: "Invalid username or password" });
      }
      const user = result.rows[0];
      const valid = verifyPassword(password, user.password_hash);
      if (!valid) {
        return response.status(401).json({ error: "Invalid username or password" });
      }
      const token = crypto.randomBytes(32).toString("hex");
      sessions.set(token, { id: user.id, username: user.username });

      response.setHeader("Set-Cookie", `session_token=${token}; HttpOnly; Path=/; SameSite=Lax; Max-Age=86400`);
      response.json({ id: user.id, username: user.username, token });
    } catch (error) {
      console.error("Login failed:", error);
      response.status(500).json({ error: "Login failed" });
    }
  });

  // Get current user
  app.get("/api/me", (request, response) => {
    if (!request.user) {
      return response.status(401).json({ error: "Not authenticated" });
    }
    response.json(request.user);
  });

  // Logout
  app.post("/api/logout", (request, response) => {
    const cookies = parseCookies(request);
    const token = cookies.session_token || request.headers["x-session-token"];
    if (token) {
      sessions.delete(token);
    }
    response.setHeader("Set-Cookie", "session_token=; HttpOnly; Path=/; SameSite=Lax; Max-Age=0");
    response.json({ status: "logged_out" });
  });

  // Get user's books / library
  app.get("/api/user/books", async (request, response) => {
    if (!request.user) {
      return response.status(401).json({ error: "Authentication required" });
    }
    try {
      const result = await pool.query(
        `SELECT b.id, b.title, b.author, b.price_cents 
         FROM user_books ub 
         JOIN books b ON ub.book_id = b.id 
         WHERE ub.user_id = $1 
         ORDER BY b.id`,
        [request.user.id]
      );
      response.json(result.rows);
    } catch (error) {
      console.error("Failed to fetch user books:", error);
      response.status(500).json({ error: "Failed to fetch user library" });
    }
  });

  // Add book to user's library (claim/purchase)
  app.post("/api/user/books", async (request, response) => {
    if (!request.user) {
      return response.status(401).json({ error: "Authentication required" });
    }
    const { book_id } = request.body;
    const bookIdInt = Number.parseInt(book_id, 10);
    if (!Number.isInteger(bookIdInt) || bookIdInt <= 0) {
      return response.status(400).json({ error: "Valid book_id is required" });
    }
    try {
      // Verify book exists
      const bookCheck = await pool.query("SELECT id FROM books WHERE id = $1", [bookIdInt]);
      if (bookCheck.rows.length === 0) {
        return response.status(404).json({ error: "Book not found" });
      }

      await pool.query(
        "INSERT INTO user_books (user_id, book_id) VALUES ($1, $2) ON CONFLICT DO NOTHING",
        [request.user.id, bookIdInt]
      );
      response.status(201).json({ status: "added", book_id: bookIdInt });
    } catch (error) {
      console.error("Failed to add book to user library:", error);
      response.status(500).json({ error: "Failed to add book to library" });
    }
  });

  return app;
}

if (require.main === module) {
  const connectionString = process.env.DATABASE_URL;
  if (!connectionString) {
    console.error("DATABASE_URL is required. Copy .env.example to .env for local Compose.");
    process.exitCode = 1;
  } else {
    const { Pool } = require("pg");
    const pool = new Pool({ connectionString });
    const server = createApp(pool).listen(process.env.PORT || 3000, "0.0.0.0", () => {
      console.log(`CoraxReads listening on port ${process.env.PORT || 3000}`);
    });

    async function shutdown(signal) {
      console.log(`Received ${signal}; shutting down.`);
      server.close(async (error) => {
        await pool.end();
        if (error) {
          console.error("HTTP server shutdown failed.");
          process.exitCode = 1;
        }
      });
    }

    process.on("SIGTERM", () => shutdown("SIGTERM"));
    process.on("SIGINT", () => shutdown("SIGINT"));
  }
}

module.exports = { createApp };
