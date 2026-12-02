# Operating Environment

These are the details of the environment used for the practical exercises. **It is not a live Azure environment.**

| Item | Value |
| --- | --- |
| Operating system | Ubuntu 26.04.1 LTS |
| Architecture | x86_64 |
| Python version | 3.14.4 |
| Virtualisation | Oracle VirtualBox |
| VM allocation | 4 GB RAM, 2 CPUs, 25 GB virtual disk |
| Simulator | ICDFA offline Azure-style simulator (`azlocal.py`) |
| Simulated subscription | `ICDFA-SIM-001` |
| Working directory | `~/CCSE-102/lab` |
| Local HTTP service | Python HTTP server (`scripts/health_service.py` from the lab package) |
| Local service address | `127.0.0.1:8088` |
| Health endpoint | `/health` |

## Simulated principals and resources

| Name | Type | Notes |
| --- | --- | --- |
| `student-admin` | Simulated principal | Broad rights at subscription scope in the simulator |
| `analyst` | Simulated principal | Reader at `group:rg-icdfa-lab` |
| `rg-icdfa-lab` | Simulated resource group | Tags `owner=Student`, `environment=training` |
| `vm-demo` | Simulated VM | Size `B1s` |
| `nsg-demo` | Simulated NSG | Default deny |
| `sticdfalab` | Simulated storage | Blob `operations-file` |
| `known-good` | Simulated backup | Inventory restore |
| `high-cpu` | Simulated monitoring rule | Threshold 85% |

## Real local Linux components

The Python health service, `curl`, `ss` and `sha256sum` ran on the Ubuntu VM. The health service was bound only to `127.0.0.1`, so it was not publicly accessible.

## Dependencies

No extra software was needed beyond what the supplied lab requires (Python 3 and standard Linux tools). The simulator itself is part of the ICDFA lab package and is not included in this repository.
