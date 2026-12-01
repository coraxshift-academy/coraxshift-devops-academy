<div align="center">

# 🚀 Getting Started

**Bash Scripting for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets your practice computer ready. The short version: **open a Codespace on this repository and you are ready for Class 1.** Nothing to install on your own computer.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- A free GitHub account that has been **invited to this course repository**
- A GitHub Codespaces allowance (free accounts include monthly hours; check yours under GitHub **Settings → Billing**)
- About 2 hours of focus per class

You do **not** need coding experience, a cloud account, a credit card or a powerful laptop.

## 🖥️ Step 1: Open your Codespace

1. Go to this repository on GitHub (**coraxshift-academy/coraxshift-devops-academy**) and sign in.
2. Click the green **Code** button, open the **Codespaces** tab, then click **Create codespace on main**.
3. Wait a minute or two. A VS Code editor opens in your browser with a terminal at the bottom.
4. In the terminal, run `pwd`. You should see `/workspaces/bash-scripting-for-beginners`.

> [!TIP]
> Next time, reopen the same Codespace from [github.com/codespaces](https://github.com/codespaces) instead of creating a new one, so your work is still there.

## 🔍 Step 2: Check your tools

Run these in the Codespace terminal:

```bash
bash --version
curl --version
tar --version
python3 --version
```

You should see **Bash 5.x**, and version lines for `curl`, `tar` and Python 3. Codespaces has all of them. If one is missing, [Troubleshooting](course/troubleshooting.md) shows the fix.

## 🧭 Which terminal am I in?

This course uses the **Linux terminal in your Codespace**. Even if your own computer runs Windows, the Codespace is a Linux computer, so the commands work the same for everyone.

Do **not** paste these commands into Windows PowerShell or Command Prompt. They will not work there.

## 💼 Your portfolio

Your portfolio is your own repository where you keep your finished work to show to employers or clients. Create one called `my-devops-portfolio` (keep it **Private** until you have checked that it holds nothing personal).

You will **not** put your work in this course repository. In Class 3 and the assignment you copy your scripts into your portfolio.

## 🔒 Safety first

- Keep forwarded ports **Private**.
- Keep passwords, tokens and `.env` files out of scripts, screenshots and Git.
- Read a command before you run anything that installs software, uses `sudo` or deletes data.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-your-first-scripts.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Three scripts that do real work, and a sample log to run them against. Copy the folder and run them.

### Prerequisites

1. Bash. On Windows use WSL2, on macOS it is already there, on Linux it is already there.
2. Nothing else. No packages to install.

### Learning objectives

1. Use `set -euo pipefail` and say what each part stops.
2. Take an argument, default it, and refuse to run when the input is wrong.
3. Use `if`, `exit` codes and `$?` so a script can be used inside another script.
4. Read a log with `grep`, `sort` and `uniq` instead of reading it with your eyes.
5. Use `date` and `tar` to make a dated backup.

### Step 1: Make them runnable

```bash
chmod +x scripts/*.sh
```

Expected output: nothing. That is normal: `chmod` is silent when it works.

### Step 2: Health check

```bash
./scripts/health-check.sh
```

Expected output:

```text
Disk used: 42%
Memory used: 31%
Load (1 min): 0.08
STATUS: healthy
```

The numbers will differ on your machine. `STATUS: healthy` and an exit code of 0 are what matter.

### Step 3: Prove the exit code

```bash
./scripts/health-check.sh; echo "exit code: $?"
```

Expected output ends with:

```text
exit code: 0
```

A script that returns 0 is a script another script can trust.

### Step 4: Summarise a log

```bash
./scripts/log-summary.sh sample/sample.log
```

Expected output:

```text
File: sample/sample.log
Lines: 8
Errors: 3
Warnings: 2

Top 5 error lines:
      3 ERROR failed to connect to database: timeout
```

### Step 5: Refuse bad input

```bash
./scripts/log-summary.sh missing.log; echo "exit code: $?"
```

Expected output:

```text
ERROR: missing.log not found.
exit code: 1
```

Bad input should fail loudly, not half-work.

### Step 6: Take a backup

```bash
mkdir -p data && echo "hello" > data/note.txt
./scripts/backup.sh ./data ./backups
```

Expected output:

```text
Created ./backups/backup-2026-11-28-0715.tar.gz
Size: 4.0K
```

### Step 7: Clean up

```bash
rm -rf backups data
```

Expected output: nothing printed.

### What you learned

1. `set -euo pipefail` makes a script stop on errors instead of pretending.
2. `${1:-default}` gives an argument a sensible default.
3. `exit 1` on bad input is how scripts talk to other scripts.
4. `grep -c` counts, `sort | uniq -c | sort -rn` ranks, and together they replace reading by eye.
5. `date +%Y-%m-%d` in a filename means you never overwrite yesterday's backup.
