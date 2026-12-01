<div align="center">

# 🚀 Getting Started

**Internet & Tech Essentials** · Coraxshift DevOps Academy

</div>

This page gets you ready in about 20 minutes. You need three things: a computer you can open a terminal on, a free GitHub account, and a place to save your work (your portfolio).

## ✅ What you need

- A computer with a modern web browser (Chrome, Edge, Firefox or Safari)
- An internet connection
- A free GitHub account ([create one here](https://github.com/signup)) that has been **invited to this course repository**
- About 2 hours of focus per class

You do **not** need coding experience, a credit card, or a powerful laptop.

## 💼 Step 1: Create your portfolio (your own folder online)

Your portfolio is where you keep your work, so you can show it to future employers or clients. It lives in **your** GitHub account, not in this course repository.

1. Sign in to GitHub and click the **+** at the top right, then **New repository**.
2. Name it `my-devops-portfolio`.
3. Choose **Private** for now. You can make it public later, once you have checked it contains nothing personal.
4. Tick **Add a README file**, then click **Create repository**.

When a lesson says **Push to your portfolio**, you will upload your files here: open the repository, click **Add file → Upload files**, drag your files in, then click **Commit changes**. You do not need to learn Git yet.

## 🖥️ Step 2: Open a terminal

A **terminal** is a window where you type instructions and the computer answers. Class 1 shows you how to open it on Windows, Mac and Linux. You do not need to do anything now.

## 🧰 Step 3: VS Code (needed in Class 2)

VS Code is a free editor where you will write and read files. Choose **one** way:

- **Easiest, nothing to install:** use a free online editor. Go to [github.com/codespaces/new](https://github.com/codespaces/new), choose the **Blank** template, and click **Create codespace**. A VS Code editor opens in your browser. (Free accounts include monthly hours. Check yours under GitHub **Settings → Billing**.)
- **On your own computer:** download VS Code from [code.visualstudio.com](https://code.visualstudio.com/download) and install it like any other app.

## 🔒 Safety first

- Keep passwords, tokens and keys out of screenshots, AI tools and your portfolio.
- Blur your username and other personal details if you share a screenshot.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-how-the-internet-works.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Everything in this folder runs as it is. Nothing to install beyond `curl` and `python3`, which are already in your Codespace.

### Prerequisites

- A terminal (Codespace, WSL2, or your own Linux)
- `curl` and `python3` (both present by default)

### Learning objectives

By the end of this folder you can:

1. Prove a website is reachable, and read its HTTP status code.
2. Explain the difference between a domain name and an IP address.
3. Check whether a specific port is open.
4. Say which of the four things (DNS, network, TLS, HTTP) failed, instead of guessing.

### Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | A terminal on your own machine | Nothing, a Codespace gives you the terminal |
| Cost | $0 | $0 on the free Codespace tier |
| Commands | Exactly the same | Exactly the same |

### Step by step

#### Step 1: Check your connection

```bash
cd courses/00-internet-tech-essentials/files
./scripts/01-check-connection.sh
```

Expected output:

```text
== Requesting https://example.com ==
HTTP/1.1 200 OK
content-type: text/html; charset=UTF-8
HTTP status: 200
Time taken:  0.123456 seconds
```

#### Step 2: Look up the IP address

```bash
./scripts/02-dns-lookup.sh example.com
```

Expected output:

```text
== Looking up: example.com ==
93.184.215.14
```

Your IP will differ. That is normal.

#### Step 3: Check a port

```bash
./scripts/03-port-check.sh example.com 443
```

Expected output:

```text
== Checking example.com port 443 ==
example.com:443 is OPEN
```

#### Step 4: Break it on purpose

```bash
./scripts/03-port-check.sh example.com 9999
```

Expected output:

```text
== Checking example.com port 9999 ==
example.com:9999 is CLOSED or blocked (...)
```

A closed port is not a broken internet. It means nothing is listening there.

### Cleanup

Nothing to clean. These scripts only read.

### What you learned

1. `curl -sI` asks for headers only, which proves reachability fast.
2. `%{http_code}` prints the status number so you can test it in a pipeline.
3. DNS turns a name into an IP. `dig +short` or Python's `getaddrinfo` both do it.
4. A socket connect test tells you if a port is open, without needing `nc`.
