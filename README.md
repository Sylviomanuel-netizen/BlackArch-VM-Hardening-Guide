<h1 align="center">BLACKARCH OPS | VM Hardening Guide</h1>

<p align="center"><img src="blackarch-vm-hardening-banner.png" alt="BLACKARCH OPS VM Hardening Guide banner" width="100%"></p>
<p align="center"><strong>Linux Security · Isolation · Audit · Recovery</strong></p>

<p align="center">
  <a href="https://blackarch.org/"><img alt="BlackArch" src="https://img.shields.io/badge/BlackArch-101015?style=for-the-badge&logo=archlinux&logoColor=E82127"></a>
  <a href="https://archlinux.org/"><img alt="Arch Linux" src="https://img.shields.io/badge/Arch_Linux-101015?style=for-the-badge&logo=archlinux&logoColor=E82127"></a>
  <img alt="Virtual Machine" src="https://img.shields.io/badge/Virtual_Machine-101015?style=for-the-badge&logoColor=E82127&logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cGF0aCBkPSJtMTIgMiAxMCA2djlsLTEwIDUtMTAtNVY4em0wIDExdjlNMiA4bDEwIDUgMTAtNSIvPjwvc3ZnPg%3D%3D">
  <img alt="Hardening" src="https://img.shields.io/badge/Hardening-101015?style=for-the-badge&logoColor=E82127&logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cGF0aCBkPSJNMTIgMmw5IDR2NmMwIDUtNCA4LTkgMTAtNS0yLTktNS05LTEwVjZ6TTggMTJsMyAzIDUtNiIvPjwvc3ZnPg%3D%3D">
  <img alt="Read Only Audit" src="https://img.shields.io/badge/Read--Only_Audit-101015?style=for-the-badge&logoColor=E82127&logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSJub25lIiBzdHJva2U9IiNFODIxMjciIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIj48cmVjdCB4PSI0IiB5PSIzIiB3aWR0aD0iMTYiIGhlaWdodD0iMTgiIHJ4PSIyIi8%2BPHBhdGggZD0ibTggMTIgMyAzIDUtNk04IDZoOCIvPjwvc3ZnPg%3D%3D">
</p>

[Español](README.es.md)

A reproducible, defense-oriented field guide for **BlackArch Linux inside an authorized, isolated virtual machine**. This repository does **not** apply hardening changes to the host or to active production workloads.

## Project at a glance

| Field | Details |
| --- | --- |
| Scope | Isolated lab guest VM, not the host |
| Method | Inventory → snapshot → audit → propose → authorize → verify → rollback |
| Automation | [Read-only guest audit](scripts/vm-audit-readonly.sh) |
| Evidence | [Hardening checklist](docs/CHECKLIST.md) and [change record template](docs/CHANGE_RECORD_TEMPLATE.md) |
| Status | Documentation and audit helper published; no laboratory hardening outcome claimed |

## Threat model and isolation

Treat the guest as a research environment. Define its trust boundary, intended workloads, hypervisor, allowed networks, and the impact of a compromised guest before enabling tools or network access.

- Prefer an **isolated internal virtual network** for experiments. NAT, bridged, and host-only modes have different exposure properties depending on the hypervisor.
- Disable unnecessary host/guest integration features where supported, including shared clipboard, shared folders, USB passthrough, and drag-and-drop, **after assessing workflow dependencies**.
- Avoid mounting private host directories, credentials, SSH agents, or production data inside the guest.
- Use resource limits appropriate to the lab and monitor CPU, RAM, disk, and host stability.
- Keep all offensive-security testing strictly within authorized, isolated targets.

## Phase plan

| Phase | Objective | Execution boundary |
| --- | --- | --- |
| 00 | Inventory guest, hypervisor, interfaces, and dependencies | Read-only |
| 01 | Create a consistent hypervisor snapshot and test recovery | Authorized hypervisor action |
| 02 | Review network isolation and exposed sockets | Read-only |
| 03 | Audit services, accounts, packages, and available controls | Read-only |
| 04 | Propose minimal guest-only hardening changes | Plan only; no automatic changes |
| 05 | Test expected function, record evidence, and validate rollback | Separate authorization required |

## Run the read-only guest audit

Inspect the script before running it, and run **inside the laboratory VM**, not on the ThinkPad host:

```bash
bash scripts/vm-audit-readonly.sh
```

This helper does not invoke `sudo`, install packages, restart services, or change networking. It checks OS identity, a virtualization heuristic, interfaces, listening sockets, running service names, and basic security-service status. **Output may contain private hostnames, IP addresses, or paths. Sanitize it before publication.** This is inventory, not a compliance certificate.

## Example audit report

Run the audit as an unprivileged user inside your isolated guest. To make the run reproducible, record the date, the BlackArch image release, the hypervisor product and version from your VM manager, and the guide's commit SHA (run `git rev-parse HEAD` in the checkout). The audit itself records the guest kernel and attempts to detect the virtualization type.

The following fictional excerpt illustrates the output format. Bracketed placeholders mark details to capture locally or redact before sharing.

```text
[OS]
NAME="BlackArch Linux"
[kernel and architecture from uname]

[Virtualization detection (heuristic)]
kvm

[Interfaces (may contain private network details)]
lo               UNKNOWN        [loopback address redacted]
ens3             UP             [guest address redacted]

[Active service names]
auditd.service

[Security controls: status only]
aa-status unavailable
auditd: active
suricata: inactive
```

- **Virtualization and interfaces.** Confirm the guest's network attachment in the VM manager. The virtualization label and interface state alone cannot establish isolation.
- **Listening sockets.** Compare the actual report against the services you expect. Review each listener's bind scope and redact identifying addresses from shared output.
- **Security controls.** In this example, `auditd: active` indicates a running service. Check loaded audit rules separately. Record AppArmor as unverified when its status tool is unavailable, and compare the inactive Suricata service with your guest's intended configuration.

## Hardening review areas

1. **Attack surface:** Review guest-only services, listening ports, user accounts, privileges, file permissions, and unnecessary integrations.
2. **Security mechanisms:** Verify whether AppArmor, auditd, firewall policy, and logging exist and actually enforce the intended policy. Installation alone is not proof of protection.
3. **Software lifecycle:** Plan guest package updates only with an approved maintenance window, snapshot, and rollback path. No system-wide upgrades are executed by this repository.
4. **Observability:** Preserve timestamps, distinguish verified findings from hypotheses, and avoid treating legitimate development activity as malicious without evidence.
5. **Recovery:** Record snapshot identifiers, recovery tests, dependencies, and stop conditions before any authorized changes.

## Evidence and rollback

Use the [checklist](docs/CHECKLIST.md) to record **not tested** versus **verified** controls. For every proposed change, use the [change record](docs/CHANGE_RECORD_TEMPLATE.md) to document authorization, original values, backup validation, exact commands, regression checks, and rollback.

**Stop if:** isolation is uncertain, a snapshot is missing, host resources are impacted, connectivity is unexpectedly lost, or a protected control is weakened.

## Safety and independence

This repository is a **defensive educational guide**, not evidence of a completed hardening audit or an endorsement by BlackArch or Arch Linux. Do not publish private system inventory, access tokens, internal addressing, or sensitive security configuration. Host security controls, VPN, DNS, firewall, routes, and running research sessions remain out of scope.

**BLACKARCH OPS | Observe. Verify. Preserve.**

[BLACKARCH OPS profile](https://github.com/Sylviomanuel-netizen) · [Versión en español](README.es.md)
