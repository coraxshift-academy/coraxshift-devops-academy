<div align="center">

# 🚀 Getting Started

**CI/CD for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets your practice computer ready. The short version: **open a Codespace on this repository and you are ready for Class 1.** Nothing to install on your own computer.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- A free GitHub account that has been **invited to this course repository**
- A GitHub Codespaces allowance (free accounts include monthly hours; check yours under GitHub **Settings → Billing**)
- Basic skills from the **Linux**, **Bash** and **Git and GitHub for Beginners** courses
- About 2 hours of focus per class

You do **not** need coding experience, a cloud account, a credit card or a powerful laptop.

## 🖥️ Step 1: Open your Codespace

1. Go to this repository on GitHub (**coraxshift-academy/coraxshift-devops-academy**) and sign in.
2. Click the green **Code** button, open the **Codespaces** tab, then click **Create codespace on main**.
3. Wait a minute or two. A VS Code editor opens in your browser with a terminal at the bottom.
4. In the terminal, run `pwd`. You should see `/workspaces/cicd-for-beginners`.

> [!TIP]
> Next time, reopen the same Codespace from [github.com/codespaces](https://github.com/codespaces) instead of creating a new one, so your work is still there.

## 🔍 Step 2: Check your tools

Run these in the Codespace terminal:

```bash
git --version
docker version --format 'docker server {{.Server.Version}}'
```

You should see a Git version. Docker should show a server version. Class 1 checks your GitHub sign-in with `gh auth status`. If either one fails, [Troubleshooting](course/troubleshooting.md) shows the fix.

## 🧭 Which terminal am I in?

This course uses the **Linux terminal in your Codespace**. Even if your own computer runs Windows, the Codespace is a Linux computer, so the commands work the same for everyone.

Do **not** paste these commands into Windows PowerShell or Command Prompt. They will not work there.

## 💼 Your portfolio

Use the `my-devops-portfolio` repository you created in the Git course. Your class notes and assignment go in a `cicd/` folder there. Keep it **Private** until you have checked that it holds nothing personal.

You will **not** put your work in this course repository.

## 🔒 Safety first

- Keep forwarded ports **Private**.
- Keep passwords, tokens and `.env` files out of scripts, screenshots and Git.
- Read a command before you run anything that installs software, uses `sudo` or deletes data.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-your-first-pipeline.md).

If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

A working app with tests, plus the two workflow files the course walks through. Copy them into your repository and the pipeline runs.

### Prerequisites

1. A GitHub account and a repository you can push to.
2. Node.js 22 to run the app locally. Check with `node --version`.
3. Docker, if you want to build the image locally. Not required: GitHub builds it for you.

### Learning objectives

1. Run the tests locally before letting a pipeline run them.
2. Read a workflow file and say which line makes it run on a pull request.
3. Explain why CI must stop on a failing test, and prove it by breaking one.
4. Tag an image with the commit SHA, so every deployment is traceable.
5. Explain the difference between CI and CD in one sentence each.

### Step 1: Run the tests locally

```bash
cd app
npm install
npm test
```

Expected output:

```text
```

### Step 2: Break a test on purpose

Change `'ok'` to `'fine'` in `test/server.test.js`, then run:

```bash
npm test
```

Expected output:

```text
```

Put it back. That failure is what a pipeline must refuse to ignore.

### Step 3: Turn on CI

```bash
mkdir -p ../.github/workflows
cp ../ci/ci.yml ../.github/workflows/ci.yml
```

Commit, push, and open a pull request. Expected result on the pull request page:

```text
✓ CI / test (pull_request)  Successful in 42s
```

### Step 4: Prove the pipeline blocks a bad change

Push a commit that breaks the test again. Expected result:

```text
✗ CI / test (pull_request)  Failing after 35s
```

The merge button is now blocked. That is the whole value of CI.

### Step 5: Turn on CD

```bash
cp ../ci/cd.yml ../.github/workflows/cd.yml
```

Merge a green pull request. Expected result in the Actions tab:

```text
✓ CD / build-and-push  Successful in 1m 10s
```

Then look at your repository's Packages tab. The image is there, tagged with the commit SHA.

### Step 6: Clean up

Delete the two workflow files and the package:

```bash
rm ../.github/workflows/ci.yml ../.github/workflows/cd.yml
```

Expected result: the Actions tab shows no further runs. Delete the package from the Packages tab if you do not want to keep it.

### What you learned

1. `on:` decides when a pipeline runs. `pull_request` is the CI trigger that matters.
2. A failing test stops the job, and a stopped job blocks the merge.
3. Tagging with `${{ github.sha }}` means you can always say exactly what is deployed.
4. `GITHUB_TOKEN` and `packages: write` are what let the pipeline push an image.
5. CI answers "is this safe to merge", CD answers "is this shipped".
