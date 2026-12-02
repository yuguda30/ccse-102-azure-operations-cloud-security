# Lab 02 Findings

## Observations

| # | Observation | Type | Evidence |
| --- | --- | --- | --- |
| 1 | `vm-demo` (B1s) created, started and listed as running | Simulated | E02-01 |
| 2 | `192.168.56.20` allowed, `203.0.113.20` denied on SSH | Simulated | E02-02 |
| 3 | Risky `0.0.0.0/0` rule triggered `ssh-exposure` ("SSH allowed from any IPv4 source") on `nsg-demo` | Simulated security finding | E02-03 |
| 4 | After removal of the priority-200 rule, policy returned zero findings | Simulated | E02-04 |
| 5 | Health service started on 127.0.0.1:8088 | Real local process | E02-05 |
| 6 | `ss` showed the listener on `127.0.0.1`; `curl` returned healthy | Real local process | E02-06 |
| 7 | `/health` JSON viewed in a browser | Real local process | E02-07 |

## Why SSH from all IPv4 addresses is risky

SSH is an administrative door. Allowing `0.0.0.0/0` lets any machine on the internet attempt to connect, which invites automated password guessing and exploitation of any SSH weakness. Limiting the source to a trusted network (here `192.168.56.0/24`) cuts down the number of systems that can even try. Default deny, plus narrow allow rules that are reviewed regularly, keeps exposure small. SSH keys, MFA at a jump host or bastion, and monitoring of failed logins would also help in a real environment, but I did not test those.

## Simulated versus real

| Item | Nature |
| --- | --- |
| `vm-demo`, `nsg-demo`, NSG rules, `nsg test` decisions, policy results | Simulated by `azlocal.py`. No packets were filtered by a real firewall. |
| Python health service, `curl`, `ss` | Real Linux activity on my Ubuntu VM. |

The health service is not a simulated Azure resource and is not connected to `vm-demo`. It was bound to loopback, so it was not reachable from other machines.

## Limitation

No real Azure VM or NSG was created. A passing `nsg test` shows the simulator's rule logic, not live network enforcement.
