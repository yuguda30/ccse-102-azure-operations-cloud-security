# CCSE-102: Azure Operations & Cloud Security Lab

![Environment](https://img.shields.io/badge/environment-offline%20simulator-blue)
![OS](https://img.shields.io/badge/OS-Ubuntu%2026.04.1%20LTS-orange)
![Python](https://img.shields.io/badge/Python-3.14.4-green)
![Cloud](https://img.shields.io/badge/live%20Azure-not%20used-lightgrey)
![License](https://img.shields.io/badge/license-MIT-yellow)

This repository documents one of my hands-on cloud security projects, completed as part of my studies in the International Cybersecurity and Digital Forensics Academy (ICDFA) Certified Cloud Security Engineer (CCSE) programme. It covers the CCSE-102 module on Azure operations and administration. Across four practical labs, I worked through resource governance, role-based access control (RBAC), network security, storage hardening, data integrity, backup and recovery, monitoring, auditing and risk assessment using the ICDFA offline Azure-style simulator on Ubuntu.

My learning journey includes the 3MTT Cloud Computing programme and Microsoft Azure Fundamentals (AZ-900). This project gave me an opportunity to put cloud administration and security concepts into practice by running commands, testing security weaknesses in a controlled environment, applying remediation and reviewing the resulting evidence.

**Topics:** Cloud Security · Azure Administration · Linux · IAM · Network Security · Storage Security · Monitoring · Risk Management

## Read this first: what is real and what is simulated

I want to be clear about the environment used in this project. I did not deploy or manage resources in a live Azure environment.

- Every cloud-style resource (VM, NSG, storage, RBAC assignment, policy check, backup, monitoring rule) was **simulated** by the ICDFA simulator, `azlocal.py`, under a local subscription called `ICDFA-SIM-001`.
- **No live Azure subscription or tenant was used.** Nothing here came from the Azure Portal.
- The one real thing was a small Python health-check service running on my Ubuntu VM at `127.0.0.1:8088`. It only listened on loopback, so it was never reachable from outside the machine.
- The risky settings I mention (open SSH, public storage, HTTPS off) were deliberate test settings in the simulator. They were never real incidents.

My formal write-up is a separate PDF submitted through ICDFA, so it isn't in this repo. This repository holds the supporting evidence, commands, notes and risk register.

## My setup

| | |
| --- | --- |
| OS | Ubuntu 26.04.1 LTS, x86_64 |
| Python | 3.14.4 |
| Virtualisation | Oracle VirtualBox, 4 GB RAM, 2 CPUs, 25 GB disk |
| Simulator | ICDFA offline simulator (`azlocal.py`), subscription `ICDFA-SIM-001` |
| Working directory | `~/CCSE-102/lab` |
| Local service | Python HTTP server on `127.0.0.1:8088`, endpoint `/health` |

## How the pieces fit together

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

Blue is simulated, green is a real Linux process.

## The four labs

**[Lab 01: Governance, RBAC and policy](labs/lab-01-resource-governance-rbac/README.md)**
I created the resource group `rg-icdfa-lab` with `owner` and `environment` tags, then gave a fictional user, `analyst`, the Reader role at group scope. A write check came back `permitted=false`, and when `analyst` tried to create a VM it was denied and logged. I also locked and unlocked the group, ran the policy check and read the audit log.

**[Lab 02: Compute, network and Linux](labs/lab-02-compute-network-linux/README.md)**
I created a simulated VM (`vm-demo`, B1s) and an NSG (`nsg-demo`) with default deny and SSH allowed only from `192.168.56.0/24`. The approved address (`192.168.56.20`) was allowed and `203.0.113.20` was denied. I then added an SSH rule open to `0.0.0.0/0`, saw the policy flag `ssh-exposure`, removed the rule and checked again. Separately, on the real Ubuntu side, I started the health service and confirmed with `curl` and `ss` that it was listening only on `127.0.0.1:8088`.

**[Lab 03: Storage, integrity and recovery](labs/lab-03-storage-integrity-recovery/README.md)**
On the simulated storage resource `sticdfalab`, I switched public access on and HTTPS-only off, let the policy catch both (`storage-private`, `storage-https`), then fixed them. I uploaded a 409-byte file and verified it with SHA-256 (`integrity_ok: true`). I also made a backup called `known-good`, stopped the VM and restored. The restore returned `verified: true`, but the simulator was clear that uploaded blob files were **not** reverted. So I only proved recovery of the simulator's inventory, not of the data.

**[Lab 04: Monitoring, audit and assurance](labs/lab-04-monitoring-audit-assurance/README.md)**
I set a `high-cpu` rule at 85%. The simulator's samples (32%, 86% and 94% on `vm-demo`, 8% on `storage-demo`) raised two alerts, at 86% and 94%. I reviewed 24 audit events, ran a final policy check (`checked=3`, `findings=0`, `simulation=true`), confirmed the NSG still had default deny with SSH limited to the trusted range, finished the risk register and generated the final JSON report.

## What I took away from it

- A Reader at group scope really can't write, and the denied attempt is useful evidence in the audit log.
- "Zero findings" only means the simulator's checks found nothing. It isn't proof that everything is secure.
- Open SSH is easy to introduce and just as easy to miss, so every network change should be reviewed and followed by a check.
- A matching SHA-256 tells you a file hasn't changed. A backup is what you use to get something back. They solve different problems, and my restore test showed that a "verified" restore can still leave gaps.
- An alert is a reason to investigate, not an answer. For the 86% and 94% CPU samples I listed possible causes in the Lab 04 notes, but they are hypotheses, because the data was simulated.

More in [docs/lessons-learned.md](docs/lessons-learned.md).

## Risk register

I rated five risks. The likelihood, impact, scores and residual ratings are my own estimates for a training exercise, not measured values from a real environment.

| ID | Area | Score | Residual |
| --- | --- | --- | --- |
| R-001 | Identity and access | 8 | Low |
| R-002 | Network security (open SSH) | 15 | Medium |
| R-003 | Cloud storage (public access) | 15 | Low |
| R-004 | Data transmission (HTTPS off) | 12 | Low |
| R-005 | VM operations (high CPU) | 9 | Medium |

Full register: [Markdown](evidence/risk-register/risk_register.md) · [CSV](evidence/risk-register/risk_register.csv). I also wrote up a simple [change-control process](docs/change-control.md) and [post-incident recommendations](docs/post-incident-recommendations.md).

## Evidence

Each screenshot is from my own terminal or browser. Every one has an entry saying what it proves in the lab's `evidence-index.md`, and the full list is in the [master evidence index](evidence/evidence-index.md). A few key ones:

| Lab 01: write denied | Lab 02: SSH finding |
| --- | --- |
| ![E01-03 write denial](evidence/images/lab01-resource-governance/E01-03-write-denial.png) | ![E02-03 ssh exposure](evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png) |

| Lab 02: port 8088 on localhost | Lab 03: integrity check |
| --- | --- |
| ![E02-06 port check](evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png) | ![E03-05 integrity](evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.png) |

| Lab 03: backup restore | Lab 04: CPU alerts |
| --- | --- |
| ![E03-09 restore](evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.png) | ![E04-03 alerts](evidence/images/lab04-monitoring-audit-assurance/E04-03-cpu-alerts.png) |

## Checking the final JSON

The last step of Lab 04 generates `evidence/cloud_operations_report.json`, and I hashed that file so any later change would show up:

```bash
mkdir -p evidence
python3 azlocal.py report --output evidence/cloud_operations_report.json
sha256sum evidence/cloud_operations_report.json
```

The checksum is saved in `evidence/SHA256SUMS.txt`. To check it yourself from the repo root:

```bash
./scripts/verify-evidence.sh
```

The hash I recorded for the report is:

```text
3058292a6ac78a8c16d21a6d854cf1a0bcfcc590f2e4c0671c1da52abc7a4408
```

A match means the file hasn't changed since I hashed it. It doesn't mean the contents are correct.

## Repeating the labs

You need the ICDFA lab package, which isn't included here. Extract it, then work through each lab's `commands.md` in order.

## Assessment Report

The complete CCSE-102 practical assessment report is available in the
[`report/`](report/) directory.

It provides the formal written explanation of the four practical
laboratories, including methodology, technical activities, findings,
security observations and recommendations.

The GitHub repository complements the report by providing supporting
documentation, laboratory evidence, scripts and the final JSON record.

## Repository layout

```text
├── docs/       overview, methodology, environment, limitations, architecture,
│               change control, post-incident notes, lessons, academic integrity
├── labs/       one folder per lab: README, commands, findings, evidence index
├── evidence/   screenshots, logs, risk register, final JSON and checksum
├── samples/    the sample file used in Lab 03
├── report/     Assessment-Report
└── scripts/    checksum generate and verify helpers
```

## Limitations

- Everything cloud-related was simulated. I haven't done any of this in real Azure.
- Identities were fictional, with no Microsoft Entra ID sign-in.
- Policy results reflect the simulator's own checks.
- The CPU samples were generated by the simulator.
- The backup restore did not bring back uploaded blob files.
- The risk scores are estimates.

Doing the same ideas in a real Azure trial, with Entra ID, Azure RBAC, Azure Policy and Azure Monitor, is where I'd like to go next.

## Academic integrity

I ran the practical work myself on my own Ubuntu VM with the supplied simulator. I used AI tools to help structure the documentation, explain concepts and tidy the wording, and I checked the commands, outputs and evidence against my own results. Details are in [docs/academic-integrity.md](docs/academic-integrity.md).

## Author

**Muhammad Yuguda**
Cybersecurity graduate · ICDFA CCSE student
GitHub: [@yuguda30](https://github.com/yuguda30)

## Licence

MIT for the documentation in this repository. The ICDFA simulator and lab package aren't included and stay under their owner's terms. See [LICENSE](LICENSE).
