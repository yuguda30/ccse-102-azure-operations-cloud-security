# Lab 01 Findings

## Observations

| # | Observation | Evidence |
| --- | --- | --- |
| 1 | Resource group `rg-icdfa-lab` created with tags `owner=Student` and `environment=training` | E01-01 |
| 2 | `analyst` assigned Reader at `group:rg-icdfa-lab` | E01-02 |
| 3 | Write check for `analyst` returned `permitted=false`; VM creation by `analyst` was denied | E01-03 |
| 4 | Lock applied; policy check returned `checked=1`, `findings=0`, `simulation=true` | E01-04 |
| 5 | Audit log showed the RBAC assignment, the access check and the denied write | E01-05 |
| 6 | Lock removed | E01-06 |

## Audit events I looked for

- **RBAC assignment:** `student-admin` assigned Reader to `analyst` at `group:rg-icdfa-lab`, outcome `ok`.
- **RBAC check:** `analyst` write permission returned `permitted=false`.
- **Authorisation event:** actor `analyst`, write operation on `group:rg-icdfa-lab`, outcome `denied`.

## Why these controls matter

- **Tagging:** Tags such as `owner` and `environment` show who is responsible for a resource and what it is for. That helps with cost tracking, clean-up and incident response.
- **Scoped RBAC:** Assigning a role at resource-group scope limits where it applies. A role at subscription scope would reach far more resources.
- **Least privilege:** `analyst` only needs to view resources, so Reader is enough. Giving more would create unnecessary risk if the account were misused or compromised.
- **Resource locks:** A lock helps prevent accidental change or deletion. It is a safety control, not a replacement for access control.
- **Audit trail:** The log let me confirm what happened, who did it and whether it was allowed. Denied attempts are as useful as successful ones.
- **Policy compliance:** A policy check turns a rule into a repeatable test. A result of `findings=0` here only means the simulator's checks found nothing at that moment.

## Questions I answered during the lab

- **Who could create resources and why?** The simulator's `student-admin` principal has broad rights at subscription scope. `analyst` has only Reader at group scope.
- **Why could Reader not create a VM?** Reader allows viewing but not write operations, and creating a VM is a write operation.
- **How would a real administrator check this?** In real Azure they could use the Access control (IAM) blade and Azure Policy compliance view. I did not use those here; this is the real-world equivalent, not something I performed.

## Limitation

The simulator does not authenticate through Microsoft Entra ID and does not create real Azure resources. These results show I understand the concepts, not that I configured real Azure RBAC.
