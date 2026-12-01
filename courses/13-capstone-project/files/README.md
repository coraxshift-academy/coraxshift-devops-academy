# The code for this course

A verifier, a Makefile and four templates. Together they turn a folder of work into something a reviewer can grade.

## Prerequisites

- Bash and `make`
- Your capstone repository

## Learning objectives

By the end of this folder you can:

1. Prove your capstone contains every piece of required evidence.
2. Draw the architecture of what you built.
3. Write a README that answers a reviewer's questions before they ask.
4. Demo five minutes without reading from notes.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | kind cluster, Docker | A managed cluster |
| Cost | $0 | Paid, so tear it down after |
| Commands | `make verify` | `make verify` |

## Step by step

### Step 1: Check your evidence

```bash
cd courses/13-capstone-project/files
make verify
```

Expected output on a finished capstone:

```text
== Checking /home/codespace/capstone ==
PASS  README explains what the app does
PASS  Architecture diagram is present
PASS  Dockerfile exists
PASS  CI workflow exists
PASS  Runbook is written
PASS  Rollback step documented
== Result: 10 passed, 0 failed ==
Capstone evidence complete.
```

Run it against the course folder itself first, to see what a failure looks like:

```bash
bash scripts/verify.sh .
```

Expected output:

```text
FAIL  Dockerfile exists
== Result: 2 passed, 8 failed ==
Fix the FAIL lines above, then run again.
```

### Step 2: Copy the templates

```bash
cp templates/README-template.md ../README.md
mkdir -p ../docs
cp templates/architecture.md ../docs/architecture.md
cp templates/demo-script.md ../docs/demo-script.md
```

Then replace every `<placeholder>` with your own details.

### Step 3: Break it on purpose

Delete your Dockerfile and run `make verify` again. One line flips from PASS to FAIL. That is the check working.

## Cleanup

```bash
make clean
```

## What you learned

1. A verifier turns "I think it is done" into a list you can read.
2. An architecture diagram with labelled boxes answers more questions than a paragraph.
3. A README with run, deploy, prove and rollback sections is what reviewers grade.
4. A demo script keeps you inside five minutes.
