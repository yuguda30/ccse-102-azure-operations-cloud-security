# Risk Register

Completed for the CCSE-102 practical assessment. All scores are **assessment estimates made for a training exercise**, not measured production risk values.

## Scoring note

- Likelihood and impact are rated on an assumed 1 to 5 scale (1 = low, 5 = high).
- Risk score = likelihood × impact.
- Residual risk is my estimate of the risk remaining after the proposed control is applied.

## Important context

R-002, R-003 and R-004 describe **temporary, deliberately introduced test configurations** in the offline simulator. They are *simulated security findings*, not confirmed real-world security incidents. No real cloud resource was exposed. R-005 is based on simulator-generated metric samples, so no real workload was measured.

## Register

| Risk ID | Category | Observed weakness / risk | L | I | Score | Proposed control | Owner | Evidence | Residual risk |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R-001 | Identity and Access Management | Risk of excessive permissions if role assignments are not reviewed | 2 | 4 | 8 | Apply least privilege and conduct regular access reviews | Security Administrator | Lab 01 RBAC and authorisation denial (E01-02, E01-03) | Low |
| R-002 | Network Security | Unrestricted SSH access was temporarily introduced during testing (simulated security finding) | 3 | 5 | 15 | Restrict SSH to trusted IP ranges and regularly review network rules | Network Administrator | Lab 02 policy finding and remediation (E02-03, E02-04) | Medium |
| R-003 | Cloud Storage | Public access was temporarily enabled during testing (simulated security finding) | 3 | 5 | 15 | Disable public access and review storage permissions | Cloud Administrator | Lab 03 storage policy before and after remediation (E03-02, E03-03) | Low |
| R-004 | Data Transmission | HTTPS-only enforcement was temporarily disabled (simulated security finding) | 3 | 4 | 12 | Enforce HTTPS for storage connections | Cloud Administrator | Lab 03 storage policy findings (E03-02, E03-03) | Low |
| R-005 | Virtual Machine Operations | High CPU utilisation reached 86% and 94% (simulator-generated samples) | 3 | 3 | 9 | Monitor resource utilisation and investigate unusual activity | IT Operations Team | Lab 04 CPU alerts (E04-02, E04-03) | Medium |

## Why R-002 and R-005 stay at Medium

- **R-002:** The risky rule was removed and the policy check returned zero findings, but the risk of a similar rule being added again remains unless network changes are reviewed regularly.
- **R-005:** An alert shows that a threshold was crossed, not why. Without an investigation of cause, the residual risk cannot honestly be rated lower.

The CSV version is in [risk_register.csv](risk_register.csv).
