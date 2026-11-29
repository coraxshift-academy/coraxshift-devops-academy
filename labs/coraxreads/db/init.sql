CREATE TABLE IF NOT EXISTS books (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title text NOT NULL,
    author text NOT NULL,
    price_cents integer NOT NULL CHECK (price_cents >= 0)
);

CREATE TABLE IF NOT EXISTS users (
    id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username text UNIQUE NOT NULL,
    password_hash text NOT NULL,
    created_at timestamp with time zone DEFAULT current_timestamp
);

CREATE TABLE IF NOT EXISTS user_books (
    user_id integer REFERENCES users(id) ON DELETE CASCADE,
    book_id integer REFERENCES books(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, book_id)
);

INSERT INTO books (title, author, price_cents)
VALUES
    ('The Little Bookshop', 'A. Reader', 1299),
    ('Reliable Releases', 'D. Operator', 1899),
    ('The Patient Penguin', 'C. Learner', 999),
    ('DevOps Foundations', 'J. DevOps', 2499),
    ('Container Mastery', 'K. Docker', 1999),
    ('Kubernetes in Action', 'L. Kube', 2999),
    ('Secure Systems Design', 'S. Security', 2199),
    ('Node.js Microservices', 'N. Express', 1699)
ON CONFLICT DO NOTHING;
