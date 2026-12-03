# Lab 03 Evidence Index: Storage Security, Integrity and Recovery

This index lists the screenshots captured during Lab 03. The evidence covers simulated storage configuration and security remediation, blob upload and SHA-256 integrity verification, storage inventory, and backup and recovery testing.

**Evidence folder:** `evidence/images/lab03-storage-integrity-recovery/`

All ten evidence screenshots are referenced below.

## E03-01: Storage creation and temporary insecure settings

- **Activity:** Simulated storage setup
- **Commands shown:**
  ```text
  python3 azlocal.py storage create sticdfalab --group rg-icdfa-lab
  python3 azlocal.py storage set sticdfalab --public-access true --https-only false
  ```
- **Evidence:** Shows that the simulated storage resource `sticdfalab` was created and deliberately configured with public access enabled and HTTPS-only disabled for security testing. This was completed in the ICDFA simulator, not in a live Azure environment.
- **Screenshot:** `E03-01-storage-creation.png`

![E03-01 Storage creation and temporary insecure settings](../../evidence/images/lab03-storage-integrity-recovery/E03-01-storage-creation.PNG)

## E03-02: Storage policy findings before remediation

- **Activity:** Simulated security findings
- **Command shown:**
  ```text
  python3 azlocal.py policy
  ```
- **Evidence:** Shows the policy check identifying two simulated findings: `storage-private` because public access was enabled, and `storage-https` because HTTPS-only enforcement was disabled.
- **Screenshot:** `E03-02-storage-policy-before-remediation.png`

![E03-02 Storage policy findings before remediation](../../evidence/images/lab03-storage-integrity-recovery/E03-02-storage-policy-before-remediation.PNG)

## E03-03: Storage policy result after remediation

- **Activity:** Storage hardening and policy re-check
- **Commands shown:**
  ```text
  python3 azlocal.py storage set sticdfalab --public-access false --https-only true
  python3 azlocal.py policy
  ```
- **Evidence:** Shows that public access was disabled and HTTPS-only enforcement was enabled. The following policy check showed no remaining findings.
- **Screenshot:** `E03-03-storage-policy-after-remediation.png`

![E03-03 Storage policy result after remediation](../../evidence/images/lab03-storage-integrity-recovery/E03-03-storage-policy-after-remediation.PNG)

## E03-04: Blob upload and SHA-256 record

- **Activity:** Simulated blob upload
- **Command shown:**
  ```text
  python3 azlocal.py blob upload sticdfalab operations-file --file samples/operations_data.txt
  ```
- **Evidence:** Shows `samples/operations_data.txt` (409 bytes) being uploaded as blob `operations-file`. The simulator recorded its SHA-256 digest (`c067bc4c...34f3`).
- **Screenshot:** `E03-04-blob-upload.png`

![E03-04 Blob upload and SHA-256 record](../../evidence/images/lab03-storage-integrity-recovery/E03-04-blob-upload.PNG)

## E03-05: Blob integrity verification

- **Activity:** Blob integrity verification
- **Command shown:**
  ```text
  python3 azlocal.py blob verify sticdfalab operations-file
  ```
- **Evidence:** Shows that the actual and expected SHA-256 values matched and the simulator reported `integrity_ok: true`.
- **Screenshot:** `E03-05-blob-integrity-verification.png`

![E03-05 Blob integrity verification](../../evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.PNG)

## E03-06: Storage inventory

- **Activity:** Storage inventory review
- **Command shown:**
  ```text
  python3 azlocal.py blob list sticdfalab
  ```
- **Evidence:** Shows the storage inventory listing `operations-file` with its recorded size and SHA-256 digest.
- **Screenshot:** `E03-06-storage-inventory.png`

![E03-06 Storage inventory](../../evidence/images/lab03-storage-integrity-recovery/E03-06-storage-inventory.PNG)

## E03-07: Backup creation

- **Activity:** Simulated backup creation
- **Command shown:**
  ```text
  python3 azlocal.py backup create known-good
  ```
- **Evidence:** Shows that the backup `known-good` was created and that its checksum (`db786045...64c5`) and backup path were recorded by the simulator.
- **Screenshot:** `E03-07-backup-creation.png`

![E03-07 Backup creation](../../evidence/images/lab03-storage-integrity-recovery/E03-07-backup-creation.PNG)

## E03-08: VM state before restore

- **Activity:** Recovery test before restoration
- **Commands shown:**
  ```text
  python3 azlocal.py vm stop vm-demo
  python3 azlocal.py vm list
  ```
- **Evidence:** Shows the simulated VM `vm-demo` in the stopped state, establishing the before-state for the restore test.
- **Screenshot:** `E03-08-vm-state-before-restore.png`

![E03-08 VM state before restore](../../evidence/images/lab03-storage-integrity-recovery/E03-08-vm-state-before-restore.PNG)

## E03-09: Backup restoration

- **Activity:** Simulated backup restoration
- **Command shown:**
  ```text
  python3 azlocal.py backup restore known-good --confirm
  ```
- **Evidence:** Shows that the restore operation returned `verified: true`. The simulator also stated that uploaded blob files were **not** reverted, so this operation restored the inventory only; it did not restore uploaded blob contents.
- **Screenshot:** `E03-09-backup-restoration.png`

![E03-09 Backup restoration](../../evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.PNG)

## E03-10: VM state after restore

- **Activity:** Recovery test after restoration
- **Command shown:**
  ```text
  python3 azlocal.py vm list
  ```
- **Evidence:** Shows the simulated VM `vm-demo` back in the running state after the restore operation.
- **Screenshot:** `E03-10-vm-state-after-restore.png`

![E03-10 VM state after restore](../../evidence/images/lab03-storage-integrity-recovery/E03-10-vm-state-after-restore.PNG)

## Evidence notes

The storage configuration, policy, blob, integrity and backup screenshots document the Azure-style storage exercises completed in the ICDFA offline simulator. They should not be presented as live Azure storage deployment evidence.

The recovery test demonstrates a verified inventory restore. The simulator explicitly indicates that uploaded blob files are not reverted by this restore operation, so the evidence should not be described as a complete restoration of blob contents.
