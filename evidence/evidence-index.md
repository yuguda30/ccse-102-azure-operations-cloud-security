# Master Evidence Index

This page keeps track of the screenshots and other supporting files for the four CCSE-102 practical laboratories. It also shows what still needs to be added to the repository.

**Please use only evidence from your own practical work.** Screenshots should be genuine captures from the ICDFA offline simulator or your local Ubuntu environment. Do not use stock images, someone else's screenshots or recreated terminal output.

The screenshot entries below are the evidence planned for the project. A status of **Not added yet** means the original screenshot still needs to be placed in the repository.

## Lab evidence guides

Each laboratory has its own evidence index with the related commands and an explanation of what each screenshot is intended to show:

- [Lab 01 – Resource Governance and RBAC](../labs/lab-01-resource-governance-rbac/evidence-index.md)
- [Lab 02 – Compute, Network and Linux Operations](../labs/lab-02-compute-network-linux/evidence-index.md)
- [Lab 03 – Storage, Integrity and Recovery](../labs/lab-03-storage-integrity-recovery/evidence-index.md)
- [Lab 04 – Monitoring, Audit and Assurance](../labs/lab-04-monitoring-audit-assurance/evidence-index.md)

## Screenshot checklist

Save each original screenshot in the folder shown below. Keep the filenames exactly as listed so that the links in the lab documentation remain consistent.

| Evidence ID | Lab | What the screenshot should show | Expected file | Status |
|---|---:|---|---|---|
| E01-01 | 01 | Resource group creation and tags | `evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.png` | Added |
| E01-02 | 01 | Reader role assignment at the intended scope | `evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png` | Added |
| E01-03 | 01 | Test showing that the Reader role cannot perform a write action | `evidence/images/lab01-resource-governance/E01-03-write-denial.png` | Added |
| E01-04 | 01 | Resource lock and policy evaluation | `evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png` | Added |
| E01-05 | 01 | Audit log review | `evidence/images/lab01-resource-governance/E01-05-audit-log-review.png` | Added |
| E01-06 | 01 | Resource lock removal | `evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png` | Added |
| E02-01 | 02 | Simulated VM lifecycle operations | `evidence/images/lab02-compute-network-linux/E02-01-vm-lifecycle.png` | Added |
| E02-02 | 02 | NSG rule decision tests | `evidence/images/lab02-compute-network-linux/E02-02-nsg-decision-tests.png` | Added |
| E02-03 | 02 | Temporary SSH exposure finding in the simulator | `evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png` | Added |
| E02-04 | 02 | Policy check after the SSH rule was remediated | `evidence/images/lab02-compute-network-linux/E02-04-policy-after-remediation.png` | Added |
| E02-05 | 02 | Local Linux HTTP health service running | `evidence/images/lab02-compute-network-linux/E02-05-http-service-running.png` | Added |
| E02-06 | 02 | Localhost port verification | `evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png` | Added |
| E02-07 | 02 | HTTP health-check response from the local service | `evidence/images/lab02-compute-network-linux/E02-07-http-health-check.png` | Added |
| E03-01 | 03 | Simulated storage setup | `evidence/images/lab03-storage-integrity-recovery/E03-01-storage-creation.png` | Added |
| E03-02 | 03 | Storage policy findings before remediation | `evidence/images/lab03-storage-integrity-recovery/E03-02-storage-policy-before-remediation.png` | Added |
| E03-03 | 03 | Storage policy results after hardening | `evidence/images/lab03-storage-integrity-recovery/E03-03-storage-policy-after-remediation.png` | Added |
| E03-04 | 03 | Blob upload | `evidence/images/lab03-storage-integrity-recovery/E03-04-blob-upload.png` | Added |
| E03-05 | 03 | Blob integrity verification | `evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.png` | Added |
| E03-06 | 03 | Storage inventory review | `evidence/images/lab03-storage-integrity-recovery/E03-06-storage-inventory.png` | Added |
| E03-07 | 03 | Backup creation | `evidence/images/lab03-storage-integrity-recovery/E03-07-backup-creation.png` | Added |
| E03-08 | 03 | VM state before the restore test | `evidence/images/lab03-storage-integrity-recovery/E03-08-vm-state-before-restore.png` | Added |
| E03-09 | 03 | Backup restoration | `evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.png` | Added |
| E03-10 | 03 | VM state after the restore test | `evidence/images/lab03-storage-integrity-recovery/E03-10-vm-state-after-restore.png` | Added |
| E04-01 | 04 | Monitoring rule configuration | `evidence/images/lab04-monitoring-audit-assurance/E04-01-monitoring-rule.png` | Added |
| E04-02 | 04 | Submitted metric samples | `evidence/images/lab04-monitoring-audit-assurance/E04-02-metric-samples.png` | Added |
| E04-03 | 04 | CPU alert evaluation | `evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.png` | Added |
| E04-04 | 04 | Audit log review | `evidence/images/lab04-monitoring-audit-assurance/E04-04-audit-log-review.png` | Added |
| E04-05 | 04 | Policy compliance review | `evidence/images/lab04-monitoring-audit-assurance/E04-05-policy-compliance-review.png` | Added |
| E04-06 | 04 | Resource group configuration review | `evidence/images/lab04-monitoring-audit-assurance/E04-06-resource-group-review.png` | Added |
| E04-07 | 04 | NSG security review | `evidence/images/lab04-monitoring-audit-assurance/E04-07-nsg-security-review.png` | Added |
| E04-08 | 04 | Completed risk register | `evidence/images/lab04-monitoring-audit-assurance/E04-08-completed-risk-register.png` | Added |
| E04-09 | 04 | Final JSON report | `evidence/images/lab04-monitoring-audit-assurance/E04-09-final-report-json.png` | Added |
| E04-10 | 04 | JSON checksum verification | `evidence/images/lab04-monitoring-audit-assurance/E04-10-json-checksum-verification.png` | Added |

## Other supporting evidence

| Item | Location | Status |
|---|---|---|
| Final assurance JSON | `evidence/cloud_operations_report.json` | Added — original practical report |
| JSON SHA-256 checksum | `evidence/SHA256SUMS.txt` | Generated and verified |
| Risk register (CSV) | `evidence/risk-register/risk_register.csv` | Completed; risk scores are assessment estimates |
| Risk register (Markdown) | `evidence/risk-register/risk_register.md` | Completed; reflects the same assessment estimates |
| Terminal logs | `evidence/logs/lab01/` to `lab04/` | Optional; add only if you saved the original terminal output |

## Before publishing

A few checks are worth doing before committing the evidence:

1. Confirm that each screenshot is present at the listed path and that its filename matches the index.
2. Keep the original `cloud_operations_report.json` from the practical environment. Do not recreate or edit it to make it fit the repository.
3. Run `./scripts/generate-checksum.sh` and `./scripts/verify-evidence.sh` from the repository root.
4. Compare the generated hash with the value recorded in the assessment report. If the values differ, check that you have the correct original JSON file.
5. Review all screenshots and logs for passwords, tokens, private keys or personal information before making the repository public.

The screenshot entries are marked as added based on the completed evidence set. Keep the filenames and paths unchanged so the lab documentation continues to point to the correct files.
