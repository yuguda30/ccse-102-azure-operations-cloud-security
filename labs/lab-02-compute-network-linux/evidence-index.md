# Lab 02 Evidence Index: Compute, Network Controls and Linux Operations

This index lists the screenshots captured during Lab 02. The evidence covers the simulated VM and network activities, the SSH exposure finding and its remediation, and the local Linux health-check service.

**Evidence folder:** `evidence/images/lab02-compute-network-linux/`

All seven screenshots have been added.

## E02-01: VM lifecycle and inventory

- **Activity:** Simulated VM management
- **Commands shown:**
  ```text
  python3 azlocal.py vm create vm-demo --group rg-icdfa-lab --size B1s
  python3 azlocal.py vm start vm-demo
  python3 azlocal.py vm list
  ```
- **Evidence:** Shows that the simulated VM `vm-demo` was created, started and listed with a final state of `running`. This was completed in the ICDFA simulator, not in a live Azure environment.
- **Screenshot:** `E02-01-vm-lifecycle.png`

![E02-01 VM lifecycle and inventory](../../evidence/images/lab02-compute-network-linux/E02-01-vm-lifecycle.png)

## E02-02: NSG allow and deny decision tests

- **Activity:** Simulated NSG decision testing
- **Commands shown:**
  ```text
  python3 azlocal.py nsg test nsg-demo --source 192.168.56.20 --port 22
  python3 azlocal.py nsg test nsg-demo --source 203.0.113.20 --port 22
  ```
- **Evidence:** Shows that SSH traffic from the approved source `192.168.56.20` was allowed, while traffic from `203.0.113.20` was denied by the simulated NSG.
- **Screenshot:** `E02-02-nsg-decision-tests.png`

![E02-02 NSG allow and deny decision tests](../../evidence/images/lab02-compute-network-linux/E02-02-nsg-decision-tests.png)

## E02-03: SSH exposure policy finding

- **Activity:** Simulated security finding
- **Commands shown:**
  ```text
  python3 azlocal.py nsg rule nsg-demo --source 0.0.0.0/0 --port 22 --decision allow --priority 200
  python3 azlocal.py policy
  ```
- **Evidence:** Shows the `ssh-exposure` finding after a broad SSH test rule was deliberately added to `nsg-demo`.
- **Screenshot:** `E02-03-ssh-exposure-before-remediation.png`

![E02-03 SSH exposure policy finding](../../evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png)

## E02-04: Policy result after remediation

- **Activity:** Remediation and policy re-check
- **Commands shown:**
  ```text
  python3 azlocal.py nsg remove nsg-demo --priority 200
  python3 azlocal.py policy
  ```
- **Evidence:** Shows that the broad priority-200 rule was removed and the following policy check returned zero findings. The restricted priority-100 rule remained in place.
- **Screenshot:** `E02-04-policy-after-remediation.png`

![E02-04 Policy result after remediation](../../evidence/images/lab02-compute-network-linux/E02-04-policy-after-remediation.png)

## E02-05: Local HTTP service running

- **Activity:** Local Linux service
- **Command shown:**
  ```text
  python3 scripts/health_service.py --port 8088
  ```
  The script was supplied with the ICDFA lab package and run from `~/CCSE-102/lab`.
- **Evidence:** Shows the Python health-check service running as a process on Ubuntu. This was a local Linux task, not an Azure resource.
- **Screenshot:** `E02-05-http-service-running.png`

![E02-05 Local HTTP service running](../../evidence/images/lab02-compute-network-linux/E02-05-http-service-running.png)

## E02-06: Localhost port verification

- **Activity:** Local Linux service verification
- **Commands shown:**
  ```text
  ss -ltn | grep 8088
  curl http://127.0.0.1:8088/health
  ```
- **Evidence:** Shows port 8088 listening on `127.0.0.1` only. The terminal capture also includes the response from the health endpoint.
- **Screenshot:** `E02-06-localhost-port-verification.png`

![E02-06 Localhost port verification](../../evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png)

## E02-07: HTTP health check response

- **Activity:** Local Linux health-check verification
- **Address used:** `http://127.0.0.1:8088/health`
- **Evidence:** Shows the healthy JSON response returned by the local service's `/health` endpoint.
- **Screenshot:** `E02-07-http-health-check.png`

![E02-07 HTTP health check response](../../evidence/images/lab02-compute-network-linux/E02-07-http-health-check.png)

## Evidence notes

The simulator screenshots document the Azure-style VM, NSG and policy exercises completed in the ICDFA offline environment. The health-check screenshots document commands run directly on the Ubuntu system. These are separate parts of the practical work and should not be presented as live Azure deployment evidence.
