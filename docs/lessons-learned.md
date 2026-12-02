# Lessons Learned

- **Simulated is not the same as real.** I kept labelling which parts were simulator work and which were real Ubuntu activity. The health service was real; the NSG and VM were not.
- **Scope matters.** The Reader role at resource-group scope showed me how narrowly access can be given, and that a denied attempt is useful evidence.
- **A check is only as good as what it checks.** Zero findings meant the simulator's checks found nothing, not that everything was secure.
- **Fix and re-check.** Each weakness only counted as resolved after I ran the policy check again.
- **Integrity is not recovery.** SHA-256 verification told me a blob was unchanged; it could not restore anything. The backup restore recovered inventory state only, and the simulator said so clearly.
- **An alert is not an incident.** The 86% and 94% samples crossed the threshold, but nothing told me why. I now think of root causes as hypotheses to test.
- **Keep evidence as you go.** Screenshots, outputs and checksums are much harder to reconstruct afterwards.
- **Documentation is part of security.** Clear scope, limits and honest wording make the work more trustworthy.

## What I would like to do next

Repeat similar exercises in a real Azure trial environment using Entra ID, Azure RBAC, Azure Policy and Azure Monitor, to see how the concepts I practised appear in the real services.
