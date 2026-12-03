# Sample Operations Data

This folder contains `operations_data.txt`, a short case file used in the ICDFA CCSE-102 practical exercises. The file is identified as **ICDFA-OPS-004** and describes the security and operational requirements for a fictional application running in the local Linux sandbox.

## Purpose of the file

The case file provides the scenario for the practical exercises. It outlines six requirements that guide the work:

1. **Resource group access:** A reader should not be able to change resource group settings.
2. **Storage security:** The lab storage account should not allow anonymous public access to data.
3. **Network security:** Inbound SSH access from the entire internet must be rejected by the simulated network policy.
4. **Audit records:** Administrative changes must be recorded so they can be reviewed.
5. **Backup and recovery:** A known-good resource inventory must be recoverable from a backup.
6. **Backup integrity:** The backup must pass an integrity check before it is used.

These requirements were used as the basis for the governance, network security, storage, audit and recovery activities in the practical.

## File integrity

The `operations_data.txt` file was used as sample input during the storage and integrity exercises in Lab 03.

You can check the file size and calculate its SHA-256 checksum by opening a terminal in this folder and running:

```bash
wc -c operations_data.txt
sha256sum operations_data.txt
```

These commands report the size and checksum of the exact file being checked. The values should be recorded from the actual copy used in the practical rather than assumed from another version.

Small differences in file formatting, such as line endings or a trailing newline, can affect both the file size and its SHA-256 checksum, even when the visible text appears the same.

## How it relates to the practical

The requirements in this case file were used to guide the activities across the labs:

- Resource access and permissions were examined in Lab 01.
- Network access rules and SSH restrictions were tested in Lab 02.
- Storage security, file integrity, backup and recovery were covered in Lab 03.
- Monitoring, audit records and final compliance checks were reviewed in Lab 04.

The file provides the scenario and expected requirements. The actual results are documented separately in the lab findings, evidence screenshots and final practical report.

## Practical environment

The Azure-style resource, network, storage, policy and recovery exercises were carried out using the ICDFA offline simulator. They should therefore be described as simulated activities, not as operations performed on a live Azure environment.

Linux commands and the local health-check service were run separately on the Ubuntu system. These local activities should be distinguished from the simulator exercises when describing the work.
