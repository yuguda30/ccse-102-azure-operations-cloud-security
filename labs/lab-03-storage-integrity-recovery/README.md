# Lab 03: Storage Security, Integrity and Recovery

> **Scope:** All storage, policy and backup operations were **simulated**. No real Azure storage account, blob or VM was used. The backup restore did **not** revert uploaded blob files (see limitation below).

## Objective

Practise finding and fixing insecure storage settings, verifying file integrity with SHA-256, and testing a backup restore.

## What I did

| Step | Activity |
| --- | --- |
| 1 | Created simulated storage `sticdfalab` in `rg-icdfa-lab` |
| 2 | Temporarily enabled public access and disabled HTTPS-only (simulated security findings) |
| 3 | Policy reported `storage-private` and `storage-https` |
| 4 | Disabled public access and enabled HTTPS-only; policy showed no remaining findings |
| 5 | Uploaded `samples/operations_data.txt` as `operations-file` (409 bytes) |
| 6 | Verified integrity: `integrity_ok: true` |
| 7 | Created backup `known-good`, stopped `vm-demo`, restored: `verified: true`, VM running again |

SHA-256 of the sample file: `c067bc4c4808c9543f5c295cd5b41364b2705f7e2c6039394230589a1cf934f3`
Backup checksum: `db786045518be82df2edf222ed82ac4c8f105f7593f6ff0390806d0dd0d164c5`

## Recovery limitation

The simulator stated that uploaded blob files were not reverted by this restore. The restore recovered the simulator's inventory state only (for example, the VM state). I do not claim that all storage data was recovered.

## Files in this lab

- [commands.md](commands.md)
- [findings.md](findings.md)
- [evidence-index.md](evidence-index.md): expected screenshots (E03-01 to E03-10)

Related risks: **R-003** and **R-004** in the [risk register](../../evidence/risk-register/risk_register.md).
