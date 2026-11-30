# Class 2: Storage with Azurite (free, on your machine)

**Azure for Beginners · Coraxshift DevOps Academy** · ⏱️ 3 hours

## 👋 Welcome

Today you practise Azure storage without an Azure account and without spending anything. Azurite is Microsoft's own storage emulator: it speaks the same language as Azure Blob storage, on your own laptop.

> 📖 **From my café:** before I bought a freezer, I practised with a cooler box. Same job, no electricity bill, and if I spoiled the ice I learned it for free. Azurite is the cooler box.

**By the end of this class you can:**

- Start Azurite with Docker
- Create a container and upload a file
- List what is inside, and read a file back
- Delete everything and prove it is gone

## Prerequisites

- Docker running
- The Azure CLI installed (it talks to Azurite too)

## Step 0: Start Azurite

**Why this matters:** the emulator must be running before any command can reach it.

**Run it:**

```bash
cd courses/14-azure-for-beginners/files
docker compose up -d
docker compose ps
```

**What you should see:**

```text
NAME      IMAGE                                  STATUS
azurite   mcr.microsoft.com/azure-storage/azurite:latest   Up (healthy)
```

**If yours looks different:** `port is already allocated` means something else uses 10000. Stop it, or change the ports in `docker-compose.yml` and `scripts/env.sh` together.

## Step 1: Load the connection string

**Why this matters:** every storage command needs to know which account to talk to. For Azurite it is a fixed, public, fake key.

**Run it:**

```bash
source scripts/env.sh
echo "$AZURITE_CONN" | cut -c1-60
```

**What you should see:**

```text
DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;Acc
```

## Step 2: Create a container

**Why this matters:** a container is a folder for blobs. The name must be lowercase.

```bash
az storage container create --name site --connection-string "$AZURITE_CONN"
```

**What you should see:**

```text
{
  "created": true
}
```

## Step 3: Upload a file

```bash
az storage blob upload --container-name site --name index.html --file site/index.html --connection-string "$AZURITE_CONN"
```

**What you should see:**

```text
Finished[########################################] 100.0000%
```

## Step 4: List and read back

```bash
az storage blob list --container-name site --connection-string "$AZURITE_CONN" --output table
```

```text
Name        Blob Type    Blob Tier    Length
----------  -----------  -----------  --------
index.html  BlockBlob    Hot          612
```

```bash
az storage blob download --container-name site --name index.html --file /tmp/back.html --connection-string "$AZURITE_CONN"
head -3 /tmp/back.html
```

You should see the first lines of the same HTML you uploaded.

## Step 5: Clean up

```bash
docker compose down -v
```

`-v` removes the stored data, so the next run starts empty.

## 🧠 Explain it back

Explain the difference between a container and a blob, using the café cooler box comparison. Two sentences.

## ✅ Quiz

1. What is Azurite, and who makes it?
2. Why is the Azurite account key safe to paste in a lesson?
3. What does `-v` do when you stop a compose stack?
4. Why must a container name be lowercase?
5. Which command proves an upload actually arrived?
