# Master Evidence Index

> **Screenshots must be your own.** Every entry below is a placeholder until you add an original screenshot from your own practical work. Do not use stock images, edited images or screenshots from anyone else. Do not copy or fabricate terminal output.
> Entries are shown in code formatting on purpose so that GitHub does not display broken images before the files exist.

This table lists every expected screenshot. Detailed entries (commands, what each image proves) are in each lab's `evidence-index.md`:

- [Lab 01](../labs/lab-01-resource-governance-rbac/evidence-index.md)
- [Lab 02](../labs/lab-02-compute-network-linux/evidence-index.md)
- [Lab 03](../labs/lab-03-storage-integrity-recovery/evidence-index.md)
- [Lab 04](../labs/lab-04-monitoring-audit-assurance/evidence-index.md)

## Screenshots

| Evidence ID | Lab | Activity | Expected path | Status |
| --- | --- | --- | --- | --- |
| E01-01 | 01 | Resource group creation | `evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.png` | `[PLACEHOLDER]` |
| E01-02 | 01 | Scoped RBAC assignment | `evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png` | `[PLACEHOLDER]` |
| E01-03 | 01 | Least-privilege test | `evidence/images/lab01-resource-governance/E01-03-write-denial.png` | `[PLACEHOLDER]` |
| E01-04 | 01 | Resource lock and policy evaluation | `evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png` | `[PLACEHOLDER]` |
| E01-05 | 01 | Audit review | `evidence/images/lab01-resource-governance/E01-05-audit-log-review.png` | `[PLACEHOLDER]` |
| E01-06 | 01 | Lock removal | `evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png` | `[PLACEHOLDER]` |
| E02-01 | 02 | Simulated VM management | `evidence/images/lab02-compute-network-linux/E02-01-vm-lifecycle.png` | `[PLACEHOLDER]` |
| E02-02 | 02 | NSG decision testing | `evidence/images/lab02-compute-network-linux/E02-02-nsg-decision-tests.png` | `[PLACEHOLDER]` |
| E02-03 | 02 | Simulated security finding | `evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png` | `[PLACEHOLDER]` |
| E02-04 | 02 | Remediation and re-check | `evidence/images/lab02-compute-network-linux/E02-04-policy-after-remediation.png` | `[PLACEHOLDER]` |
| E02-05 | 02 | Real local Linux service | `evidence/images/lab02-compute-network-linux/E02-05-http-service-running.png` | `[PLACEHOLDER]` |
| E02-06 | 02 | Real local Linux verification | `evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png` | `[PLACEHOLDER]` |
| E02-07 | 02 | Real local Linux verification | `evidence/images/lab02-compute-network-linux/E02-07-http-health-check.png` | `[PLACEHOLDER]` |
| E03-01 | 03 | Simulated storage setup | `evidence/images/lab03-storage-integrity-recovery/E03-01-storage-creation.png` | `[PLACEHOLDER]` |
| E03-02 | 03 | Simulated security findings | `evidence/images/lab03-storage-integrity-recovery/E03-02-storage-policy-before-remediation.png` | `[PLACEHOLDER]` |
| E03-03 | 03 | Storage hardening | `evidence/images/lab03-storage-integrity-recovery/E03-03-storage-policy-after-remediation.png` | `[PLACEHOLDER]` |
| E03-04 | 03 | Blob upload | `evidence/images/lab03-storage-integrity-recovery/E03-04-blob-upload.png` | `[PLACEHOLDER]` |
| E03-05 | 03 | Integrity verification | `evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.png` | `[PLACEHOLDER]` |
| E03-06 | 03 | Inventory review | `evidence/images/lab03-storage-integrity-recovery/E03-06-storage-inventory.png` | `[PLACEHOLDER]` |
| E03-07 | 03 | Backup | `evidence/images/lab03-storage-integrity-recovery/E03-07-backup-creation.png` | `[PLACEHOLDER]` |
| E03-08 | 03 | Recovery test (before) | `evidence/images/lab03-storage-integrity-recovery/E03-08-vm-state-before-restore.png` | `[PLACEHOLDER]` |
| E03-09 | 03 | Recovery test (restore) | `evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.png` | `[PLACEHOLDER]` |
| E03-10 | 03 | Recovery test (after) | `evidence/images/lab03-storage-integrity-recovery/E03-10-vm-state-after-restore.png` | `[PLACEHOLDER]` |
| E04-01 | 04 | Monitoring configuration | `evidence/images/lab04-monitoring-audit-assurance/E04-01-monitoring-rule.png` | `[PLACEHOLDER]` |
| E04-02 | 04 | Metric submission | `evidence/images/lab04-monitoring-audit-assurance/E04-02-metric-samples.png` | `[PLACEHOLDER]` |
| E04-03 | 04 | Alert evaluation | `evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.png` | `[PLACEHOLDER]` |
| E04-04 | 04 | Audit review | `evidence/images/lab04-monitoring-audit-assurance/E04-04-audit-log-review.png` | `[PLACEHOLDER]` |
| E04-05 | 04 | Security assurance | `evidence/images/lab04-monitoring-audit-assurance/E04-05-policy-compliance-review.png` | `[PLACEHOLDER]` |
| E04-06 | 04 | Configuration review | `evidence/images/lab04-monitoring-audit-assurance/E04-06-resource-group-review.png` | `[PLACEHOLDER]` |
| E04-07 | 04 | Configuration review | `evidence/images/lab04-monitoring-audit-assurance/E04-07-nsg-security-review.png` | `[PLACEHOLDER]` |
| E04-08 | 04 | Risk assessment | `evidence/images/lab04-monitoring-audit-assurance/E04-08-completed-risk-register.png` | `[PLACEHOLDER]` |
| E04-09 | 04 | Final evidence generation | `evidence/images/lab04-monitoring-audit-assurance/E04-09-final-report-json.png` | `[PLACEHOLDER]` |
| E04-10 | 04 | Evidence integrity | `evidence/images/lab04-monitoring-audit-assurance/E04-10-json-checksum-verification.png` | `[PLACEHOLDER]` |

## Non-image evidence

| Item | Location | Status |
| --- | --- | --- |
| Final assurance JSON | `evidence/cloud_operations_report.json` | `[PLACEHOLDER]`: replace with the original generated file |
| JSON SHA-256 | `evidence/SHA256SUMS.txt` | `[PLACEHOLDER]`: generate with `scripts/generate-checksum.sh` |
| Risk register (CSV) | `evidence/risk-register/risk_register.csv` | Completed from my assessment (estimates) |
| Risk register (Markdown) | `evidence/risk-register/risk_register.md` | Completed from my assessment (estimates) |
| Terminal logs | `evidence/logs/lab01` to `lab04` | `[PLACEHOLDER]`: optional text copies of my original terminal output |
