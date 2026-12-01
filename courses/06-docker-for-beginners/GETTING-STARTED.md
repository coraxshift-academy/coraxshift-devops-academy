<div align="center">

# 🚀 Getting Started

**Docker for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets your practice computer ready. The short version: **open a Codespace on this repository and you are ready for Class 1.** Nothing to install on your own computer.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- A free GitHub account that has been **invited to this course repository**
- A GitHub Codespaces allowance (free accounts include monthly hours; check yours under GitHub **Settings → Billing**)
- Basic skills from the **Linux**, **Bash** and **Git and GitHub for Beginners** courses
- About 2 hours of focus per class

You do **not** need coding experience, a cloud account, a credit card or a powerful laptop.

## 🖥️ Step 1: Open your Codespace

1. Go to this repository on GitHub (**coraxshift-academy/coraxshift-devops-academy**) and sign in.
2. Click the green **Code** button, open the **Codespaces** tab, then click **Create codespace on main**.
3. Wait a minute or two. A VS Code editor opens in your browser with a terminal at the bottom.
4. In the terminal, run `pwd`. You should see `/workspaces/docker-for-beginners`.

> [!TIP]
> Next time, reopen the same Codespace from [github.com/codespaces](https://github.com/codespaces) instead of creating a new one, so your work is still there.

## 🔍 Step 2: Check your tools

Run these in the Codespace terminal:

```bash
git --version
docker version --format 'server {{.Server.Version}}'
```

You should see a Git version. Docker should show a server version. If either one fails, [Troubleshooting](course/troubleshooting.md) shows the fix.

## 🧭 Which terminal am I in?

This course uses the **Linux terminal in your Codespace**. Even if your own computer runs Windows, the Codespace is a Linux computer, so the commands work the same for everyone.

Do **not** paste these commands into Windows PowerShell or Command Prompt. They will not work there.

## 💼 Your portfolio

Use the `my-devops-portfolio` repository you created in the Git course. Your class notes and assignment go in a `docker/` folder there. Keep it **Private** until you have checked that it holds nothing personal.

You will **not** put your work in this course repository.

## 🔒 Safety first

- Keep forwarded ports **Private**.
- Keep passwords, tokens and `.env` files out of scripts, screenshots and Git.
- Read a command before you run anything that installs software, uses `sudo` or deletes data.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-images-and-containers.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Everything this course needs is in this folder. You do not need to write a Dockerfile from a blank page.

### Prerequisites

1. Docker Desktop or Docker Engine installed. Check with `docker --version`.
2. This folder open in your terminal.
3. No cloud account and no payment details.

### Learning objectives

By the end you can:

1. Read a Dockerfile and say what each line does.
2. Build an image and give it a name and a tag.
3. Run a container and reach it from your browser.
4. Read logs and check health.
5. Start the same app with compose.

### Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| Where Docker runs | Your laptop or Codespace | A cloud VM or managed container service |
| Cost | $0 | Billed by the hour |
| Commands | The same commands below | The same commands, then push the image to a registry |

Start local. Everything here costs nothing.

### What is in this folder

| Path | What it is |
|---|---|
| `app/app.py` | A small Python web app with a `/health` endpoint |
| `app/requirements.txt` | The Python packages the app needs |
| `app/Dockerfile` | The recipe that turns the app into an image |
| `docker-compose.yml` | Starts the app with one command |
| `nginx.conf` | A reverse proxy example |

### Step 1: Check Docker

**Run it:**

```bash
docker --version
```

**What you should see:**

```text
Docker version 27.3.1, build ce12230
```

Your version numbers will differ. What matters is that a version prints at all.

### Step 2: Read the Dockerfile before running it

**Run it:**

```bash
cat app/Dockerfile
```

**What you should see:**

```text
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python","app.py"]
```

Each line is one decision: start from Python, work in `/app`, install what the app needs, copy the code, open port 5000, run it.

### Step 3: Build the image

**Run it:**

```bash
docker build -t coraxshift-web:1.0 ./app
```

**What you should see, near the end:**

```text
Successfully built 9f2c1a7b3d55
Successfully tagged coraxshift-web:1.0
```

### Step 4: Run it and map the port

**Run it:**

```bash
docker run -d --name web -p 5000:5000 coraxshift-web:1.0
```

`-p 5000:5000` means "port 5000 on my machine goes to port 5000 in the container". Without it, the app runs but you cannot reach it.

**Check it:**

```bash
curl http://localhost:5000/health
```

**What you should see:**

```text
{"status":"healthy","timestamp":1732867200.123}
```

The timestamp will differ. `healthy` is the part that matters.

### Step 5: Read the logs

**Run it:**

```bash
docker logs web
```

**What you should see:**

```text
 * Running on http://0.0.0.0:5000
```

### Step 6: Break it on purpose

Stop the container, then run it again **without** the `-p` flag:

```bash
docker rm -f web
docker run -d --name web coraxshift-web:1.0
curl http://localhost:5000/health
```

The curl now fails with `Connection refused`, because the port is no longer published. This is the mistake almost everyone makes first. Put the flag back:

```bash
docker rm -f web
docker run -d --name web -p 5000:5000 coraxshift-web:1.0
```

### Step 7: The same thing with compose

```bash
docker compose up --build
```

**What you should see:**

```text
✔ Container files-web-1  Started
```

Then in a second terminal:

```bash
docker compose ps
```

You should see the service `web` with status `Up (healthy)`. The health check in `docker-compose.yml` is what produces the `healthy` word.

### Cleanup

```bash
docker compose down
docker rm -f web
docker rmi coraxshift-web:1.0
```

### What you learned

| Command | What it means |
|---|---|
| `docker build -t name:tag ./app` | Build an image from the folder `app`, and name it |
| `docker run -d --name web -p 5000:5000 image` | Start a container in the background, named `web`, with port 5000 published |
| `docker logs web` | Print what the app inside the container is saying |
| `curl http://localhost:5000/health` | Ask the app if it is healthy |
| `docker compose up --build` | Build and start everything in `docker-compose.yml` |
| `docker compose down` | Stop and remove what compose started |
| `docker rm -f web` | Delete the container named `web` even if it is running |
| `docker rmi image` | Delete the image |

### Cost

$0. Images and containers live on your own machine.
