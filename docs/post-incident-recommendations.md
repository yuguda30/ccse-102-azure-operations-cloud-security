# Post-Incident Recommendations

Recommendations for handling a real security incident, based on what I learned in this lab.

> **Important:** The weaknesses in this project (open SSH rule, public storage access, HTTPS-only disabled, high CPU samples) were **simulated security findings** deliberately created in an offline simulator. They were not production incidents. This document describes how I would approach a real one.

## Recommended steps

1. **Preserve audit logs and relevant evidence.** Capture logs and configuration state before changing anything. In the lab, the audit log gave a record of actors, actions and outcomes.
2. **Identify the affected resource and configuration.** For example, `nsg-demo` and its priority-200 rule.
3. **Determine the likely cause.** Check recent changes and audit entries. Treat early explanations as hypotheses until confirmed.
4. **Assess potential exposure and business impact.** What could have been reached, for how long, and by whom.
5. **Apply corrective controls.** Remove the rule, disable public access, enforce HTTPS, or other containment, with approval.
6. **Verify remediation.** Re-run the policy check and review the configuration, as I did after each fix.
7. **Review whether existing controls were effective.** Did monitoring, policy or access control detect it, and how quickly?
8. **Document lessons learned.** What happened, what worked, what to change.
9. **Prevent recurrence.** Add preventive monitoring and schedule regular access and network-rule reviews.

## Link to Lab 04

A CPU alert does not confirm an incident. The root-cause hypotheses in [Lab 04 findings](../labs/lab-04-monitoring-audit-assurance/findings.md) are examples of what to check first. See also [change control](change-control.md).
