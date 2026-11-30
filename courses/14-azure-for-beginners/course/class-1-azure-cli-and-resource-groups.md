# Class 1: The Azure CLI and Resource Groups

**Azure for Beginners · Coraxshift DevOps Academy** · ⏱️ 2 hours

## 👋 Welcome

Today you learn how Azure is organised, and how to drive it from the terminal instead of clicking around a website.

> 📖 **From my café:** in 2007 every item in my cybercafe had a home. Cables in one box, mice in another, receipts in a third. If someone needed a mouse, they knew which box to open. A resource group is that box, for cloud resources.

**By the end of this class you can:**

- Explain what a subscription, a resource group and a resource are
- Install and log in with the Azure CLI
- Create a resource group, list it, and delete it
- Read a command's help page instead of memorising flags

## Prerequisites

- A terminal, and the Azure CLI installed
- A free Azure account (needed for this class only)

## Step 0: Check the CLI

**Why this matters:** you cannot drive a tool that is not there.

**Run it:**

```bash
az version
```

**What you should see:**

```text
{
  "azure-cli": "2.65.0",
  "azure-cli-core": "2.65.0",
  ...
}
```

**If yours looks different:** if you get `command not found`, install with the command in GETTING-STARTED.

## Step 1: Log in

**Why this matters:** the CLI has to know whose account it is spending.

**Run it:**

```bash
az login
```

A browser opens. Sign in. Back in the terminal you will see your subscriptions as JSON.

**What you should see:**

```text
[
  {
    "id": "00000000-0000-0000-0000-000000000000",
    "name": "Azure subscription 1",
    "state": "Enabled",
    ...
  }
]
```

**If yours looks different:** in a Codespace with no browser, run `az login --use-device-code` and paste the code it gives you.

## Step 2: Create a resource group

**Why this matters:** every Azure resource must live inside a group. The group is what you delete when you are finished, and deleting it deletes everything inside.

**Run it:**

```bash
az group create --name coraxshift-lab --location westeurope
```

**What you should see:**

```text
{
  "id": "/subscriptions/.../resourceGroups/coraxshift-lab",
  "location": "westeurope",
  "name": "coraxshift-lab",
  "properties": { "provisioningState": "Succeeded" }
}
```

**If yours looks different:** `LocationNotAvailableForResourceGroup` means pick another region, such as `uksouth` or `eastus`.

## Step 3: Look at what you made

```bash
az group list --output table
```

**What you should see:**

```text
Name            Location    Status
--------------  ----------  ---------
coraxshift-lab  westeurope  Succeeded
```

## Step 4: Read a help page

**Why this matters:** nobody memorises Azure flags. Professionals read help pages.

```bash
az group create --help | head -20
```

Notice `--location` and `--name` are documented, with examples at the bottom.

## Step 5: Delete it

**Why this matters:** an empty group costs nothing, but the habit matters. You delete what you create.

```bash
az group delete --name coraxshift-lab --yes --no-wait
```

**What you should see:** no output. That is success in Azure CLI. Confirm with:

```bash
az group list --output table
```

The group is gone.

## 🧠 Explain it back

Explain to someone who has never used cloud: what is a resource group, and why does deleting it matter? Three sentences, no jargon.

## ✅ Quiz

1. What is the difference between a subscription and a resource group?
2. Why does every resource need a group?
3. What does `--no-wait` change?
4. What does the CLI print when a delete succeeds?
5. Name two ways to find out what a flag does.
