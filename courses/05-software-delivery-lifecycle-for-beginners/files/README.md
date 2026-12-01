# The code for this course

A runnable deployment simulation, plus the three documents every delivery needs.

## Prerequisites

- Bash, and nothing else

## Learning objectives

By the end of this folder you can:

1. Describe the path a change takes from idea to production.
2. Write a rollback step before you need it.
3. Read a health check result and decide to continue or roll back.
4. Fill in a delivery plan, a runbook and a release checklist.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What you need | Bash | A Codespace |
| Cost | $0 | $0 |
| Commands | Identical | Identical |

## Step by step

### Step 1: Run a deployment that fails

```bash
cd courses/05-software-delivery-lifecycle-for-beginners/files
./scripts/deploy-sim.sh
```

Expected output:

```text
== Starting from version 1.0.0 ==
-- Deploying 1.1.0 --
Copied files, restarting service
Health check: FAIL. Rolling back
-- Rollback --
Restoring 1.0.0
Health check: PASS. Live version is 1.0.0
== Release history ==
1.0.0.txt
1.1.0.txt
```

Notice that the bad release stays in the history. That is deliberate. You keep the record, you change the live version.

### Step 2: Break it on purpose

Edit the script and change `deploy "$BAD_VERSION" "fail"` to `"ok"`. Run it again. Now the deployment succeeds and nothing rolls back. That is what a passing health check buys you.

### Step 3: Fill in the templates

Open `templates/delivery-plan.md` and complete it for a project you know. If you cannot fill in section 5 (how we undo it), the release is not ready.

## Cleanup

```bash
rm -rf shop-app
```

## What you learned

1. A deployment is a sequence with checkpoints, not a single copy.
2. The health check decides whether to continue or roll back.
3. Rollback keeps the failed release in history and restores the previous live version.
4. A runbook is written before the incident, by someone calm.
