#!/usr/bin/env bash
# verify-evidence.sh
# Verifies evidence/cloud_operations_report.json against evidence/SHA256SUMS.txt.
#
# Usage (from the repository root):  ./scripts/verify-evidence.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EVIDENCE_DIR="$(dirname "$SCRIPT_DIR")/evidence"
JSON_FILE="cloud_operations_report.json"
SUMS_FILE="SHA256SUMS.txt"

fail() { echo "FAIL: $1" >&2; exit 1; }

command -v sha256sum >/dev/null 2>&1 || fail "sha256sum is not installed."

[[ -d "$EVIDENCE_DIR" ]] || fail "Evidence directory not found: $EVIDENCE_DIR"
cd "$EVIDENCE_DIR" || fail "Cannot access evidence directory: $EVIDENCE_DIR"

[[ -f "$JSON_FILE" ]] || fail "evidence/$JSON_FILE not found."
[[ -f "$SUMS_FILE" ]] || fail "evidence/$SUMS_FILE not found. Run ./scripts/generate-checksum.sh first."

if grep -q "REPLACE_WITH_ORIGINAL" "$JSON_FILE"; then
    fail "evidence/$JSON_FILE is still the placeholder."
fi

if sha256sum -c "$SUMS_FILE"; then
    echo "PASS: $JSON_FILE matches the recorded SHA-256 checksum."
else
    fail "checksum mismatch or no valid checksum line in $SUMS_FILE. The JSON may have changed."
fi
