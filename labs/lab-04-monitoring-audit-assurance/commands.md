# Lab 04 Commands

Run from `~/CCSE-102/lab`. These document the original workflow; I have not re-run them in a new environment. Reproducing them requires the supplied simulator.

## Monitoring, samples and alerts

```bash
python3 azlocal.py monitor rule high-cpu --threshold 85
```
Enables the `high-cpu` rule for the `cpu_percent` metric with an 85% threshold.

```bash
python3 azlocal.py monitor sample
```
Generates four synthetic metric samples (`vm-demo` 32%, 86%, 94%; `storage-demo` 8%).

```bash
python3 azlocal.py monitor alerts
```
Evaluates samples against the rule. Two alerts for `vm-demo` (86%, 94%).

## Audit and assurance

```bash
python3 azlocal.py monitor logs --limit 25
```
Shows audit records. The review returned 24 events.

```bash
python3 azlocal.py policy
```
Final policy check: `checked=3`, `findings=0`, `simulation=true`.

```bash
python3 azlocal.py group list
python3 azlocal.py nsg list
```
Reviews the resource group (present, tagged, unlocked) and the NSG (default deny, SSH only from `192.168.56.0/24`).

## Risk register

```bash
cat templates/risk_register.csv
```
In the practical I completed the risk register template from the lab package and displayed it with `cat`. The published copy is in [`evidence/risk-register/`](../../evidence/risk-register/risk_register.md).

## Final report and checksum (confirmed final assurance commands)

```bash
mkdir -p evidence
python3 azlocal.py report --output evidence/cloud_operations_report.json
sha256sum evidence/cloud_operations_report.json
```
Creates the final assurance JSON and calculates its SHA-256. In the practical the checksum matched the value returned by the report-generation command.

## Verifying in this repository

After copying your original JSON into `evidence/`:

```bash
./scripts/generate-checksum.sh
./scripts/verify-evidence.sh
```

See [evidence/README.md](../../evidence/README.md) for the cross-check value from my assessment report.
