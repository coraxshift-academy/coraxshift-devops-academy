#!/usr/bin/env bash
# Azurite connection details.
# The account name and key below are Azurite's documented defaults.
# They are fake, they only work against a local emulator, and they unlock nothing real.
# Never put a REAL Azure key in a file like this.

export AZURITE_ACCOUNT="devstoreaccount1"
export AZURITE_KEY="Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw=="
export AZURITE_CONN="DefaultEndpointsProtocol=http;AccountName=${AZURITE_ACCOUNT};AccountKey=${AZURITE_KEY};BlobEndpoint=http://127.0.0.1:10000/${AZURITE_ACCOUNT};QueueEndpoint=http://127.0.0.1:10001/${AZURITE_ACCOUNT};TableEndpoint=http://127.0.0.1:10002/${AZURITE_ACCOUNT};"

echo "Loaded Azurite settings for account: ${AZURITE_ACCOUNT}"
echo "Endpoint: http://127.0.0.1:10000/${AZURITE_ACCOUNT}"
