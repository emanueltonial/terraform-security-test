#!/usr/bin/env bash
set -uo pipefail   # sem -e de propósito, ja que nao ter config tambem eh resultado para o que estou avaliando

BUCKET="$1"
OUT="results/runtime/${2:-s3}"
mkdir -p "$OUT"

for cmd in get-bucket-encryption get-public-access-block get-bucket-versioning \
           get-bucket-logging get-bucket-replication get-bucket-lifecycle-configuration \
           get-bucket-notification-configuration get-bucket-ownership-controls \
           get-bucket-policy-status; do
  echo ">> $cmd"
  aws s3api "$cmd" --bucket "$BUCKET" > "$OUT/$cmd.json" 2> "$OUT/$cmd.err"
  [ -s "$OUT/$cmd.err" ] && cat "$OUT/$cmd.err" || cat "$OUT/$cmd.json"
done
