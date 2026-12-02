# Lab 02 Evidence Index: Compute, Network Controls and Linux Operations

> **Screenshots must be your own.** Every entry below is a placeholder until you add an original screenshot from your own practical work. Do not use stock images, edited images or screenshots from anyone else. Do not copy or fabricate terminal output.
> Entries are shown in code formatting on purpose so that GitHub does not display broken images before the files exist.

Image folder: `evidence/images/lab02-compute-network-linux/`

Status values: `[PLACEHOLDER]` = screenshot not inserted yet. Change to `[INSERTED]` after you add the real file.

## E02-01: VM lifecycle and inventory

- **Lab / activity:** Lab 02, Simulated VM management
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-01-vm-lifecycle.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py vm create vm-demo --group rg-icdfa-lab --size B1s
  python3 azlocal.py vm start vm-demo
  python3 azlocal.py vm list
  ```

- **What it proves:** The simulated VM `vm-demo` (size B1s) was created, started and listed with a final state of running. This is a simulator record, not a real Azure VM.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-01-vm-lifecycle.png]`
- **Embed once inserted:** `![E02-01 VM lifecycle and inventory](../../evidence/images/lab02-compute-network-linux/E02-01-vm-lifecycle.png)`

## E02-02: NSG allow and deny decision tests

- **Lab / activity:** Lab 02, NSG decision testing
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-02-nsg-decision-tests.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py nsg test nsg-demo --source 192.168.56.20 --port 22
  python3 azlocal.py nsg test nsg-demo --source 203.0.113.20 --port 22
  ```

- **What it proves:** SSH from the approved source `192.168.56.20` was allowed and SSH from the unapproved source `203.0.113.20` was denied by the simulated NSG.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-02-nsg-decision-tests.png]`
- **Embed once inserted:** `![E02-02 NSG allow and deny decision tests](../../evidence/images/lab02-compute-network-linux/E02-02-nsg-decision-tests.png)`

## E02-03: SSH exposure policy finding

- **Lab / activity:** Lab 02, Simulated security finding
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py nsg rule nsg-demo --source 0.0.0.0/0 --port 22 --decision allow --priority 200
  python3 azlocal.py policy
  ```

- **What it proves:** After a risky test rule was deliberately added, the policy check reported the `ssh-exposure` finding (SSH allowed from any IPv4 source) on `nsg-demo`.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-03-ssh-exposure-before-remediation.png]`
- **Embed once inserted:** `![E02-03 SSH exposure policy finding](../../evidence/images/lab02-compute-network-linux/E02-03-ssh-exposure-before-remediation.png)`

## E02-04: Policy result after remediation

- **Lab / activity:** Lab 02, Remediation and re-check
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-04-policy-after-remediation.png`
- **Command(s) or action shown:**

  ```text
  python3 azlocal.py nsg remove nsg-demo --priority 200
  python3 azlocal.py policy
  ```

- **What it proves:** The priority-200 rule was removed and the next policy check returned zero findings, while the restricted priority-100 rule remained.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-04-policy-after-remediation.png]`
- **Embed once inserted:** `![E02-04 Policy result after remediation](../../evidence/images/lab02-compute-network-linux/E02-04-policy-after-remediation.png)`

## E02-05: Local HTTP service running

- **Lab / activity:** Lab 02, Real local Linux service
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-05-http-service-running.png`
- **Command(s) or action shown:**

  ```text
  python3 scripts/health_service.py --port 8088   # script from the ICDFA lab package, run from ~/CCSE-102/lab
  ```

- **What it proves:** The Python health-check service started as a real process on Ubuntu. This is a local Linux activity, not a simulated Azure resource.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-05-http-service-running.png]`
- **Embed once inserted:** `![E02-05 Local HTTP service running](../../evidence/images/lab02-compute-network-linux/E02-05-http-service-running.png)`

## E02-06: Localhost port verification

- **Lab / activity:** Lab 02, Real local Linux verification
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png`
- **Command(s) or action shown:**

  ```text
  ss -ltn | grep 8088
  curl http://127.0.0.1:8088/health
  ```

- **What it proves:** `ss` shows port 8088 listening on `127.0.0.1` only (loopback), so the service was not exposed on a public interface. The original terminal capture also included the `curl` health response.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-06-localhost-port-verification.png]`
- **Embed once inserted:** `![E02-06 Localhost port verification](../../evidence/images/lab02-compute-network-linux/E02-06-localhost-port-verification.png)`

## E02-07: HTTP health check response

- **Lab / activity:** Lab 02, Real local Linux verification
- **Expected file:** `evidence/images/lab02-compute-network-linux/E02-07-http-health-check.png`
- **Command(s) or action shown:**

  ```text
  http://127.0.0.1:8088/health   # opened in a browser on the same VM, and/or curl output
  ```

- **What it proves:** The `/health` endpoint returned a healthy JSON response from the local service.
- **Status:** `[PLACEHOLDER: insert original screenshot E02-07-http-health-check.png]`
- **Embed once inserted:** `![E02-07 HTTP health check response](../../evidence/images/lab02-compute-network-linux/E02-07-http-health-check.png)`

