# Methodology

## Approach

For each lab I followed the same loop:

1. **Plan:** read the lab objective and decide what evidence would show it was met.
2. **Perform:** run the simulator commands (or local Linux commands) in `~/CCSE-102/lab`.
3. **Observe:** record outputs, including denials and findings, not only successes.
4. **Remediate:** where I introduced a weakness for testing, fix it and re-check.
5. **Evidence:** capture screenshots and terminal output and give each an evidence ID.
6. **Reflect:** write down what the result shows and what it does not.

## Labelling simulated and real work

Every activity is tagged as one of:

| Label | Meaning |
| --- | --- |
| **Simulated** | Performed by `azlocal.py` against the local simulated subscription `ICDFA-SIM-001` |
| **Real local Linux** | Performed by actual Ubuntu processes or tools (the health service, `curl`, `ss`, `sha256sum`) |

## Deliberate test configurations

Three weaknesses were introduced on purpose so the policy checks had something to detect: SSH from `0.0.0.0/0`, public storage access, and HTTPS-only disabled. I call these **simulated security findings**. All were remediated and re-checked.

## Evidence conventions

- Evidence IDs follow `E<lab>-<number>`, for example `E02-03`.
- Screenshot files use `E<lab>-<number>-<short-description>.png`.
- Each lab has an `evidence-index.md` explaining what every screenshot proves.
- The master list is in [evidence/evidence-index.md](../evidence/evidence-index.md).

## Verification

- Policy checks before and after each remediation.
- SHA-256 for the sample file (Lab 03) and the final JSON (Lab 04).
- Audit-log review to confirm the sequence of actions.

## Risk assessment

Risks were rated by likelihood and impact on an assumed 1 to 5 scale, with score = likelihood × impact. These ratings are my estimates for a training exercise. See the [risk register](../evidence/risk-register/risk_register.md).
