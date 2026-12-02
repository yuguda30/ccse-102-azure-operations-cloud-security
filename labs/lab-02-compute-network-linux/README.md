# Lab 02: Compute, Network Controls and Linux Operations

> **Scope:** The VM and NSG work was **simulated** in the ICDFA offline simulator. The Python HTTP health service was a **real local process on Ubuntu**, bound to `127.0.0.1:8088`. It was never publicly accessible. No real Azure VM or NSG was created.

## Objective

Practise simulated VM lifecycle management, NSG-style access control, spotting risky SSH exposure, remediating it, and verifying a real local Linux service.

## What I did

| Step | Activity | Type |
| --- | --- | --- |
| 1 | Created VM `vm-demo` (size `B1s`) in `rg-icdfa-lab`, started it, listed inventory | Simulated |
| 2 | Created NSG `nsg-demo` with default deny and an SSH allow rule (TCP 22, source `192.168.56.0/24`, priority 100) | Simulated |
| 3 | Tested `192.168.56.20` (allowed) and `203.0.113.20` (denied) | Simulated |
| 4 | Temporarily added SSH from `0.0.0.0/0` (priority 200) | Simulated |
| 5 | Policy flagged `ssh-exposure` on `nsg-demo` | Simulated |
| 6 | Removed the risky rule; policy returned zero findings | Simulated |
| 7 | Started the Python health service on `127.0.0.1:8088` | **Real local Linux** |
| 8 | Checked `/health` with `curl` and confirmed the listener with `ss` | **Real local Linux** |

## Files in this lab

- [commands.md](commands.md)
- [findings.md](findings.md)
- [evidence-index.md](evidence-index.md): expected screenshots (E02-01 to E02-07)

Related risk: **R-002** in the [risk register](../../evidence/risk-register/risk_register.md).
