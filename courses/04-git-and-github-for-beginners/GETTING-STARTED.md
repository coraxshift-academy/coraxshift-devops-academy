<div align="center">

# 🚀 Getting Started

**Git and GitHub for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets your practice computer ready. The short version: **open a Codespace on this repository and you are ready for Class 1.** Nothing to install on your own computer.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- A free GitHub account that has been **invited to this course repository**
- A GitHub Codespaces allowance (free accounts include monthly hours; check yours under GitHub **Settings → Billing**)
- A free GitHub account is also where your finished work will live (Class 3)
- About 2 hours of focus per class

You do **not** need coding experience, a cloud account, a credit card or a powerful laptop.

## 🖥️ Step 1: Open your Codespace

1. Go to this repository on GitHub (**coraxshift-academy/coraxshift-devops-academy**) and sign in.
2. Click the green **Code** button, open the **Codespaces** tab, then click **Create codespace on main**.
3. Wait a minute or two. A VS Code editor opens in your browser with a terminal at the bottom.
4. In the terminal, run `pwd`. You should see `/workspaces/git-and-github-for-beginners`.

> [!TIP]
> Next time, reopen the same Codespace from [github.com/codespaces](https://github.com/codespaces) instead of creating a new one, so your work is still there.

## 🔍 Step 2: Check your tools

Run these in the Codespace terminal:

```bash
git --version
gh --version
```

You should see a version line for each. Codespaces has both. If one is missing, [Troubleshooting](course/troubleshooting.md) shows the fix.

## 🧭 Which terminal am I in?

This course uses the **Linux terminal in your Codespace**. Even if your own computer runs Windows, the Codespace is a Linux computer, so the commands work the same for everyone.

Do **not** paste these commands into Windows PowerShell or Command Prompt. They will not work there.

## 💼 Your portfolio

In Class 3 you create your own repository called `my-devops-portfolio` on GitHub, where you keep your finished work to show to employers or clients. Keep it **Private** until you have checked that it holds nothing personal.

You will **not** put your work in this course repository.

## 🔒 Safety first

- Keep forwarded ports **Private**.
- Keep passwords, tokens and `.env` files out of scripts, screenshots and Git.
- Read a command before you run anything that installs software, uses `sudo` or deletes data.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-your-first-repository.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Two scripts that build real repositories for you, so you never have to imagine what a merge looks like.

### Prerequisites

- `git` installed (`git --version`)
- A terminal

### Learning objectives

By the end of this folder you can:

1. Create a repo, commit, branch and merge without looking anything up.
2. Explain what `git log --oneline --graph` is showing you.
3. Resolve a merge conflict on purpose, calmly.
4. Write a pull request that a reviewer can actually act on.

### Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | git on your machine | A Codespace with git |
| Cost | $0 | $0 |
| Remote hosting | Optional: push to GitHub | Push to GitHub |

### Step by step

#### Step 1: The daily workflow

```bash
cd courses/04-git-and-github-for-beginners/files
./scripts/git-lab.sh
```

Expected output:

```text
== Creating the lab in /home/codespace/.../git-lab ==
== First commit ==
a1b2c3d Add README
== Create a branch and change the same file ==
e4f5g6h Add opening hours
== Back to main and merge ==
== History with branches ==
*   h7i8j9k Merge opening hours
|\
| * e4f5g6h Add opening hours
* | a1b2c3d Add README
== The file now ==
Welcome to the shop
Open 9am to 6pm
```

Your commit hashes will differ. Everything else matches.

#### Step 2: A conflict, on purpose

```bash
./scripts/conflict-lab.sh
```

Expected output:

```text
== Merging branch-a (this will conflict) ==
CONFLICT (content): Merge conflict in price.txt
== The conflict markers inside price.txt ==
<<<<<<< HEAD
Price: 150
=======
Price: 120
>>>>>>> branch-a
== Resolving: keep 150 ==
Conflict resolved.
```

Read those markers slowly. `HEAD` is your current branch. The bottom half is the branch you are merging in. Deleting the markers and keeping one price is the whole job.

#### Step 3: Use the templates

Copy `.gitignore.example` into your project as `.gitignore`, and `pull-request-template.md` into `.github/pull_request_template.md` on GitHub.

### Cleanup

```bash
rm -rf git-lab conflict-lab
```

### What you learned

1. `git init` creates a repo; `git add` stages; `git commit` records.
2. `git checkout -b` makes a branch, so you can work without touching main.
3. `git log --oneline --graph --all` draws the branch history.
4. A conflict appears when two branches change the same line.
5. Resolving means editing the file, then `git add` and `git commit`.
