# Sample Operations Data

This folder contains `operations_data.txt`, a short case file used in the ICDFA practical exercises. It identifies the scenario as **ICDFA-OPS-004** and lists the operating requirements for the fictional application in the local Linux sandbox.

## What the file is about

The case sets out six requirements for the exercise:

1. A reader must not be able to change resource group settings.
2. The lab storage account must not allow anonymous public access to data.
3. Simulated network policy must block SSH access from the public internet.
4. Administrative changes must be recorded so they can be audited.
5. The resource inventory must be recoverable from a known-good backup.
6. The backup must pass an integrity check before it is used.

These points provide the context for the practical work. They describe the controls the exercise is designed to test; they do not, by themselves, prove that a live cloud environment was configured.

## File integrity

The following details were calculated from the `operations_data.txt` file supplied with this README.

| Property | Current value |
| --- | --- |
| File name | `operations_data.txt` |
| File size | 408 bytes |
| SHA-256 | `93481caecf0544ef3f7db4b12a123b2b7244ab48cb0ecd0c440e784b560f5da6` |

You can verify the file from the folder containing it by running:

```bash
wc -c operations_data.txt
sha256sum operations_data.txt
```

The output should match the size and SHA-256 value above. If either value differs, check that you are using the same copy of the file before treating it as the practical's original source data.

## Note about the earlier Lab 03 record

The file currently supplied here is **408 bytes** and has the SHA-256 value shown above. It does not match the earlier Lab 03 record of 409 bytes and SHA-256 `c067bc4c4808c9543f5c295cd5b41364b2705f7e2c6039394230589a1cf934f3`. That earlier record therefore refers to a different file version. Do not use that checksum to verify the file in this folder.

The practical uses a local simulator. Storage, network, audit, and recovery actions carried out within the exercise should be described as simulated unless separate evidence confirms that a real cloud service was involved.
