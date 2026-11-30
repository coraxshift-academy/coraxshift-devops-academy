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
