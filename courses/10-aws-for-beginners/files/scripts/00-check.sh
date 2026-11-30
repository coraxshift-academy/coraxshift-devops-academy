#!/usr/bin/env bash
# Confirm the AWS CLI is installed and Floci is answering.
set -euo pipefail
source "$(dirname "$0")/env.sh"

echo "AWS CLI version:"
aws --version

echo
echo "Is Floci up?"
aws --endpoint-url "$ENDPOINT" s3 ls
echo "If you saw no error above, Floci is ready."
