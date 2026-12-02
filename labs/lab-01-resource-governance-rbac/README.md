# Lab 01: Resource Governance, RBAC and Policy

> **Scope:** Everything in this lab was done in the ICDFA offline Azure-style simulator (subscription `ICDFA-SIM-001`). No real Azure tenant, Microsoft Entra ID or Azure RBAC was used.

## Objective

Practise resource organisation, least-privilege access, scoped role assignments, write-access restrictions, resource locks, policy checks and audit review.

## What I did

| Step | Activity | Type |
| --- | --- | --- |
| 1 | Initialised the simulator | Simulated |
| 2 | Created resource group `rg-icdfa-lab` with tags `owner=Student` and `environment=training` | Simulated |
| 3 | Assigned the simulated principal `analyst` the Reader role at `group:rg-icdfa-lab` | Simulated |
| 4 | Checked write permission for `analyst` (`permitted=false`) | Simulated |
| 5 | Tried to create a VM as `analyst` (denied) | Simulated |
| 6 | Applied a resource lock, ran the policy check (`checked=1`, `findings=0`, `simulation=true`), then removed the lock | Simulated |
| 7 | Reviewed the audit log | Simulated |

## Result in one line

A Reader at resource-group scope could not write, the denial was recorded in the audit log, and the policy check returned zero findings.

## Files in this lab

- [commands.md](commands.md): commands used and what each does
- [findings.md](findings.md): observations and explanations
- [evidence-index.md](evidence-index.md): expected screenshots (E01-01 to E01-06)

Related risk: **R-001** in the [risk register](../../evidence/risk-register/risk_register.md).
