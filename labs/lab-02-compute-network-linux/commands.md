# Lab 02 Commands

Run from `~/CCSE-102/lab`. These document the original workflow; I have not re-run them for this repository.

> **Verification flags:** Commands marked `[VERIFY]` are ones I did not record exactly, so the syntax below is not confirmed. Check each against `python3 azlocal.py --help` and `python3 azlocal.py nsg --help` and correct it from my original terminal history before publishing.

## A. Simulated VM lifecycle

```bash
python3 azlocal.py vm create vm-demo --group rg-icdfa-lab --size B1s
python3 azlocal.py vm start vm-demo
python3 azlocal.py vm list
```
Creates the simulated VM, starts it, and lists inventory (final state: running).

## B. Simulated NSG

```bash
# [VERIFY] NSG creation: exact syntax not recorded. Default network access was set to deny.
# python3 azlocal.py nsg create nsg-demo --group rg-icdfa-lab    <-- placeholder, confirm with --help

# [VERIFY] Restricted SSH rule (TCP 22, source 192.168.56.0/24, priority 100).
# The syntax below follows the pattern of the confirmed priority-200 command and is NOT confirmed:
# python3 azlocal.py nsg rule nsg-demo --source 192.168.56.0/24 --port 22 --decision allow --priority 100
```

## C. Allow and deny decision tests

```bash
python3 azlocal.py nsg test nsg-demo --source 192.168.56.20 --port 22
python3 azlocal.py nsg test nsg-demo --source 203.0.113.20 --port 22
```
First is allowed (approved network), second is denied. These are simulator decisions, not real packets.

## D. Risky rule, policy finding and remediation

```bash
python3 azlocal.py nsg rule nsg-demo --source 0.0.0.0/0 --port 22 --decision allow --priority 200
python3 azlocal.py policy
```
Temporarily allows SSH from any IPv4 source. Policy reports `ssh-exposure` on `nsg-demo`.

```bash
python3 azlocal.py nsg remove nsg-demo --priority 200
python3 azlocal.py policy
```
Removes the risky rule by priority. Policy then returns zero findings; the priority-100 rule stays.

## E. Real local Linux service (not simulated)

```bash
python3 scripts/health_service.py --port 8088
```
Starts the health-check service from the ICDFA lab package (`scripts/health_service.py` inside `~/CCSE-102/lab`, **not** this repository's `scripts/` folder). It listens on `127.0.0.1:8088`. Run it in one terminal and use another terminal for the checks below.

```bash
curl http://127.0.0.1:8088/health
```
Requests the health endpoint. It returned a healthy status with system identification and a timestamp.

```bash
ss -ltn | grep 8088
```
Shows TCP listeners matching port 8088. The address shown was `127.0.0.1`, meaning loopback only.

## Notes

- Stop the health service with `Ctrl+C` when finished.
- `nsg list` (used again in Lab 04) shows the NSG state, including default deny and the remaining rule.
