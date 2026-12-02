# Lab 01 Evidence Index: Resource Governance, RBAC and Policy

> **Screenshots must be your own.** Every entry below is a placeholder until you add an original screenshot from your own practical work. Do not use stock images, edited images or screenshots from anyone else. Do not copy or fabricate terminal output.
> Entries are shown in code formatting on purpose so that GitHub does not display broken images before the files exist.

Image folder: `evidence/images/lab01-resource-governance/`

Status values: `[PLACEHOLDER]` = screenshot not inserted yet. Change to `[INSERTED]` after you add the real file.

## E01-01: Resource group and tags

- **Lab / activity:** Lab 01, Resource group creation
- **Expected file:** `evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py group create rg-icdfa-lab --owner Student --environment training
  python3 azlocal.py group list
  ```

- **What it proves:** The simulated resource group `rg-icdfa-lab` was created with the tags `owner=Student` and `environment=training`, and appears in the group listing.
- **Status:** `[PLACEHOLDER: insert original screenshot E01-01-resource-group-and-tags.png]`
- **Embed once inserted:** `![E01-01 Resource group and tags](../../evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.png)`

## E01-02: Reader role assignment

- **Lab / activity:** Lab 01, Scoped RBAC assignment
- **Expected file:** `evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py access assign analyst Reader group:rg-icdfa-lab
  ```

- **What it proves:** The simulated principal `analyst` was given the Reader role at `group:rg-icdfa-lab` scope (resource-group level, not subscription level).
- **Status:** `[PLACEHOLDER: insert original screenshot E01-02-reader-role-assignment.png]`
- **Embed once inserted:** `![E01-02 Reader role assignment](../../evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png)`

## E01-03: Write access check and denied VM creation

- **Lab / activity:** Lab 01, Least-privilege test
- **Expected file:** `evidence/images/lab01-resource-governance/E01-03-write-denial.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py access check analyst write group:rg-icdfa-lab
  python3 azlocal.py --actor analyst vm create denied-demo --group rg-icdfa-lab
  ```

- **What it proves:** The access check returned `permitted=false` and the VM creation attempt by `analyst` was denied, showing that Reader does not grant write permission.
- **Status:** `[PLACEHOLDER: insert original screenshot E01-03-write-denial.png]`
- **Embed once inserted:** `![E01-03 Write access check and denied VM creation](../../evidence/images/lab01-resource-governance/E01-03-write-denial.png)`

## E01-04: Resource lock and policy check

- **Lab / activity:** Lab 01, Resource lock and policy evaluation
- **Expected file:** `evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py group lock rg-icdfa-lab
  python3 azlocal.py policy
  ```

- **What it proves:** A lock was applied to the simulated resource group and the policy check returned `checked=1`, `findings=0` and `simulation=true`.
- **Status:** `[PLACEHOLDER: insert original screenshot E01-04-resource-lock-and-policy.png]`
- **Embed once inserted:** `![E01-04 Resource lock and policy check](../../evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png)`

## E01-05: Audit log review

- **Lab / activity:** Lab 01, Audit review
- **Expected file:** `evidence/images/lab01-resource-governance/E01-05-audit-log-review.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py monitor logs --limit 12
  ```

- **What it proves:** The simulator recorded actors, actions and outcomes, including the Reader assignment by `student-admin` (outcome `ok`), the access check, and the denied write by `analyst`.
- **Status:** `[PLACEHOLDER: insert original screenshot E01-05-audit-log-review.png]`
- **Embed once inserted:** `![E01-05 Audit log review](../../evidence/images/lab01-resource-governance/E01-05-audit-log-review.png)`

## E01-06: Resource group unlock

- **Lab / activity:** Lab 01, Lock removal
- **Expected file:** `evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py group unlock rg-icdfa-lab
  ```

- **What it proves:** The lock was removed after the governance test, returning the resource group to its normal state.
- **Status:** `[PLACEHOLDER: insert original screenshot E01-06-resource-group-unlock.png]`
- **Embed once inserted:** `![E01-06 Resource group unlock](../../evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png)`

