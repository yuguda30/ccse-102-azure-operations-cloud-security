# Security Architecture and Workflow

A simple view of the simulated environment and the controls tested. This describes a training setup, not a production design.

## Logical layout (simulated)

```mermaid
flowchart TD
    SUB["Simulated subscription ICDFA-SIM-001"] --> RG["Resource group rg-icdfa-lab<br/>tags: owner, environment"]
    RG --> VM["vm-demo (B1s)"]
    RG --> NSG["nsg-demo<br/>default deny + SSH from 192.168.56.0/24"]
    RG --> ST["sticdfalab<br/>blob: operations-file"]
    RG --> BK["backup: known-good"]
    RG --> MON["monitor rule: high-cpu (85%)"]
    ADM["student-admin (broad rights)"] -.-> SUB
    ANA["analyst (Reader at group scope)"] -.-> RG

    subgraph LOCAL["Real Ubuntu process (not an Azure resource)"]
        HS["Python health service<br/>127.0.0.1:8088/health"]
    end
```

The health service is a separate real process on the Ubuntu VM. It is not attached to `vm-demo` or `nsg-demo`.

## Controls tested

| Control area | What I tested | Lab | Risk |
| --- | --- | --- | --- |
| Governance | Resource group, tags, lock | 01 | R-001 |
| Access control | Scoped Reader role, denied write | 01 | R-001 |
| Network security | Default deny, restricted SSH, removal of open SSH rule | 02 | R-002 |
| Storage security | Private access, HTTPS-only | 03 | R-003, R-004 |
| Integrity | SHA-256 verification of a blob | 03 | n/a |
| Recovery | Backup and restore (inventory only) | 03 | n/a |
| Monitoring | CPU threshold rule and alerts | 04 | R-005 |
| Audit | Audit log review (24 events) | 01, 04 | R-001 |
| Assurance | Policy check, final JSON, SHA-256 | 04 | all |

## Workflow

Ubuntu VirtualBox environment → ICDFA offline simulator → Labs 01 to 04 → evidence collection → risk assessment → final JSON assurance report. The root [README](../README.md) shows this as a diagram.
