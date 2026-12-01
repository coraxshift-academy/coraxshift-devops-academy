<div align="center">

# 🚀 Getting Started

**Linux for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets your practice computer ready. The short version: **open a Codespace on this repository and you are ready for Class 1.** Nothing to install on your own computer.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- A free GitHub account that has been **invited to this course repository**
- A GitHub Codespaces allowance (free accounts include monthly hours; check yours under GitHub **Settings → Billing**)
- About 2 hours of focus per class

You do **not** need Linux or coding experience, a cloud account, a credit card or a powerful laptop.

## 🖥️ Step 1: Open your Codespace

1. Go to this repository on GitHub (**coraxshift-academy/coraxshift-devops-academy**) and sign in.
2. Click the green **Code** button, open the **Codespaces** tab, then click **Create codespace on main**.
3. Wait a minute or two. A VS Code editor opens in your browser with a terminal at the bottom.
4. In the terminal, run `pwd`. You should see `/workspaces/coraxshift-devops-academy`.

> [!TIP]
> Next time, reopen the same Codespace from [github.com/codespaces](https://github.com/codespaces) instead of creating a new one, so your work is still there.

## 🔍 Step 2: Check your tools

Run these in the Codespace terminal:

```bash
cat /etc/os-release
bash --version
git --version
node --version
npm --version
```

You should see Ubuntu 24.04, Bash 5.x and Git. **Node.js 20.4 or newer** is needed for Assignment B only (Uptime Kuma). Codespaces usually provides it. If yours is older or missing, [Troubleshooting](course/troubleshooting.md) shows the fix.

> [!WARNING]
> Do not install Ubuntu's `nodejs` apt package. It is Node.js 18, which is too old for Uptime Kuma.

## 🧭 Which terminal am I in?

| Environment | Check your user and location | List files |
| --- | --- | --- |
| Codespace, Ubuntu, WSL2 or Linux | `whoami`, then `pwd` | `ls -la` |
| Windows PowerShell | `whoami` | `dir` |

`sudo apt ...` commands are for the Linux terminal only. Never paste them into PowerShell. A Codespace has a Linux terminal even when your own computer runs Windows.

## 🔒 Safety first

- Keep forwarded ports **Private**.
- Keep credentials and `.env` files out of screenshots and Git.
- Review the command before you run anything that installs software, uses `sudo` or deletes data.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-linux-intro.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Five scripts that do exactly what the classes describe. Copy them in, run them, read the output.

### Prerequisites

- A Linux terminal (Codespace, WSL2, or a VM)
- No extra packages needed

### Learning objectives

By the end of this folder you can:

1. Create a working folder tree from the command line.
2. Read and change file permissions with confidence.
3. Find a process that is eating CPU.
4. Check disk and memory before they become an outage.

### Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | WSL2 or a Linux machine | A Codespace |
| Cost | $0 | $0 on the free tier |
| Commands | Identical | Identical |

### Step by step

#### Step 1: Build your practice area

```bash
cd courses/01-linux-for-beginners/files
./scripts/01-setup-practice.sh
```

Expected output:

```text
== Creating /home/codespace/practice ==
== What is inside ==
total 8
drwxr-xr-x 2 codespace codespace 4096 logs
drwxr-xr-x 2 codespace codespace 4096 notes
drwxr-xr-x 2 codespace codespace 4096 scripts
```

#### Step 2: Permissions

```bash
./scripts/02-permissions.sh
```

Expected output:

```text
== Default permissions ==
-rw-r--r-- 1 codespace codespace 30 hello.sh
== Make it executable (chmod +x) ==
-rwxr-xr-x 1 codespace codespace 30 hello.sh
== Numeric view (755 means owner rwx, group rx, others rx) ==
755 /home/codespace/practice/scripts/hello.sh
== Now run it ==
hello
```

#### Step 3: Processes

```bash
./scripts/03-processes.sh
```

Expected output:

```text
== My processes ==
    PID    PPID %CPU %MEM COMMAND
      1       0  0.0  0.1 systemd
```

Your list will be longer. That is normal.

#### Step 4: Disk and memory

```bash
./scripts/04-disk-memory.sh
```

Expected output:

```text
== Disk ==
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        32G  8.1G   23G  27% /
== Memory ==
              total        used        free
Mem:           7.8Gi       1.2Gi       5.9Gi
```

#### Step 5: Break it on purpose

Run the permission script twice, then remove the execute bit and run the file directly:

```bash
chmod -x ~/practice/scripts/hello.sh
~/practice/scripts/hello.sh
```

Expected output:

```text
bash: /home/codespace/practice/scripts/hello.sh: Permission denied
```

That message is the most common Linux error there is. Now you know what it means.

### Cleanup

```bash
./scripts/05-cleanup.sh
```

Expected output:

```text
== Removing /home/codespace/practice ==
removed
```

### What you learned

1. `mkdir -p` creates a folder and any parents in one go.
2. `ls -l` shows permissions; `stat -c "%a"` shows them as numbers.
3. `chmod +x` makes a file runnable; removing it gives Permission denied.
4. `ps` with `--sort=-pcpu` finds the CPU hog in one line.
5. `df -h` and `free -h` are the first two commands to run when a server misbehaves.
