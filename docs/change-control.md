# Change Control

A simple change-control process I would apply to cloud configuration changes, using findings from this lab as examples. This is a recommendation based on my learning; I did not run a formal change process in the lab.

## Process

1. **Record the requested change:** what, why, who requested it, when.
2. **Identify affected resources and security impact:** which resources, which data, what could go wrong.
3. **Obtain appropriate approval:** from someone with authority over the resource.
4. **Record the original configuration:** so there is a known state to return to.
5. **Implement in a controlled manner:** a small change at a time, by an authorised person, ideally in a maintenance window.
6. **Run relevant policy and security checks:** for example the policy check and a review of network rules.
7. **Verify the expected result:** confirm the change did what was intended and nothing else.
8. **Document evidence and outcome:** output, screenshots, audit entries, approver.
9. **Maintain a rollback plan:** know how to undo the change and who decides to.

## Examples from this lab

All three were deliberate simulated test configurations, but each shows a change that should have been reviewed.

| Change | Why it needs review | What control would have caught it |
| --- | --- | --- |
| SSH allowed from `0.0.0.0/0` (priority 200) | Exposes administration to any IPv4 source | Approval step and post-change policy check (`ssh-exposure`) |
| Storage public access enabled | Could expose stored data | Impact assessment and policy check (`storage-private`) |
| HTTPS-only disabled | Allows unencrypted connections | Pre-change review and policy check (`storage-https`) |

In the lab each was found by the policy check and fixed. In real work I would want review and approval *before* the change, with the check as verification afterwards.

## Simple change request template

```text
Change ID:
Requested by / date:
Description and reason:
Affected resources:
Security impact assessment:
Approved by / date:
Original configuration (recorded):
Implementation steps:
Checks run (policy, review):
Result and evidence:
Rollback plan:
Closed by / date:
```
