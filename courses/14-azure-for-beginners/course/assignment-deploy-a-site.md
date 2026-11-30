# Assignment: Ship a Site and Prove the Bill

**Time:** about 2 hours · **Cost:** $0 if you clean up

## What you hand in

1. A public URL that loads your site.
2. A screenshot of the storage account's cost or usage page.
3. A screenshot showing the resource group is deleted.
4. Three sentences: what surprised you.

## Steps

1. Rehearse on Azurite first: `docker compose up -d`, then upload your own `index.html`. Screenshot the blob list.
2. Create a resource group named `coraxshift-<yourname>`.
3. Create a storage account with a unique name.
4. Enable static website hosting and upload your site.
5. Open the URL and screenshot it.
6. Delete the resource group.
7. Confirm with `az group list --output table` that it is gone.

## Marking

| Criterion | Points |
|---|---|
| Site loads at a public URL | 40 |
| Azurite rehearsal evidenced | 20 |
| Cleanup evidenced | 30 |
| Reflection is specific, not generic | 10 |

## Common mistakes

- Uploading to a container other than `$web`, then wondering why the URL 404s.
- Forgetting `--allow-blob-public-access true`, so the site returns 403.
- Leaving the resource group alive and paying for storage nobody visits.
