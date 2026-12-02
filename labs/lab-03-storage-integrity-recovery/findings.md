# Lab 03 Findings

## Simulated security findings and remediation

| Control | Finding | Setting I introduced for testing | Remediation | Result |
| --- | --- | --- | --- | --- |
| `storage-private` | Public access enabled | `--public-access true` | `--public-access false` | No remaining finding |
| `storage-https` | HTTPS not enforced | `--https-only false` | `--https-only true` | No remaining finding |

These were deliberate test configurations in the simulator. They are **simulated security findings**, not real incidents.

## Integrity and recovery observations

| Observation | Value | Evidence |
| --- | --- | --- |
| Sample file size | 409 bytes | E03-04 |
| SHA-256 of `operations_data.txt` | `c067bc4c4808c9543f5c295cd5b41364b2705f7e2c6039394230589a1cf934f3` | E03-04 |
| Blob integrity result | `integrity_ok: true` | E03-05 |
| Backup name | `known-good` | E03-07 |
| Backup checksum | `db786045518be82df2edf222ed82ac4c8f105f7593f6ff0390806d0dd0d164c5` | E03-07 |
| VM state before restore | stopped | E03-08 |
| Restore output | `verified: true` | E03-09 |
| VM state after restore | running | E03-10 |

## Integrity verification versus backup restoration

- **Integrity verification** answers: "Is this data still exactly what was recorded?" A SHA-256 match shows the content has not changed since the digest was recorded. It does not prove the file was authentic in the first place, and it cannot bring back anything lost.
- **Backup restoration** answers: "Can I get back to a known state?" It is only useful if the backup contains what I need and the restore has been tested.

They protect against different problems, so they work best together.

## Recovery limitation

The restore returned `verified: true` and the VM returned to running, but the simulator said that uploaded blob files were **not** reverted. So this test proved recovery of the simulator's inventory state only. It did **not** prove recovery of blob data or real VM disks, and I do not claim it did.

## What I would add in a real environment

Encryption, access monitoring, versioning, immutable backups, and recovery exercises that measure Recovery Time Objective (RTO, acceptable time to restore) and Recovery Point Objective (RPO, acceptable data loss). I did not test any of these in this lab.
