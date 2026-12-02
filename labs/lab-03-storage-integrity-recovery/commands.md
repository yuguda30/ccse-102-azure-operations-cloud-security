# Lab 03 Commands

Run from `~/CCSE-102/lab`. These document the original workflow; I have not re-run them for this repository. Syntax is taken from my practical; confirm against `python3 azlocal.py --help` if your simulator version differs.

## Storage creation and temporary insecure settings

```bash
python3 azlocal.py storage create sticdfalab --group rg-icdfa-lab
python3 azlocal.py storage set sticdfalab --public-access true --https-only false
```
Creates the simulated storage resource, then deliberately sets two insecure options for testing.

## Policy evaluation (before)

```bash
python3 azlocal.py policy
```
Reports two simulated findings: `storage-private` (public access enabled) and `storage-https` (HTTPS not enforced).

## Hardening and re-check

```bash
python3 azlocal.py storage set sticdfalab --public-access false --https-only true
python3 azlocal.py policy
```
Disables public access, enforces HTTPS, and re-checks. No findings remained for these controls.

## Blob upload, integrity and inventory

```bash
python3 azlocal.py blob upload sticdfalab operations-file --file samples/operations_data.txt
python3 azlocal.py blob verify sticdfalab operations-file
python3 azlocal.py blob list sticdfalab
```
Uploads the 409-byte sample as blob `operations-file` (simulator records the SHA-256), compares actual and expected digests (`integrity_ok: true`), and lists the blob with its size and digest.

Optional cross-check with a real Linux tool on the sample file:

```bash
sha256sum samples/operations_data.txt
```

## Backup and restore

```bash
python3 azlocal.py backup create known-good
python3 azlocal.py vm stop vm-demo
python3 azlocal.py vm list
python3 azlocal.py backup restore known-good --confirm
python3 azlocal.py vm list
```
Creates the backup (checksum and path recorded), stops the simulated VM, confirms it is stopped, restores the backup (`verified: true`), and confirms the VM is running again.

## Notes

- `--confirm` is required by the simulator before a restore runs.
- The restore output explicitly says uploaded blob files are not reverted.
