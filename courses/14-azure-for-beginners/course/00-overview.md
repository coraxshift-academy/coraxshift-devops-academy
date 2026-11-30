# Azure for Beginners: Overview

**Goal:** take a folder of HTML on your laptop and put it on the internet, using Azure, without spending money.

## The story

A shop in Lagos wants a one page website: opening hours, a menu photo, and a phone number. They do not want a server to look after. They want a link they can put on a flyer.

That is exactly what cloud storage is good at. A storage account can serve files as a website. No server, no patching, no 3am call.

## What you build

```text
your laptop  ->  Azurite (free, local)  ->  Azure storage account  ->  public URL
```

You rehearse locally, where mistakes cost nothing, then repeat the same steps on Azure.

## The three classes

1. **The Azure CLI and resource groups.** Azure groups everything inside a resource group, the way a shop groups its stock inside a store room.
2. **Storage with Azurite.** Containers and blobs on your own machine, using the same commands Azure uses.
3. **Deploy a website to Azure.** Static website hosting, then cleanup so the bill returns to zero.

## The rule of this course

Every command you run is also a script in `files/scripts/`. You never have to type a long Azure command from memory, and you never have to ask an AI to generate one.

## Official references

- [Azure CLI reference](https://learn.microsoft.com/cli/azure/)
- [Azurite storage emulator](https://learn.microsoft.com/azure/storage/common/storage-use-azurite)
- [Static website hosting on Blob Storage](https://learn.microsoft.com/azure/storage/blobs/storage-blob-static-website)
