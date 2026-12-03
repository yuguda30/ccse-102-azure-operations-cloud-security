  # Lab 04 Evidence Index: Monitoring, Audit and Assurance

This index lists the screenshots captured during Lab 04. The evidence covers monitoring configuration and alert evaluation, audit log review, final policy compliance, resource and network security reviews, risk assessment, and report integrity verification.

**Evidence folder:** `evidence/images/lab04-monitoring-audit-assurance/`

All ten evidence items are listed below.

## E04-01: Monitoring rule

- **Activity:** Monitoring configuration
- **Command shown:**
  ```text
  python3 azlocal.py monitor rule high-cpu --threshold 85
  ```
- **Evidence:** Shows that the `high-cpu` monitoring rule was enabled for the `cpu_percent` metric with an 85% threshold in the ICDFA simulator.
- **Screenshot:** `E04-01-monitoring-rule.png`

![E04-01 Monitoring rule](../../evidence/images/lab04-monitoring-audit-assurance/E04-01-monitoring-rule.PNG)

## E04-02: Metric samples

- **Activity:** Metric submission
- **Command shown:**
  ```text
  python3 azlocal.py monitor sample
  ```
- **Evidence:** Shows four simulator-generated (synthetic) metric samples: `vm-demo` at 32%, 86% and 94%, and `storage-demo` at 8%.
- **Screenshot:** `E04-02-metric-samples.png`

![E04-02 Metric samples](../../evidence/images/lab04-monitoring-audit-assurance/E04-02-metric-samples.PNG)

## E04-03: CPU alerts

- **Activity:** Alert evaluation
- **Command shown:**
  ```text
  python3 azlocal.py monitor alerts
  ```
- **Evidence:** Shows two alerts for `vm-demo`, at 86% and 94%, because both samples exceeded the configured 85% threshold. The 32% and 8% samples did not exceed the threshold.
- **Screenshot:** `E04-03-cpu-alerts.png`

![E04-03 CPU alerts](../../evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.PNG)

## E04-04: Audit log review

- **Activity:** Audit review
- **Command shown:**
  ```text
  python3 azlocal.py monitor logs --limit 25
  ```
- **Evidence:** Shows the audit review returning 24 events covering administrative and security-related operations across the four labs.
- **Screenshot:** `E04-04-audit-log-review.png`

![E04-04 Audit log review](../../evidence/images/lab04-monitoring-audit-assurance/E04-04-audit-log-review.PNG)

## E04-05: Final policy compliance review

- **Activity:** Security assurance and policy re-check
- **Command shown:**
  ```text
  python3 azlocal.py policy
  ```
- **Evidence:** Shows the final simulated policy check returning `checked=3`, `findings=0` and `simulation=true`. This is a simulator result, not a live cloud compliance assessment.
- **Screenshot:** `E04-05-policy-compliance-review.png`

![E04-05 Final policy compliance review](../../evidence/images/lab04-monitoring-audit-assurance/E04-05-policy-compliance-review.PNG)

## E04-06: Resource group review

- **Activity:** Resource configuration review
- **Command shown:**
  ```text
  python3 azlocal.py group list
  ```
- **Evidence:** Shows the resource group in the simulator, including its training tags and unlocked status.
- **Screenshot:** `E04-06-resource-group-review.png`

![E04-06 Resource group review](../../evidence/images/lab04-monitoring-audit-assurance/E04-06-resource-group-review.PNG)

## E04-07: NSG security review

- **Activity:** Network security configuration review
- **Command shown:**
  ```text
  python3 azlocal.py nsg list
  ```
- **Evidence:** Shows that `nsg-demo` retained its default-deny configuration, with SSH permitted only from `192.168.56.0/24`.
- **Screenshot:** `E04-07-nsg-security-review.png`

![E04-07 NSG security review](../../evidence/images/lab04-monitoring-audit-assurance/E04-07-nsg-security-review.PNG)

## E04-08: Completed risk register

- **Activity:** Risk assessment
- **Command shown:**
  ```text
  cat templates/risk_register.csv
  ```
  The template is located inside the ICDFA lab package. The published copy is `evidence/risk-register/risk_register.csv`.
- **Evidence:** Shows the completed five-entry risk register (`R-001` to `R-005`), including controls, owners, evidence references and residual-risk estimates.
- **Screenshot:** `E04-08-completed-risk-register.png`

![E04-08 Completed risk register](../../evidence/images/lab04-monitoring-audit-assurance/E04-08-completed-risk-register.PNG)

## E04-09: Final report JSON

- **Activity:** Final evidence generation
- **Commands shown:**
  ```text
  python3 azlocal.py report --output evidence/cloud_operations_report.json
  cat evidence/cloud_operations_report.json
  ```
- **Evidence:** Shows the generated report recording the final simulated environment: one resource group, one running VM, one NSG, one storage account with a blob, and the CPU alert rule.
- **Screenshot:** `E04-09-final-report-json.png`

![E04-09 Final report JSON](../../evidence/images/lab04-monitoring-audit-assurance/E04-09-final-report-json.PNG)

## E04-10: JSON checksum verification

- **Activity:** Evidence integrity verification
- **Command shown:**
  ```text
  sha256sum evidence/cloud_operations_report.json
  ```
- **Evidence:** Shows the SHA-256 checksum calculated from the final JSON report file. The checksum can be used to check whether the file changes later.
- **Screenshot:** `E04-10-json-checksum-verification.png`

![E04-10 JSON checksum verification](../../evidence/images/lab04-monitoring-audit-assurance/E04-10-json-checksum-verification.PNG)

## Evidence notes

The monitoring samples, alerts, audit events, policy results, resource group and NSG reviews, and report generation document activities completed in the ICDFA simulator. The metric samples are synthetic simulator-generated values and should not be described as measurements from live infrastructure.

The risk register and JSON checksum evidence document the associated assurance and evidence-integrity work. These records should be presented as lab evidence, not as proof of a live cloud monitoring or compliance deployment.
