# Lab 03 Evidence Index: Storage Security, Integrity and Recovery

> **Screenshots must be your own.** Every entry below is a placeholder until you add an original screenshot from your own practical work. Do not use stock images, edited images or screenshots from anyone else. Do not copy or fabricate terminal output.
> Entries are shown in code formatting on purpose so that GitHub does not display broken images before the files exist.

Image folder: `evidence/images/lab03-storage-integrity-recovery/`

Status values: `[PLACEHOLDER]` = screenshot not inserted yet. Change to `[INSERTED]` after you add the real file.

## E03-01: Storage creation and temporary insecure settings

- **Lab / activity:** Lab 03, Simulated storage setup
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-01-storage-creation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py storage create sticdfalab --group rg-icdfa-lab
  python3 azlocal.py storage set sticdfalab --public-access true --https-only false
  ```

- **What it proves:** The simulated storage resource `sticdfalab` was created and then deliberately configured with public access enabled and HTTPS-only disabled for testing.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-01-storage-creation.png]`
- **Embed once inserted:** `![E03-01 Storage creation and temporary insecure settings](../../evidence/images/lab03-storage-integrity-recovery/E03-01-storage-creation.png)`

## E03-02: Storage policy findings before remediation

- **Lab / activity:** Lab 03, Simulated security findings
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-02-storage-policy-before-remediation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py policy
  ```

- **What it proves:** The policy check identified two simulated findings: `storage-private` (public access enabled) and `storage-https` (HTTPS not enforced).
- **Status:** `[PLACEHOLDER: insert original screenshot E03-02-storage-policy-before-remediation.png]`
- **Embed once inserted:** `![E03-02 Storage policy findings before remediation](../../evidence/images/lab03-storage-integrity-recovery/E03-02-storage-policy-before-remediation.png)`

## E03-03: Storage policy result after remediation

- **Lab / activity:** Lab 03, Storage hardening
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-03-storage-policy-after-remediation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py storage set sticdfalab --public-access false --https-only true
  python3 azlocal.py policy
  ```

- **What it proves:** Public access was disabled, HTTPS-only enforcement was enabled, and the following policy check showed no remaining findings.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-03-storage-policy-after-remediation.png]`
- **Embed once inserted:** `![E03-03 Storage policy result after remediation](../../evidence/images/lab03-storage-integrity-recovery/E03-03-storage-policy-after-remediation.png)`

## E03-04: Blob upload and SHA-256 record

- **Lab / activity:** Lab 03, Blob upload
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-04-blob-upload.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py blob upload sticdfalab operations-file --file samples/operations_data.txt
  ```

- **What it proves:** `samples/operations_data.txt` (409 bytes) was uploaded as blob `operations-file` and the simulator recorded its SHA-256 digest (`c067bc4c...34f3`).
- **Status:** `[PLACEHOLDER: insert original screenshot E03-04-blob-upload.png]`
- **Embed once inserted:** `![E03-04 Blob upload and SHA-256 record](../../evidence/images/lab03-storage-integrity-recovery/E03-04-blob-upload.png)`

## E03-05: Blob integrity verification

- **Lab / activity:** Lab 03, Integrity verification
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py blob verify sticdfalab operations-file
  ```

- **What it proves:** The actual and expected SHA-256 values matched and the simulator reported `integrity_ok: true`.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-05-blob-integrity-verification.png]`
- **Embed once inserted:** `![E03-05 Blob integrity verification](../../evidence/images/lab03-storage-integrity-recovery/E03-05-blob-integrity-verification.png)`

## E03-06: Storage inventory

- **Lab / activity:** Lab 03, Inventory review
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-06-storage-inventory.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py blob list sticdfalab
  ```

- **What it proves:** The inventory lists `operations-file` with its recorded size and SHA-256 digest.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-06-storage-inventory.png]`
- **Embed once inserted:** `![E03-06 Storage inventory](../../evidence/images/lab03-storage-integrity-recovery/E03-06-storage-inventory.png)`

## E03-07: Backup creation

- **Lab / activity:** Lab 03, Backup
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-07-backup-creation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py backup create known-good
  ```

- **What it proves:** The backup `known-good` was created and its checksum (`db786045...64c5`) and backup path were recorded by the simulator.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-07-backup-creation.png]`
- **Embed once inserted:** `![E03-07 Backup creation](../../evidence/images/lab03-storage-integrity-recovery/E03-07-backup-creation.png)`

## E03-08: VM state before restore

- **Lab / activity:** Lab 03, Recovery test (before)
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-08-vm-state-before-restore.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py vm stop vm-demo
  python3 azlocal.py vm list
  ```

- **What it proves:** The simulated VM `vm-demo` was stopped, giving a clear before-state for the restore test.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-08-vm-state-before-restore.png]`
- **Embed once inserted:** `![E03-08 VM state before restore](../../evidence/images/lab03-storage-integrity-recovery/E03-08-vm-state-before-restore.png)`

## E03-09: Backup restoration

- **Lab / activity:** Lab 03, Recovery test (restore)
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py backup restore known-good --confirm
  ```

- **What it proves:** The restore returned `verified: true`. The simulator also stated that uploaded blob files were **not** reverted, so this is an inventory restore only (see the recovery limitation).
- **Status:** `[PLACEHOLDER: insert original screenshot E03-09-backup-restoration.png]`
- **Embed once inserted:** `![E03-09 Backup restoration](../../evidence/images/lab03-storage-integrity-recovery/E03-09-backup-restoration.png)`

## E03-10: VM state after restore

- **Lab / activity:** Lab 03, Recovery test (after)
- **Expected file:** `evidence/images/lab03-storage-integrity-recovery/E03-10-vm-state-after-restore.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py vm list
  ```

- **What it proves:** The simulated VM `vm-demo` was back in the running state after the restore.
- **Status:** `[PLACEHOLDER: insert original screenshot E03-10-vm-state-after-restore.png]`
- **Embed once inserted:** `![E03-10 VM state after restore](../../evidence/images/lab03-storage-integrity-recovery/E03-10-vm-state-after-restore.png)`

