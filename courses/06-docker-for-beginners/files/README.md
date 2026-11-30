# Docker for Beginners: the code

Everything this course needs is in this folder. You do not need to write a Dockerfile from a blank page.

## Prerequisites

1. Docker Desktop or Docker Engine installed. Check with `docker --version`.
2. This folder open in your terminal.
3. No cloud account and no payment details.

## Learning objectives

By the end you can:

1. Read a Dockerfile and say what each line does.
2. Build an image and give it a name and a tag.
3. Run a container and reach it from your browser.
4. Read logs and check health.
5. Start the same app with compose.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| Where Docker runs | Your laptop or Codespace | A cloud VM or managed container service |
| Cost | $0 | Billed by the hour |
| Commands | The same commands below | The same commands, then push the image to a registry |

Start local. Everything here costs nothing.

## What is in this folder

| Path | What it is |
|---|---|
| `app/app.py` | A small Python web app with a `/health` endpoint |
| `app/requirements.txt` | The Python packages the app needs |
| `app/Dockerfile` | The recipe that turns the app into an image |
| `docker-compose.yml` | Starts the app with one command |
| `nginx.conf` | A reverse proxy example |

## Step 1: Check Docker

**Run it:**

```bash
docker --version
```

**What you should see:**

```text
Docker version 27.3.1, build ce12230
```

Your version numbers will differ. What matters is that a version prints at all.

## Step 2: Read the Dockerfile before running it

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

## Step 3: Build the image

**Run it:**

```bash
docker build -t coraxshift-web:1.0 ./app
```

**What you should see, near the end:**

```text
Successfully built 9f2c1a7b3d55
Successfully tagged coraxshift-web:1.0
```

## Step 4: Run it and map the port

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

## Step 5: Read the logs

**Run it:**

```bash
docker logs web
```

**What you should see:**

```text
 * Running on http://0.0.0.0:5000
```

## Step 6: Break it on purpose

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

## Step 7: The same thing with compose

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

## Cleanup

```bash
docker compose down
docker rm -f web
docker rmi coraxshift-web:1.0
```

## What you learned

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

## Cost

$0. Images and containers live on your own machine.
