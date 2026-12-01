<div align="center">

# 🚀 Getting Started

**AWS for Beginners** · Coraxshift DevOps Academy

</div>

Welcome! This page gets you ready. The account itself is created in [Class 1](course/class-1-safe-account-and-billing.md), together with the safety settings, so do not skip ahead and click around in a brand-new account.

## ✅ What you need

- A modern web browser (Chrome, Edge, Firefox or Safari)
- An email address that only you read (this becomes your AWS **root** login)
- A phone for the verification code and an authenticator app (Google Authenticator, Microsoft Authenticator or similar) for MFA
- A **debit or credit card** that works for online payments. AWS verifies it with a small temporary charge. If you can, use a card or virtual card with a low limit
- Basic skills from **Linux**, **Bash** and **Git and GitHub for Beginners**
- About 2 to 3 hours of focus per class

You do **not** need coding experience or a powerful laptop.

## 💰 The honest money talk

- Doing the whole course, with every lab torn down on the same day, should cost **a few dollars**, and often less than that. See the table in the [overview](course/00-overview.md).
- AWS has changed its free allowance over the years. **Do not assume it covers you.** In Class 1 you look at the Free Tier page in your own account and read what it says.
- Forgetting one load balancer or database for a month can cost **more than the rest of the course together**. That is why clean-up is a graded part of every class.

## 🖥️ Your practice terminal: CloudShell

You will not install anything on your own computer. AWS gives you a free Linux terminal in the browser called **CloudShell**. You open it in Class 1.

1. Sign in to the AWS console.
2. Click the small terminal icon (`>_`) in the top bar, or search for **CloudShell**.
3. Wait for the prompt. You are on a Linux computer that is already signed in as you.

CloudShell is a Linux terminal like the ones in your earlier courses, so every command works the same. Do **not** paste these commands into Windows PowerShell.

## 💼 Your portfolio

Use the `my-devops-portfolio` repository from the Git course. Your notes, screenshots and assignment go in an `aws/` folder there. Keep it **Private** until you have checked that it holds no account numbers, keys or passwords.

You will **not** put your work in this course repository.

## 🔒 Safety first

- Read a command before you run it, especially one that deletes.
- Cover or crop your **account number** and **email** in screenshots.
- Never type a password or key into a file that goes to Git.

## ➡️ Ready?

Read the [course overview](course/00-overview.md), then start [Class 1](course/class-1-safe-account-and-billing.md). If anything goes wrong, open [Troubleshooting](course/troubleshooting.md) first.

## 🧰 Running the course code

This section used to live in a separate file. It is here now so that every command and every expected output sits in one place.

Every command in the AWS classes is here as a script you can run. The same scripts work against Floci on your laptop (free) and against your real AWS account (a few cents, if you clean up).

### Prerequisites

1. AWS CLI v2. Check with `aws --version`.
2. Docker running. Check with `docker ps`.
3. For the cloud path only: an AWS account and `aws configure` already done.

### Learning objectives

1. Run AWS commands against a local fake of AWS, so mistakes cost nothing.
2. Create a bucket, upload an object, read it back, then remove it.
3. Explain what `--endpoint-url` changes and why it is the whole trick.
4. Read a bill-relevant habit: every lab ends with a teardown.

### Two ways to run this course

| | Floci (free) | Real AWS (your account) |
|---|---|---|
| Endpoint | `http://localhost:4566` | none, the CLI uses AWS |
| Credentials | fake, `test` / `test` | your real keys from `aws configure` |
| Cost | $0 | pennies, but only if you clean up |
| Command | `source scripts/env.sh` then the script | `unset ENDPOINT` and use the same commands without `--endpoint-url` |

Start with Floci. Only move to real AWS when the local run is boring.

### Step 1: Start Floci

```bash
docker compose -f docker-compose.yml up -d
```

Expected output:

```text
✔ Container files-floci-1  Started
```

### Step 2: Check the CLI and the endpoint

```bash
chmod +x scripts/*.sh
./scripts/00-check.sh
```

Expected output:

```text
AWS CLI version:
aws-cli/2.17.0 Python/3.11 Linux exe/x86_64

Is Floci up?
If you saw no error above, Floci is ready.
```

### Step 3: Create the bucket

```bash
./scripts/01-create-bucket.sh
```

Expected output:

```text
make_bucket: coraxshift-lab
Bucket coraxshift-lab created.
```

### Step 4: Upload the page

```bash
./scripts/02-upload-site.sh
```

Expected output:

```text
upload: ../site/index.html to s3://coraxshift-lab/index.html

Objects in the bucket:
2026-11-28 07:10:11       189 index.html
```

### Step 5: Read it back

```bash
./scripts/03-read-it-back.sh
```

Expected output: the HTML of the page, printed in your terminal.

### Step 6: Clean up

```bash
./scripts/04-cleanup.sh
```

Expected output:

```text
delete: s3://coraxshift-lab/index.html
Bucket removed and Floci stopped.
```

### The cloud path

When you are ready to use your own account, run the same commands without `--endpoint-url`, using real credentials from `aws configure`. Then delete the bucket the same day:

```bash
aws s3 rb s3://YOUR-UNIQUE-BUCKET-NAME --force
```

An empty bucket still counts as a resource. Delete it, do not just empty it.

### What you learned

1. `--endpoint-url` points the same CLI at a different server. That is all Floci is.
2. Fake credentials work locally because nothing is checking them.
3. `aws s3 cp` uploads and downloads; `-` as the destination prints to the screen.
4. `s3 rb --force` removes a bucket and its objects, which is how you stop a bill.
5. Practising on a fake first is cheaper than learning on a real bill.
