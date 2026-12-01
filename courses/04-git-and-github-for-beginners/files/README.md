# The code for this course

Two scripts that build real repositories for you, so you never have to imagine what a merge looks like.

## Prerequisites

- `git` installed (`git --version`)
- A terminal

## Learning objectives

By the end of this folder you can:

1. Create a repo, commit, branch and merge without looking anything up.
2. Explain what `git log --oneline --graph` is showing you.
3. Resolve a merge conflict on purpose, calmly.
4. Write a pull request that a reviewer can actually act on.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | git on your machine | A Codespace with git |
| Cost | $0 | $0 |
| Remote hosting | Optional: push to GitHub | Push to GitHub |

## Step by step

### Step 1: The daily workflow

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

### Step 2: A conflict, on purpose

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

### Step 3: Use the templates

Copy `.gitignore.example` into your project as `.gitignore`, and `pull-request-template.md` into `.github/pull_request_template.md` on GitHub.

## Cleanup

```bash
rm -rf git-lab conflict-lab
```

## What you learned

1. `git init` creates a repo; `git add` stages; `git commit` records.
2. `git checkout -b` makes a branch, so you can work without touching main.
3. `git log --oneline --graph --all` draws the branch history.
4. A conflict appears when two branches change the same line.
5. Resolving means editing the file, then `git add` and `git commit`.
