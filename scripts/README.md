# Scripts

Two small Bash helpers for the final JSON evidence. They use `sha256sum` and standard shell tools.

| Script | Purpose |
| --- | --- |
| `generate-checksum.sh` | Calculates the SHA-256 of `evidence/cloud_operations_report.json` and writes `evidence/SHA256SUMS.txt`. |
| `verify-evidence.sh` | Checks the JSON against `SHA256SUMS.txt` with `sha256sum -c` and prints a clear pass or fail. |

## Usage

Run from the repository root:

```bash
chmod +x scripts/*.sh      # only needed if the executable bit was lost
./scripts/generate-checksum.sh
./scripts/verify-evidence.sh
```

## Safety checks

- Both scripts check that the `evidence/` directory and JSON file exist.
- Both refuse to continue if the JSON still contains the `REPLACE_WITH_ORIGINAL` placeholder marker, so a placeholder cannot be given a checksum by accident.
- The verification script also checks that `SHA256SUMS.txt` exists before attempting verification.
- Neither script changes the JSON file.
- Both scripts resolve the evidence directory relative to their own location, so they can be invoked from the repository root without relying on the caller's current working directory.

These scripts are separate from the ICDFA lab package. The simulator's own `scripts/health_service.py` (used in Lab 02) lives in the lab package, not here.
