#!/usr/bin/env bash
# generate-checksum.sh
# Calculates the SHA-256 checksum of evidence/cloud_operations_report.json
# and saves it to evidence/SHA256SUMS.txt.
#
# Usage (from the repository root):  ./scripts/generate-checksum.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EVIDENCE_DIR="$(dirname "$SCRIPT_DIR")/evidence"
JSON_FILE="cloud_operations_report.json"
SUMS_FILE="SHA256SUMS.txt"

fail() { echo "ERROR: $1" >&2; exit 1; }

command -v sha256sum >/dev/null 2>&1 || fail "sha256sum is not installed."

[[ -d "$EVIDENCE_DIR" ]] || fail "Evidence directory not found: $EVIDENCE_DIR"
cd "$EVIDENCE_DIR" || fail "Cannot access evidence directory: $EVIDENCE_DIR"

[[ -f "$JSON_FILE" ]] || fail "evidence/$JSON_FILE not found. Copy your original generated report there first."

# Refuse to hash the placeholder file shipped with this repository.
if grep -q "REPLACE_WITH_ORIGINAL" "$JSON_FILE"; then
    fail "evidence/$JSON_FILE is still the placeholder. Replace it with your original report first."
fi

# Write the checksum using a relative file name so 'sha256sum -c' works from this folder.
sha256sum "$JSON_FILE" > "$SUMS_FILE"

echo "Checksum written to evidence/$SUMS_FILE:"
cat "$SUMS_FILE"
