# Troubleshooting: Azure for Beginners

## `command not found: az`

The CLI is not installed, or not on your PATH. Re-run the install command in GETTING-STARTED, then open a new terminal.

## `az login` opens nothing in a Codespace

Use the device code flow:

```bash
az login --use-device-code
```

Open the URL it prints on your laptop and paste the code.

## `StorageAccountAlreadyTaken`

Storage account names are global. Add your initials and a number:

```bash
az storage account create --name coraxshiftnk2026 --resource-group coraxshift-site --location westeurope --sku Standard_LRS --kind StorageV2
```

## The website returns 403

Public access is off. Re-create the account with `--allow-blob-public-access true`, or enable it on the account.

## The website returns 404

Files went to the wrong container. Static websites read from `$web` only:

```bash
az storage blob upload-batch --account-name <your-account> -d '$web' -s site
```

## Azurite: `Connection refused` on port 10000

The emulator is not running:

```bash
docker compose ps
docker compose up -d
```

## Azurite: `port is already allocated`

Something else owns 10000 to 10002. Stop the other container, or change the ports in `docker-compose.yml` and `scripts/env.sh` together.

## `AuthorizationFailure` against Azurite

You used `--account-name` instead of `--connection-string`. Against Azurite, always pass the connection string from `scripts/env.sh`.
