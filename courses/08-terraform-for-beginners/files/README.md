# Terraform for Beginners: the code

This folder holds four AWS resources written as code, and a free way to create them on your own machine.

## Prerequisites

1. Terraform 1.6 or newer. Check with `terraform version`.
2. Docker running. Check with `docker ps`.
3. No AWS account needed for the local path.

## Learning objectives

By the end you can:

1. Read a Terraform project and say which file does what.
2. Explain the difference between `plan` and `apply`.
3. Change one value in `variables.tf` and see the plan change.
4. Read outputs instead of hunting in a console.
5. Destroy everything you created.

## The four files that matter

| File | What it holds |
|---|---|
| `provider.tf` | Which cloud to talk to, and where it lives |
| `variables.tf` | The values you might change, in one place |
| `main.tf` | The resources you want to exist |
| `outputs.tf` | What Terraform should print back to you |

That split is the habit worth copying into every Terraform project you ever write.

## Two ways to run this course

| | Local (free) | Cloud (paid) |
|---|---|---|
| What AWS is | The `floci` emulator in `docker-compose.yml` | Real AWS |
| What changes | Nothing | Remove the `endpoints` block in `provider.tf` and set real credentials |
| Cost | $0 | Real usage charges |

Start local. The Terraform code is identical either way, which is the point.

## Step 1: Start the local AWS emulator

```bash
docker compose up -d
```

**What you should see:**

```text
✔ Container files-floci-1  Started
```

It listens on port 4566. That is the address in `provider.tf`.

## Step 2: Download the provider

```bash
terraform init
```

**What you should see:**

```text
Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above.

Terraform has been successfully initialized!
```

## Step 3: See the plan before you build

```bash
terraform plan
```

**What you should see, near the end:**

```text
Plan: 4 to add, 0 to change, 0 to destroy.
```

Four, because `main.tf` declares four resources: a bucket, a queue, a table and a parameter. Nothing is created yet. Plan only tells you what would happen.

## Step 4: Build it

```bash
terraform apply -auto-approve
```

**What you should see:**

```text
Apply complete! Resources: 4 added, 0 changed, 0 destroyed.

Outputs:

bucket_name   = "coraxshift-terraform-bucket"
queue_url     = "http://localhost:4566/000000000000/coraxshift-terraform-jobs"
ssm_parameter = "/coraxshift/environment"
table_name    = "coraxshift-terraform-items"
```

## Step 5: Prove the resources exist

```bash
docker exec -it files-floci-1 sh -c 'ls /app/data 2>/dev/null | head'
```

Or, if you have the AWS CLI:

```bash
aws --endpoint-url http://localhost:4566 s3 ls
```

**What you should see:**

```text
2026-11-30 09:14:22 coraxshift-terraform-bucket
```

## Step 6: Change one value

Open `variables.tf` and change `bucket_name` to `coraxshift-bucket-v2`, then:

```bash
terraform plan
```

**What you should see:**

```text
Plan: 1 to add, 0 to change, 1 to destroy.
```

One added, one destroyed, because a bucket name cannot be renamed in place. This is the lesson: changing a variable is not always a small change. Read the plan every time.

Apply it if you like, then continue.

## Step 7: Break it on purpose

Comment out the `s3 = var.localstack_endpoint` line in `provider.tf`, then run `terraform plan`.

**What you should see:**

```text
Error: error configuring S3 Backend: no valid credential sources for S3 Backend found.
```

That error is the lesson: without the endpoint, Terraform stops talking to your emulator and starts looking for real AWS credentials.

Put the line back before you continue.

## Step 8: Destroy everything

```bash
terraform destroy -auto-approve
docker compose down
```

**What you should see:**

```text
Destroy complete! Resources: 4 destroyed.
```

Run `terraform plan` once more. It should say `No changes. Your infrastructure matches the configuration.` Nothing left, nothing billing.

## What you learned

| Command | What it means |
|---|---|
| `terraform init` | Download the providers this project needs |
| `terraform plan` | Show what would change, without changing it |
| `terraform apply` | Make the changes |
| `terraform output` | Print the values listed in `outputs.tf` |
| `terraform destroy` | Delete everything this project created |
| `var.name` | Read a value from `variables.tf` instead of hardcoding it |

## Cost

$0 on the local path. On real AWS, four small resources like these cost a few cents a day, and the bucket is free until you store data. Destroy when you finish.
