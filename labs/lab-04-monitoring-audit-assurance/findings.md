# Lab 04 Findings

## Observations

| # | Observation | Evidence |
| --- | --- | --- |
| 1 | `high-cpu` rule enabled on `cpu_percent`, threshold 85% | E04-01 |
| 2 | Samples: `vm-demo` 32%, 86%, 94%; `storage-demo` 8% (simulator-generated) | E04-02 |
| 3 | Two alerts for `vm-demo` at 86% and 94% | E04-03 |
| 4 | Audit log review returned 24 events | E04-04 |
| 5 | Final policy: `checked=3`, `findings=0`, `simulation=true` | E04-05 |
| 6 | Resource group present, tags intact, unlocked | E04-06 |
| 7 | NSG kept default deny and SSH only from `192.168.56.0/24` | E04-07 |
| 8 | Five-entry risk register completed | E04-08 |
| 9 | Final JSON generated; SHA-256 calculated | E04-09, E04-10 |

## Monitoring analysis

**Why a CPU threshold matters.** A threshold turns a stream of numbers into a clear signal. Without one, nobody notices a VM running hot until users complain or something fails.

**Why 85%.** It was the threshold I configured for this exercise. As a general rationale, 85% leaves some headroom before saturation but is high enough to avoid constant alerts from normal bursts. In a real environment the value should be tuned from a measured baseline, not copied from a lab.

**What 86% and 94% show.** Both samples exceeded 85% and each produced an alert, confirming the rule fires when the threshold is crossed. The 32% and 8% samples stayed below it and raised nothing. Because the samples were simulator-generated, they demonstrate the alerting logic, not a real performance problem.

**An alert is not an incident.** Crossing a threshold shows something is unusual, not why. Investigation is still needed.

**Why combine monitoring with audit review.** Metrics say *what* is happening; audit logs say *who changed what and when*. If CPU jumps right after a configuration change or an unexpected login, the audit log helps connect the two. My 24-event review covered the RBAC changes, the denied write, VM and NSG changes, storage changes, the blob upload and the backup restore.

## Root-cause hypotheses (not confirmed causes)

I did not investigate a cause, and with simulated data none can be confirmed. If this had been a real VM, I would check these hypotheses:

1. A legitimate workload spike (batch job, backup, update).
2. A runaway or misbehaving process or service.
3. An undersized VM for the workload (B1s is a small size).
4. Unauthorised use of resources, such as malware or cryptomining.
5. Heavy network login attempts (for example SSH brute force) loading the system.
6. A recent configuration or software change.

Next steps would be to compare against the baseline, check running processes, review audit and authentication logs, and review recent changes. See [post-incident recommendations](../../docs/post-incident-recommendations.md) and [change control](../../docs/change-control.md).

## Final assurance

The final policy result and the NSG and resource-group reviews gave me a consistent picture: zero findings across the three checks, default deny retained, SSH restricted. The JSON report recorded one resource group, one running VM, one NSG, one storage account containing a blob, and the CPU alert rule. Its checksum lets me detect later changes to the file. A matching checksum shows the file is unchanged since hashing; it does not prove the contents are correct.

## Limitation

Simulated environment, synthetic metrics, and estimated risk ratings. These results are practice evidence, not production assurance.
