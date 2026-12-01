<div align="center">

![Coraxshift DevOps Academy: Training and Mentorship for Career-Switchers](assets/banner.jpg)

# Azure for Beginners

[![Course](https://img.shields.io/badge/course-Azure%20for%20Beginners-0078d4?style=for-the-badge&labelColor=0b1020)](GETTING-STARTED.md)
[![Level](https://img.shields.io/badge/level-complete%20beginner-38bdf8?style=for-the-badge&labelColor=0b1020)](course/00-overview.md)
[![Time](https://img.shields.io/badge/time-about%2010%20hours-f59e0b?style=for-the-badge&labelColor=0b1020)](#how-long-it-takes)
[![Cost](https://img.shields.io/badge/cost%20to%20practise-%240-22c55e?style=for-the-badge&labelColor=0b1020)](GETTING-STARTED.md)

### 👋 Put a real website in the cloud, and keep the bill at zero.

</div>


## What you will be able to do

By the end of this course you can create a storage account, upload a website to it, serve that website over a public URL, and tear the whole thing down again, using only the terminal.

## How long it takes

About 10 hours, spread over three classes and one assignment.

## Two ways to run every lab

| | Local with Azurite (free) | Real Azure (free tier, then pennies) |
|---|---|---|
| Account needed | No | Yes, free tier |
| Cost | $0 | $0 within the free tier, if you clean up |
| Covers | Blob storage: containers, upload, list, download | Everything, including static website hosting |
| Command style | `az storage ... --connection-string` | `az storage ... --account-name` |

Both are in this course. Learn on Azurite, prove it on Azure.

## The three classes

1. **The Azure CLI and resource groups.** How Azure organises everything, and how to drive it from the terminal.
2. **Storage with Azurite.** Containers and blobs on your own machine, for free, with the same commands Azure uses.
3. **Deploy a website to Azure.** Static website hosting on a storage account, then clean up so the bill stays at zero.

## The assignment

Deploy a small portfolio site to Azure Blob storage and hand in the public URL plus a screenshot of the bill.

## Ready or Beta

| Status | Means |
|---|---|
| Ready | The commands in this course have been run on a clean machine |
| Beta, being tested | The material is written but not yet proven end to end |

This course ships as **Beta** until the first clean run, because the Azure path needs a real account. The Azurite path is fully runnable offline.

## Safety first

Every class ends with cleanup. Azure charges by the minute for some services, so a forgotten resource is a forgotten bill. The final script deletes the whole resource group in one command.

## Access and licence

This course is paid material. See the repository [`LICENSE`](../../LICENSE). Code samples may be used freely in your own projects.

## 📂 What is in this course folder

Everything this course needs is here. Nothing is hidden in another repository.

| Path | What it is |
|---|---|
| `GETTING-STARTED.md` | Every command to run, with the expected output after each one |
| `LICENSE` | Usage terms. This is paid course material |
| `README.md` | This page: what the course is and what is inside it |
| `assets/` | Banner and logo used at the top of this page |
| `course/` | The lessons: overview, classes, quiz, assignment, troubleshooting, role play, recap (9 files) |
| `files/` | The runnable code. Every command and its expected output is in [GETTING-STARTED.md](GETTING-STARTED.md) (9 files) |
