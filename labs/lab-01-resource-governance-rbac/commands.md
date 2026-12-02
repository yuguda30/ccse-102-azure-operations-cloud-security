# Lab 01 Commands

Run from the lab working directory (`~/CCSE-102/lab`) where `azlocal.py` is available. These commands document the original practical workflow. I have not re-run them for this repository.

```bash
python3 azlocal.py init
```
Initialises the simulator's local state for the simulated subscription `ICDFA-SIM-001`.

```bash
python3 azlocal.py group create rg-icdfa-lab --owner Student --environment training
```
Creates the simulated resource group with the two tags.

```bash
python3 azlocal.py group list
```
Lists resource groups so I could confirm the group and its tags.

```bash
python3 azlocal.py access assign analyst Reader group:rg-icdfa-lab
```
Assigns the Reader role to the simulated principal `analyst` at resource-group scope.

```bash
python3 azlocal.py access check analyst write group:rg-icdfa-lab
```
Asks the simulator whether `analyst` may write at that scope. Result: `permitted=false`.

```bash
python3 azlocal.py --actor analyst vm create denied-demo --group rg-icdfa-lab
```
Attempts a VM creation as `analyst`. The simulator denied it and recorded the denial in the audit log.

```bash
python3 azlocal.py group lock rg-icdfa-lab
```
Applies a resource lock to the group.

```bash
python3 azlocal.py policy
```
Runs the simulator's policy check. Result: `checked=1`, `findings=0`, `simulation=true`.

```bash
python3 azlocal.py group unlock rg-icdfa-lab
```
Removes the lock after the governance test.

```bash
python3 azlocal.py monitor logs --limit 12
```
Shows the most recent audit records (actor, action, scope, outcome).

## Notes

- The simulator uses fictional identities (`student-admin`, `analyst`) and a local inventory, so there is no Entra ID sign-in.
- Command syntax above comes from my practical. If your copy of `azlocal.py` differs, check `python3 azlocal.py --help`.
