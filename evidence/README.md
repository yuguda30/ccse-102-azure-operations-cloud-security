# Evidence

This folder holds the supporting evidence for the four laboratories. Everything here is non-sensitive and comes from the offline simulator or the local Ubuntu VM.

## Current status

| Item | Status |
| --- | --- |
| Screenshots in `images/` | Placeholders only. Add your own originals. |
| Terminal logs in `logs/` | Optional. Folders are kept with `.gitkeep`. |
| `cloud_operations_report.json` | **Placeholder.** Replace with the original generated file. |
| `SHA256SUMS.txt` | **Placeholder.** Generate from the original JSON. |
| `risk-register/` | Completed (assessment estimates). |
| `evidence-index.md` | Master list of all expected screenshots. |

## Adding screenshots

1. Take the screenshot from your own terminal or browser during (or when repeating) the practical.
2. Save it with the exact filename listed in [evidence-index.md](evidence-index.md), for example `E01-01-resource-group-and-tags.png`.
3. Put it in the matching folder under `evidence/images/`.
4. Check that no password, token, private key or personal detail is visible. Crop or redact if needed.
5. Optionally embed it in the lab's `evidence-index.md` using the snippet in each entry, and change the status to `[INSERTED]`.

Do not generate, edit or reuse screenshots to look like your terminal output.

## Adding the final JSON and checksum

```bash
cp ~/CCSE-102/lab/evidence/cloud_operations_report.json evidence/cloud_operations_report.json
./scripts/generate-checksum.sh
./scripts/verify-evidence.sh
```

The original hash calculated during the practical is recorded in my separately submitted assessment report as:

```text
3058292a6ac78a8c16d21a6d854cf1a0bcfcc590f2e4c0671c1da52abc7a4408
```

After you generate the checksum, compare it with that value. If they differ, the JSON in this folder is not the file I hashed in the practical, so find the original before publishing. This value is repeated here only as a cross-check; `SHA256SUMS.txt` itself must always be generated from the real file.

## Terminal logs

If you saved text copies of terminal output, name them clearly, for example `lab02-nsg-tests.txt`, and place them in `logs/lab02/`. Only save real output. Never write or "tidy" log content by hand.
