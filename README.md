# CCSE-102: Azure Operations & Cloud Security Lab

![Environment](https://img.shields.io/badge/environment-offline%20simulator-blue)
![OS](https://img.shields.io/badge/OS-Ubuntu%2026.04.1%20LTS-orange)
![Python](https://img.shields.io/badge/Python-3.14.4-green)
![Cloud](https://img.shields.io/badge/live%20Azure-not%20used-lightgrey)
![License](https://img.shields.io/badge/license-MIT-yellow)

A hands-on Azure-style cloud operations and security assessment using an offline simulator and Ubuntu Linux, covering resource governance, RBAC, network security, storage hardening, integrity verification, backup recovery, monitoring, audit logging, and risk assessment.

**Categories:** Cloud Security | Azure Administration | Linux | IAM | Network Security | Monitoring | Risk Management

## 1. Introduction

This is my first cloud security portfolio project. I completed the 3MTT programme and built my Azure knowledge through training, including AZ-900, and I am now working through the ICDFA Certified Cloud Security Engineer (CCSE) programme. This repository supports my CCSE-102 (Azure Operations & Administration) practical assessment.

It is a training and portfolio project, not a production deployment.

## 2. Project overview

Across four labs I used the ICDFA offline Azure-style simulator (`azlocal.py`) on Ubuntu to practise governance, access control, network rules, storage hardening, recovery, monitoring and risk assessment. I kept evidence for each step and documented both what the exercises showed and what they did not.

## 3. Learning objectives

- Organise resources with groups and tags, and apply least-privilege, scoped RBAC.
- Test access restrictions and read audit records.
- Understand NSG-style default-deny rules and why open SSH is risky.
- Detect and fix insecure storage settings.
- Tell file integrity verification apart from backup restoration.
- Configure threshold-based monitoring and interpret alerts.
- Record risks, controls and evidence in a clear, honest way.

## 4. Technical environment

| Item | Value |
| --- | --- |
| Operating system | Ubuntu 26.04.1 LTS (x86_64) |
| Python | 3.14.4 |
| Virtualisation | Oracle VirtualBox (4 GB RAM, 2 CPUs, 25 GB virtual disk) |
| Simulator | ICDFA offline Azure-style simulator (`azlocal.py`) |
| Simulated subscription | `ICDFA-SIM-001` |
| Working directory | `~/CCSE-102/lab` |
| Local HTTP service | Python HTTP server on `127.0.0.1:8088`, endpoint `/health` |

These are the details of the environment used for the practical exercises, not a live Azure environment. More in [docs/operating-environment.md](docs/operating-environment.md).

## 5. Simulation and scope disclaimer

- All cloud-style operations (VM, NSG, storage, RBAC, policy, backup, monitoring) were **simulated** in `azlocal.py`.
- **No live Azure subscription or tenant was used**, and no real Azure VMs, NSGs, storage accounts, RBAC assignments, Azure Policy resources or Azure Monitor alerts were created.
- The Python HTTP health service was a **real local Linux process** bound to `127.0.0.1:8088`. It was not publicly accessible.
- Simulator output did not come from the Azure Portal.
- My separate PDF assessment report is submitted through the ICDFA workflow and is not part of this repository.

See [docs/simulation-limitations.md](docs/simulation-limitations.md).

## 6. Security architecture and workflow

```mermaid
flowchart TD
    ENV["Ubuntu 26.04.1 LTS in Oracle VirtualBox"] --> SIM["ICDFA offline simulator (azlocal.py)<br/>simulated subscription ICDFA-SIM-001"]
    SIM --> L1["Lab 01<br/>Governance and RBAC"]
    L1 --> L2["Lab 02<br/>Compute and Network Security"]
    L2 --> L3["Lab 03<br/>Storage and Recovery"]
    L3 --> L4["Lab 04<br/>Monitoring and Assurance"]
    L4 --> EV["Evidence collection"]
    EV --> RA["Risk assessment"]
    RA --> JSON["Final JSON assurance report<br/>+ SHA-256 checksum"]

    ENV --> HTTP["Python HTTP health service<br/>127.0.0.1:8088/health<br/>REAL local Ubuntu process, not a simulated Azure resource"]
    HTTP -. "checked with curl and ss in Lab 02" .-> L2

    classDef simulated fill:#e8f1fb,stroke:#3b6ea8,color:#111;
    classDef real fill:#e9f7ec,stroke:#2e7d32,color:#111;
    class SIM,L1,L2,L3,L4 simulated;
    class HTTP real;
```

Blue = simulated. Green = real local Linux process. More in [docs/security-architecture.md](docs/security-architecture.md).

## 7. Laboratory summaries

| Lab | Summary |
| --- | --- |
| [Lab 01: Resource Governance, RBAC and Policy](labs/lab-01-resource-governance-rbac/README.md) | Created `rg-icdfa-lab` with tags, gave `analyst` Reader at group scope, showed that writes are denied, tried a lock and policy check, reviewed the audit log. |
| [Lab 02: Compute, Network Controls and Linux](labs/lab-02-compute-network-linux/README.md) | Simulated `vm-demo` and `nsg-demo`, tested allow/deny decisions, found and removed an open SSH rule, then verified a real local health service with `curl` and `ss`. |
| [Lab 03: Storage Security, Integrity and Recovery](labs/lab-03-storage-integrity-recovery/README.md) | Found and fixed public access and HTTPS settings on `sticdfalab`, verified a blob's SHA-256, tested a backup restore and documented its limits. |
| [Lab 04: Monitoring, Audit and Assurance](labs/lab-04-monitoring-audit-assurance/README.md) | Set a CPU alert rule, reviewed alerts and 24 audit events, ran a final policy check, completed the risk register and generated the final JSON. |

## 8. Key practical findings

- `analyst` with Reader at `group:rg-icdfa-lab` got `permitted=false` for writes, and a VM creation attempt was denied and logged.
- Policy check in Lab 01: `checked=1`, `findings=0`, `simulation=true`.
- SSH from `192.168.56.20` was allowed and from `203.0.113.20` denied.
- A temporary `0.0.0.0/0` SSH rule triggered the `ssh-exposure` finding on `nsg-demo`.
- Storage policy flagged `storage-private` and `storage-https` until I corrected them.
- The 409-byte sample file passed integrity verification (`integrity_ok: true`).
- The backup restore returned `verified: true` but did not revert uploaded blobs.
- CPU samples of 86% and 94% produced two alerts against an 85% threshold.
- Audit review returned 24 events; the final policy check returned `checked=3`, `findings=0`, `simulation=true`.

## 9. Security remediation performed

All of these were deliberate, temporary test configurations in the simulator, so I call them **simulated security findings**, not real incidents.

| Simulated finding | Remediation | Verified by |
| --- | --- | --- |
| SSH allowed from any IPv4 source (`ssh-exposure`) | Removed the priority-200 rule | Policy check with zero findings; restricted priority-100 rule remained |
| Public storage access (`storage-private`) | Disabled public access | Policy check |
| HTTPS not enforced (`storage-https`) | Enabled HTTPS-only | Policy check |

## 10. Risk management

I completed a five-entry risk register (identity and access, network, storage, data transmission, VM operations). Likelihood, impact, scores and residual ratings are **my assessment estimates**, not measured production values.

| ID | Category | Score | Residual |
| --- | --- | --- | --- |
| R-001 | Identity and Access Management | 8 | Low |
| R-002 | Network Security | 15 | Medium |
| R-003 | Cloud Storage | 15 | Low |
| R-004 | Data Transmission | 12 | Low |
| R-005 | Virtual Machine Operations | 9 | Medium |

Full details: [risk_register.md](evidence/risk-register/risk_register.md) and [risk_register.csv](evidence/risk-register/risk_register.csv). Related: [change control](docs/change-control.md) and [post-incident recommendations](docs/post-incident-recommendations.md).

## 11. Evidence and screenshots

Screenshots go in `evidence/images/` (one folder per lab) using the file names listed in the [master evidence index](evidence/evidence-index.md). Each lab also has its own `evidence-index.md` that says what every screenshot proves.

> **Status:** the screenshot slots are currently placeholders. They must be replaced with original screenshots from my own practical work. Image links are not embedded here so GitHub does not show broken images; add them once the files exist (instructions in [evidence/README.md](evidence/README.md)).

## 12. Repository structure

```text
ccse-102-azure-operations-cloud-security/
├── README.md, LICENSE, .gitignore, CONTRIBUTING.md
├── docs/        project overview, methodology, environment, limitations,
│                architecture, change control, post-incident, lessons, integrity
├── labs/        four lab folders (README, commands, findings, evidence index)
├── evidence/    images/, logs/, risk-register/, report JSON, SHA256SUMS.txt
├── samples/     operations_data.txt (placeholder until original is copied)
└── scripts/     generate-checksum.sh, verify-evidence.sh
```

## 13. Reproducibility

The practical can be repeated where the supplied ICDFA simulator is available. The simulator is not included here.

1. Prepare Ubuntu with Python 3 and extract the lab package to `~/CCSE-102/lab`.
2. `cd ~/CCSE-102/lab`.
3. Follow each lab's `commands.md` in order (Lab 01 first, because later labs reuse its resources).
4. Check `python3 azlocal.py --help` where a command is marked `[VERIFY]`.

These commands document my original workflow; I have not re-run them in a new environment for this repository.

## 14. Verifying the JSON evidence and SHA-256

The original generated report is copied into `evidence/` and hashed from the real file:

```bash
mkdir -p evidence
python3 azlocal.py report --output evidence/cloud_operations_report.json
sha256sum evidence/cloud_operations_report.json
```

In this repository, after copying my original JSON:

```bash
cp ~/CCSE-102/lab/evidence/cloud_operations_report.json evidence/
./scripts/generate-checksum.sh
./scripts/verify-evidence.sh
```

`evidence/cloud_operations_report.json` and `evidence/SHA256SUMS.txt` are placeholders until then; the scripts refuse to hash the placeholder. A matching checksum shows the file is unchanged since it was hashed. It does not prove the contents are correct.

## 15. Key skills demonstrated

- Azure-style resource governance, tagging and RBAC concepts
- Least privilege and access testing
- Network access control and SSH exposure analysis
- Storage security hardening
- Integrity verification with SHA-256
- Backup and recovery testing
- Monitoring, alert thresholds and audit review
- Linux administration (`curl`, `ss`, `sha256sum`, local services)
- Risk assessment and technical documentation

## 16. Limitations

- Everything cloud-related was simulated; no real Azure resources were used.
- Identities are fictional and there was no Microsoft Entra ID sign-in.
- Policy results reflect the simulator's checks only.
- Metric samples were simulator-generated.
- The backup restore did not recover uploaded blob files.
- Risk ratings are estimates.

## 17. Lessons learned

Through these exercises, I practised keeping simulated and real work separate, testing a control before trusting it, and fixing then re-checking each weakness. The results helped me understand that integrity checks and backups solve different problems, and that an alert is a prompt to investigate, not proof of an incident. See [docs/lessons-learned.md](docs/lessons-learned.md).

## 18. Academic integrity and AI assistance disclosure

I performed the practical activities myself on my Ubuntu VM with the supplied simulator. AI tools helped with documentation structure, explanations and language. I am responsible for checking all commands, outputs and evidence. Some files are templates until I add my original evidence. This repository supports, but does not replace, my separate PDF assessment report. See [docs/academic-integrity.md](docs/academic-integrity.md).

## 19. Author

- **Name:** [YOUR FULL NAME]
- **GitHub:** [YOUR GITHUB USERNAME]
- **LinkedIn / contact:** [OPTIONAL]
- **Programme:** ICDFA Certified Cloud Security Engineer (CCSE), CCSE-102

## 20. Licence

MIT for the documentation in this repository. The ICDFA simulator and lab package are not included and remain under their owner's terms. See [LICENSE](LICENSE).
