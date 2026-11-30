# Recap and What's Next

## What you can do now

- Explain subscriptions, resource groups and resources
- Create and delete Azure resources from the terminal
- Run storage commands against Azurite for free
- Serve a real website from a storage account
- Clean up so the bill returns to zero

## The commands that matter

| Command | What it does |
|---|---|
| `az login` | Tells the CLI whose account to use |
| `az group create` | Makes the box that holds resources |
| `az group delete --yes` | Deletes the box and everything in it |
| `az storage container create` | Makes a folder for blobs |
| `az storage blob upload` | Puts a file in a container |
| `az storage blob service-properties update --static-website` | Turns the account into a website host |
| `az storage blob upload-batch -d '$web'` | Uploads a whole folder to the website container |

## What's next

Kubernetes, then monitoring. Your Azure storage account is the same idea as a Kubernetes volume: somewhere data lives outside the thing serving it.

## Keep the evidence

Screenshot the URL and the deleted resource group. Two screenshots prove you built something and cleaned it up, which is exactly what an interviewer wants to hear.
