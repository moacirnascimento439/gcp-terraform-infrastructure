#!/usr/bin/env bash

set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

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

VM=$(terraform output -raw vm_name 2>/dev/null) || exit 1

URL=$(terraform output -raw application_url 2>/dev/null) || exit 1

check "Terraform configuration" \
    terraform validate

check "Compute Engine instance exists" \
    gcloud compute instances describe "$VM" \
    --project=cloudops-infrastructure-lab \
    --zone=us-central1-a

check "Application HTTP endpoint" \
    curl --fail --silent --max-time 15 "$URL"

check "Application health endpoint" \
    bash -c '[[ "$(curl -fsS --max-time 15 "$1/health")" == "OK" ]]' _ "$URL"

check "CloudOps application content" \
    bash -c 'curl -fsS --max-time 15 "$1" | grep -q "CloudOps Terraform Infrastructure"' _ "$URL"

check "Terraform infrastructure idempotency" \
    terraform plan -detailed-exitcode -no-color

echo
echo "============================"
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo "Total:  $((PASSED + FAILED))"
echo "============================"

if [ "$FAILED" -gt 0 ]; then
    exit 1
fi

