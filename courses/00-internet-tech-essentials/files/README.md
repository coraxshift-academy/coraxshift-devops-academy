# The code for this course

Everything in this folder runs as it is. Nothing to install beyond `curl` and `python3`, which are already in your Codespace.

## Prerequisites

- A terminal (Codespace, WSL2, or your own Linux)
- `curl` and `python3` (both present by default)

## Learning objectives

By the end of this folder you can:

1. Prove a website is reachable, and read its HTTP status code.
2. Explain the difference between a domain name and an IP address.
3. Check whether a specific port is open.
4. Say which of the four things (DNS, network, TLS, HTTP) failed, instead of guessing.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | A terminal on your own machine | Nothing, a Codespace gives you the terminal |
| Cost | $0 | $0 on the free Codespace tier |
| Commands | Exactly the same | Exactly the same |

## Step by step

### Step 1: Check your connection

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

### Step 2: Look up the IP address

```bash
./scripts/02-dns-lookup.sh example.com
```

Expected output:

```text
== Looking up: example.com ==
93.184.215.14
```

Your IP will differ. That is normal.

### Step 3: Check a port

```bash
./scripts/03-port-check.sh example.com 443
```

Expected output:

```text
== Checking example.com port 443 ==
example.com:443 is OPEN
```

### Step 4: Break it on purpose

```bash
./scripts/03-port-check.sh example.com 9999
```

Expected output:

```text
== Checking example.com port 9999 ==
example.com:9999 is CLOSED or blocked (...)
```

A closed port is not a broken internet. It means nothing is listening there.

## Cleanup

Nothing to clean. These scripts only read.

## What you learned

1. `curl -sI` asks for headers only, which proves reachability fast.
2. `%{http_code}` prints the status number so you can test it in a pipeline.
3. DNS turns a name into an IP. `dig +short` or Python's `getaddrinfo` both do it.
4. A socket connect test tells you if a port is open, without needing `nc`.
