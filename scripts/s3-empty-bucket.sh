#!/usr/bin/env bash
set -euo pipefail

BUCKET="$1"
REGION="${2:-us-east-1}"

aws s3api list-object-versions --bucket "$BUCKET" --region "$REGION" --output json |
  jq -r '((.Versions // []) + (.DeleteMarkers // []))[] | "\(.Key)\t\(.VersionId)"' |
  while IFS=$'\t' read -r key vid; do
    aws s3api delete-object --bucket "$BUCKET" --region "$REGION" \
      --key "$key" --version-id "$vid" --bypass-governance-retention > /dev/null
    echo "removido: $key ($vid)"
  done
