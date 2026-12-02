# Samples

`operations_data.txt` is the sample file used in Lab 03 for the simulated blob upload and SHA-256 integrity check.

## The file in this folder is a placeholder

The original file comes from the ICDFA lab package. I did not recreate it here, because a recreated file would not have the same checksum. Replace the placeholder with the original file:

```bash
cp ~/CCSE-102/lab/samples/operations_data.txt samples/operations_data.txt
```

## Values recorded in my Lab 03 practical

| Property | Recorded value |
| --- | --- |
| Size | 409 bytes |
| SHA-256 | `c067bc4c4808c9543f5c295cd5b41364b2705f7e2c6039394230589a1cf934f3` |

After copying, check the file against those recorded values:

```bash
wc -c samples/operations_data.txt
sha256sum samples/operations_data.txt
```

If either value differs, the file is not the one used in the practical, so do not publish it as the original.

Note that the simulator handled this file in its own simulated blob store. Nothing was uploaded to a real cloud service.
