# Lab 01 Evidence Index: Resource Governance, RBAC and Policy

This index brings together the screenshots captured during Lab 01. The six evidence files are stored in `evidence/images/lab01-resource-governance/` and are referenced below alongside the related commands and a short explanation of what each screenshot demonstrates.

## E01-01: Resource group and tags

- **Activity:** Resource group creation
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.PNG`
- **Commands:**

  ```text
  python3 azlocal.py group create rg-icdfa-lab --owner Student --environment training
  python3 azlocal.py group list
  ```

- **What the screenshot shows:** The simulated resource group `rg-icdfa-lab` was created with the tags `owner=Student` and `environment=training`. The group list confirms that it was created.
- **Status:** Added

![E01-01 Resource group and tags](../../evidence/images/lab01-resource-governance/E01-01-resource-group-and-tags.png)

## E01-02: Reader role assignment

- **Activity:** Scoped RBAC assignment
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png`
- **Command:**

  ```text
  python3 azlocal.py access assign analyst Reader group:rg-icdfa-lab
  ```

- **What the screenshot shows:** The simulated principal `analyst` was assigned the Reader role at `group:rg-icdfa-lab` scope. This is the resource-group scope, not the subscription scope.
- **Status:** Added

![E01-02 Reader role assignment](../../evidence/images/lab01-resource-governance/E01-02-reader-role-assignment.png)

## E01-03: Write access check and denied VM creation

- **Activity:** Least-privilege test
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-03-write-denial.png`
- **Commands:**

  ```text
  python3 azlocal.py access check analyst write group:rg-icdfa-lab
  python3 azlocal.py --actor analyst vm create denied-demo --group rg-icdfa-lab
  ```

- **What the screenshot shows:** The access check returned `permitted=false`, and the attempt by `analyst` to create a VM was denied. This demonstrates that the assigned Reader role does not provide write permission.
- **Status:** Added

![E01-03 Write access check and denied VM creation](../../evidence/images/lab01-resource-governance/E01-03-write-denial.png)

## E01-04: Resource lock and policy check

- **Activity:** Resource lock and policy evaluation
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png`
- **Commands:**

  ```text
  python3 azlocal.py group lock rg-icdfa-lab
  python3 azlocal.py policy
  ```

- **What the screenshot shows:** A lock was applied to the simulated resource group. The policy check returned `checked=1`, `findings=0` and `simulation=true`.
- **Status:** Added

![E01-04 Resource lock and policy check](../../evidence/images/lab01-resource-governance/E01-04-resource-lock-and-policy.png)

## E01-05: Audit log review

- **Activity:** Audit review
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-05-audit-log-review.png`
- **Command:**

  ```text
  python3 azlocal.py monitor logs --limit 12
  ```

- **What the screenshot shows:** The simulator's audit log records the actors, actions and outcomes. The displayed activity includes the Reader assignment by `student-admin` with an `ok` outcome, the access check and the denied write attempt by `analyst`.
- **Status:** Added

![E01-05 Audit log review](../../evidence/images/lab01-resource-governance/E01-05-audit-log-review.png)

## E01-06: Resource group unlock

- **Activity:** Lock removal
- **Evidence file:** `evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png`
- **Command:**

  ```text
  python3 azlocal.py group unlock rg-icdfa-lab
  ```

- **What the screenshot shows:** The lock was removed after the governance test, returning the simulated resource group to its normal state.
- **Status:** Added

![E01-06 Resource group unlock](../../evidence/images/lab01-resource-governance/E01-06-resource-group-unlock.png)
