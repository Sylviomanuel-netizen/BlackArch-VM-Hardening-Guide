# VM hardening checklist / Lista de verificación

Use this checklist for an **authorized, isolated laboratory VM**. Mark items as **not tested** until evidence is collected.

| Check / Control | Evidence / Evidencia | Status / Estado |
| --- | --- | --- |
| VM identity, guest OS, hypervisor | Version and configuration, sanitized | Not tested |
| Network mode and reachable interfaces | Hypervisor network mode and guest interfaces | Not tested |
| Guest services and open sockets | `ss -lntup`, `systemctl --type=service --state=running` | Not tested |
| Accounts and privilege boundaries | Sanitized account policy review | Not tested |
| Package and kernel inventory | `uname -a`, package metadata | Not tested |
| AppArmor availability and enforcement | `aa-status` if installed | Not tested |
| Audit subsystem status | `systemctl is-active auditd` | Not tested |
| Guest firewall visibility | `nft list ruleset` if authorized | Not tested |
| Snapshot created and restorable | Hypervisor snapshot identifier and restore test | Not tested |
| Functional regression checks | Test plan, expected vs actual results | Not tested |

Do not publish full outputs without reviewing IPs, hostnames, users, paths, and other sensitive details. A tool being installed is not evidence that its controls are effective.
