# Lab 04 Evidence Index: Monitoring, Audit and Assurance

> **Screenshots must be your own.** Every entry below is a placeholder until you add an original screenshot from your own practical work. Do not use stock images, edited images or screenshots from anyone else. Do not copy or fabricate terminal output.
> Entries are shown in code formatting on purpose so that GitHub does not display broken images before the files exist.

Image folder: `evidence/images/lab04-monitoring-audit-assurance/`

Status values: `[PLACEHOLDER]` = screenshot not inserted yet. Change to `[INSERTED]` after you add the real file.

## E04-01: Monitoring rule

- **Lab / activity:** Lab 04, Monitoring configuration
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-01-monitoring-rule.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py monitor rule high-cpu --threshold 85
  ```

- **What it proves:** The `high-cpu` rule was enabled for the `cpu_percent` metric with an 85% threshold.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-01-monitoring-rule.png]`
- **Embed once inserted:** `![E04-01 Monitoring rule](../../evidence/images/lab04-monitoring-audit-assurance/E04-01-monitoring-rule.png)`

## E04-02: Metric samples

- **Lab / activity:** Lab 04, Metric submission
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-02-metric-samples.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py monitor sample
  ```

- **What it proves:** Four simulator-generated (synthetic) samples were recorded: `vm-demo` 32%, 86% and 94%, and `storage-demo` 8%.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-02-metric-samples.png]`
- **Embed once inserted:** `![E04-02 Metric samples](../../evidence/images/lab04-monitoring-audit-assurance/E04-02-metric-samples.png)`

## E04-03: CPU alerts

- **Lab / activity:** Lab 04, Alert evaluation
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py monitor alerts
  ```

- **What it proves:** Two alerts were raised for `vm-demo`, at 86% and 94%, because both exceeded the 85% threshold. The 32% and 8% samples did not.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-03-cpu-alerts.png]`
- **Embed once inserted:** `![E04-03 CPU alerts](../../evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.png)`

## E04-04: Audit log review

- **Lab / activity:** Lab 04, Audit review
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-04-audit-log-review.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py monitor logs --limit 25
  ```

- **What it proves:** The audit review returned 24 events covering administrative and security-related operations across the four labs.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-04-audit-log-review.png]`
- **Embed once inserted:** `![E04-04 Audit log review](../../evidence/images/lab04-monitoring-audit-assurance/E04-04-audit-log-review.png)`

## E04-05: Final policy compliance review

- **Lab / activity:** Lab 04, Security assurance
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-05-policy-compliance-review.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py policy
  ```

- **What it proves:** The final policy check returned `checked=3`, `findings=0` and `simulation=true`.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-05-policy-compliance-review.png]`
- **Embed once inserted:** `![E04-05 Final policy compliance review](../../evidence/images/lab04-monitoring-audit-assurance/E04-05-policy-compliance-review.png)`

## E04-06: Resource group review

- **Lab / activity:** Lab 04, Configuration review
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-06-resource-group-review.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py group list
  ```

- **What it proves:** The resource group is present, still carries its training tags and is unlocked.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-06-resource-group-review.png]`
- **Embed once inserted:** `![E04-06 Resource group review](../../evidence/images/lab04-monitoring-audit-assurance/E04-06-resource-group-review.png)`

## E04-07: NSG security review

- **Lab / activity:** Lab 04, Configuration review
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-07-nsg-security-review.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py nsg list
  ```

- **What it proves:** `nsg-demo` retained default-deny, with SSH allowed only from `192.168.56.0/24`.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-07-nsg-security-review.png]`
- **Embed once inserted:** `![E04-07 NSG security review](../../evidence/images/lab04-monitoring-audit-assurance/E04-07-nsg-security-review.png)`

## E04-08: Completed risk register

- **Lab / activity:** Lab 04, Risk assessment
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-08-completed-risk-register.png`
- **Command(s) or action shown:**

  ```text
  cat templates/risk_register.csv   # path inside the ICDFA lab package; published copy: evidence/risk-register/risk_register.csv
  ```

- **What it proves:** The completed five-entry risk register (R-001 to R-005) with controls, owners, evidence references and residual-risk estimates.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-08-completed-risk-register.png]`
- **Embed once inserted:** `![E04-08 Completed risk register](../../evidence/images/lab04-monitoring-audit-assurance/E04-08-completed-risk-register.png)`

## E04-09: Final report JSON

- **Lab / activity:** Lab 04, Final evidence generation
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-09-final-report-json.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py report --output evidence/cloud_operations_report.json
  cat evidence/cloud_operations_report.json
  ```

- **What it proves:** The generated report records the final simulated environment (one resource group, one running VM, one NSG, one storage account with a blob, and the CPU alert rule).
- **Status:** `[PLACEHOLDER: insert original screenshot E04-09-final-report-json.png]`
- **Embed once inserted:** `![E04-09 Final report JSON](../../evidence/images/lab04-monitoring-audit-assurance/E04-09-final-report-json.png)`

## E04-10: JSON checksum verification

- **Lab / activity:** Lab 04, Evidence integrity
- **Expected file:** `evidence/images/lab04-monitoring-audit-assurance/E04-10-json-checksum-verification.png`
- **Command(s) or action shown:**

  ```text
  sha256sum evidence/cloud_operations_report.json
  ```

- **What it proves:** The SHA-256 of the final JSON file was calculated from the actual file so the evidence can be checked for later changes.
- **Status:** `[PLACEHOLDER: insert original screenshot E04-10-json-checksum-verification.png]`
- **Embed once inserted:** `![E04-10 JSON checksum verification](../../evidence/images/lab04-monitoring-audit-assurance/E04-10-json-checksum-verification.png)`

