# 🚀 Getting Started

This page is the same for every Coraxshift course: open a workspace, check your tools, then start class 1.

## ✅ What you need

1. A computer with a terminal. Windows users: WSL2 Ubuntu.
2. Docker Desktop or Docker Engine, running.
3. The Azure CLI. On Ubuntu or WSL2:

```bash
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
```

4. A free Azure account, for class 3 only. Everything in class 2 runs without one.

## 🖥️ Step 1: open your workspace

```bash
cd ~
git clone https://github.com/coraxshift-academy/coraxshift-devops-academy.git
cd coraxshift-devops-academy/courses/14-azure-for-beginners/files
```

## 🔍 Step 2: check your tools

```bash
az version
docker --version
```

Expected output:

```text
{
  "azure-cli": "2.65.0",
  ...
}
Docker version 27.3.1, build ce12230
```

Your version numbers will differ. What matters is that both commands answer.

## 🧭 Which terminal am I in?

If you are in a GitHub Codespace, Docker is already installed. Install the Azure CLI with the curl command above.

## 💼 Your portfolio

Each class ends with something you can screenshot: a resource group, a container of blobs, a live URL. Keep them in a folder called `azure-evidence`.

## 🔒 Safety first

- Never commit a real connection string or key. The Azurite key in this course is a well-known fake for a local emulator.
- Always finish with the cleanup script. `az group delete --yes` removes everything inside the group.

## ➡️ Ready?

Open [`course/00-overview.md`](course/00-overview.md) and start class 1.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Everything this course needs is in this folder. You do not type long Azure commands from memory.

### Prerequisites

1. A terminal (Windows: WSL2 Ubuntu).
2. Docker, running. Check with `docker ps`.
3. The Azure CLI: `curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash`
4. For class 3 only: a free Azure account, logged in with `az login`.

### Learning objectives

- Run Azure storage commands against a local emulator for free
- Create a container, upload a file, list it, read it back
- Repeat the same work against a real Azure storage account
- Delete everything so the bill returns to zero

### Two ways to run this course

| | Local with Azurite (free) | Real Azure |
|---|---|---|
| Account | Not needed | Free tier |
| Cost | $0 | $0 inside the free tier, if you clean up |
| Covers | Containers, blobs, upload, list, download | Everything, including website hosting |
| Auth flag | `--connection-string "$AZURITE_CONN"` | `--account-name <name>` |
| Cleanup | `docker compose down -v` | `az group delete --name <group> --yes` |

### What is in this folder

| Path | What it is |
|---|---|
| `docker-compose.yml` | Azurite, Microsoft's storage emulator, on ports 10000 to 10002 |
| `scripts/env.sh` | The fake Azurite account and connection string |
| `scripts/00-check.sh` | Confirms the CLI, Docker and the emulator port |
| `scripts/01-create-container.sh` | Creates the `site` container |
| `scripts/02-upload.sh` | Uploads `site/index.html` |
| `scripts/03-read-it-back.sh` | Lists blobs, downloads one, prints its first lines |
| `scripts/04-cleanup.sh` | Deletes the container, stops Azurite, removes its data |
| `site/index.html` | The page you upload |

### Step by step

#### 1. Check your tools

```bash
./scripts/00-check.sh
```

Expected output:

```text
== Azure CLI ==
azure-cli  2.65.0
== Docker ==
Docker version 27.3.1, build ce12230
== Is Azurite listening on 10000? ==
no: start it with 'docker compose up -d' in this folder
```

#### 2. Start the emulator

```bash
docker compose up -d
docker compose ps
```

Expected output:

```text
NAME      IMAGE                                             STATUS
azurite   mcr.microsoft.com/azure-storage/azurite:latest     Up (healthy)
```

#### 3. Create the container

```bash
./scripts/01-create-container.sh
```

Expected output:

```text
{
  "created": true
}
```

#### 4. Upload the site

```bash
./scripts/02-upload.sh
```

Expected output:

```text
Finished[########################################] 100.0000%
```

#### 5. Read it back

```bash
./scripts/03-read-it-back.sh
```

Expected output:

```text
Name        Blob Type    Blob Tier    Length
----------  -----------  -----------  --------
index.html  BlockBlob    Hot          612
```

#### 6. Break it on purpose

Run the upload against a container you never created:

```bash
./scripts/02-upload.sh ghost
```

Expected output: `ContainerNotFound`. That error is the lesson. A storage command tells you which container is missing, so you fix the name, not the credentials.

#### 7. Clean up

```bash
./scripts/04-cleanup.sh
```

Expected output:

```text
Done. Nothing is left running and nothing is billing.
```

### The cloud path

Class 3 repeats this against a real account. Same commands, three differences:

1. Replace `--connection-string "$AZURITE_CONN"` with `--account-name <your-account>`.
2. Turn on website hosting: `az storage blob service-properties update --account-name <name> --static-website --index-document index.html`
3. Upload to the website container: `az storage blob upload-batch --account-name <name> -d '$web' -s site`

Cleanup changes from `docker compose down -v` to `az group delete --name <group> --yes`.

### What you learned

| Command | What it does |
|---|---|
| `docker compose up -d` | Starts Azurite in the background |
| `az storage container create` | Makes a folder for blobs |
| `az storage blob upload` | Puts one file in a container |
| `az storage blob list` | Shows what is inside |
| `az storage blob download` | Pulls a file back out |
| `az storage container delete` | Removes a container and its blobs |
| `docker compose down -v` | Stops the emulator and deletes its stored data |

### Cost

$0. Azurite runs on your machine. The Azure path stays at $0 inside the free tier as long as you delete the resource group.

### Credit

Course structure and code by Coraxshift DevOps Academy.
