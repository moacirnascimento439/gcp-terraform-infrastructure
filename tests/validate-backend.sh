#!/usr/bin/env bash

set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

BUCKET=$(terraform -chdir="$ROOT/bootstrap" \
    output -raw state_bucket_name) || exit 1

cd "$ROOT/environments/dev" || exit 1

PASSED=0
FAILED=0

check() {
    local description="$1"
    shift

    if "$@" >/dev/null 2>&1; then
        echo "[PASS] $description"
        PASSED=$((PASSED + 1))
    else
        echo "[FAIL] $description"
        FAILED=$((FAILED + 1))
    fi
}

check "Terraform configuration valid" \
    terraform validate

check "Remote state bucket exists" \
    gcloud storage buckets describe "gs://$BUCKET"

check "Remote state object exists" \
    gcloud storage objects describe \
    "gs://$BUCKET/terraform/environments/dev/default.tfstate"

check "Terraform state accessible" \
    bash -c 'terraform state pull | jq -e ".resources | length > 0"'

check "Infrastructure idempotency" \
    terraform plan -detailed-exitcode -no-color

echo
echo "=============================="
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo "Total:  $((PASSED + FAILED))"
echo "=============================="

if [ "$FAILED" -gt 0 ]; then
    exit 1
fi
