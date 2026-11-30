# Class 3: Deploy a Website to Azure

**Azure for Beginners · Coraxshift DevOps Academy** · ⏱️ 3 hours

## 👋 Welcome

Today the same files leave your laptop and get a real public URL. This is the class that costs money if you forget to clean up, so we end with a delete.

> 📖 **From my café:** the day I moved from a cooler box to a real freezer, the risk changed. Same stock, but now the electricity bill was mine. Cloud is the freezer.

**By the end of this class you can:**

- Create a storage account that serves a website
- Upload your files and enable static website hosting
- Visit your own URL
- Delete the resource group and confirm the bill is zero

## Prerequisites

- Class 1 and class 2 finished
- A free Azure account, logged in with `az login`

## Step 0: Create the resource group

```bash
az group create --name coraxshift-site --location westeurope
```

## Step 1: Create a storage account

**Why this matters:** the account name must be globally unique, lowercase, 3 to 24 characters.

```bash
az storage account create --name coraxshiftsite123 --resource-group coraxshift-site --location westeurope --sku Standard_LRS --kind StorageV2 --allow-blob-public-access true
```

**What you should see:** JSON ending with `"provisioningState": "Succeeded"`.

**If yours looks different:** `StorageAccountAlreadyTaken` means the name is used worldwide. Add your initials and a number.

## Step 2: Enable static website hosting

```bash
az storage blob service-properties update --account-name coraxshiftsite123 --static-website --index-document index.html
```

## Step 3: Upload the site

```bash
az storage blob upload-batch --account-name coraxshiftsite123 -d '$web' -s site
```

**What you should see:**

```text
Finished[########################################] 100.0000%
```

## Step 4: Get the URL

```bash
az storage account show --name coraxshiftsite123 --resource-group coraxshift-site --query "primaryEndpoints.web" --output tsv
```

**What you should see:**

```text
https://coraxshiftsite123.z13.web.core.windows.net/
```

Open it. That is your website, on the internet, served from storage with no server.

## Step 5: Delete everything

```bash
az group delete --name coraxshift-site --yes --no-wait
```

**Why this matters:** a storage account holding a few files costs almost nothing, but the habit is the point. Professionals delete what they finish with.

## 🧠 Explain it back

A shop owner asks: "If there is no server, where does my website live?" Answer in three sentences.

## ✅ Quiz

1. Why must a storage account name be globally unique?
2. What does `$web` mean in the upload command?
3. What does `--index-document` do?
4. Which single command removes the website and everything with it?
5. What is the difference between Azurite and a real storage account?
