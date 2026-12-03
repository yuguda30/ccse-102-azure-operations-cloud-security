# Evidence

This folder contains the supporting evidence for the four CCSE-102 practical laboratories. It brings together the screenshots, terminal logs, assessment JSON, checksum and risk register used to document the work.

The evidence comes from the ICDFA offline simulator and the local Ubuntu environment. Simulated Azure activities and actual local Linux activities are kept clearly distinguished.

## What's in this folder?

| Item | Description |
|---|---|
| `images/` | Screenshots captured during the practical exercises, organised by laboratory |
| `logs/` | Optional text copies of actual terminal output |
| `cloud_operations_report.json` | The original JSON report generated during the practical |
| `SHA256SUMS.txt` | SHA-256 checksum generated from the original JSON report |
| `risk-register/` | Completed risk register containing assessment estimates |
| `evidence-index.md` | Index of the expected screenshots and their corresponding evidence IDs |

Some folders may contain `.gitkeep` files to preserve the folder structure until the relevant evidence is added.

## Adding screenshots

If you are adding or organising screenshots from the practical exercises, follow these steps:

1. Use screenshots captured from your own terminal or browser during the practical, or when repeating an exercise.
2. Check the required filenames in [evidence-index.md](evidence-index.md). For example: `E01-01-resource-group-and-tags.png`.
3. Save each screenshot in the appropriate laboratory folder under `images/`.
4. Review the screenshot before publishing. Remove or redact any passwords, access tokens, private keys or personal information.
5. If you embed a screenshot in the evidence index, use the corresponding image path and update its status to `[INSERTED]`.

Please use genuine evidence. Do not create, alter or reuse screenshots to make them appear as though they show terminal or simulator output that was never produced.

## Adding the final JSON report and checksum

The JSON report should be the original file generated during the practical exercise, not a manually recreated or edited version.

From the repository root, copy the original report into this folder:

```bash
cp ~/CCSE-102/lab/evidence/cloud_operations_report.json evidence/cloud_operations_report.json
```

Then generate and verify its checksum:

```bash
./scripts/generate-checksum.sh
./scripts/verify-evidence.sh
```

The SHA-256 hash recorded during the practical exercise is:

```text
3058292a6ac78a8c16d21a6d854cf1a0bcfcc590f2e4c0671c1da52abc7a4408
```

This value is also recorded in my assessment report and serves as a reference for checking the original JSON file.

After generating the checksum, compare the hash in `evidence/SHA256SUMS.txt` with the reference value above. If they differ, do not assume the files are identical. Check that you copied the correct original report before publishing.

The checksum file should always be generated from the actual JSON file using the supplied script. Do not manually enter or modify the checksum.

## Terminal logs

Terminal logs are optional supporting evidence. If you saved text copies of terminal output, give each file a descriptive name and place it in the appropriate laboratory folder.

For example:

```text
logs/
└── lab02/
    └── lab02-nsg-tests.txt
```

Only include genuine output captured from the exercises. Do not recreate, rewrite or manually tidy logs to make them appear more complete.

## Evidence integrity

The purpose of this folder is to make the practical work easier to review and understand. Keep the original evidence intact, use the supplied checksum scripts to verify the final JSON, and ensure that every published file accurately represents the work performed.
