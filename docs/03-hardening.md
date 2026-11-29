# Phase 03: Controlled hardening checklist

**Change-controlled guidance, not a copy-paste remediation script.** Every change requires a verified pre-change snapshot, impact assessment, explicit authorization, and rollback plan.

- [ ] Confirm isolated guest network and intended connectivity.
- [ ] Review active services and listening ports; remove or disable only unnecessary **guest** services after dependency analysis.
- [ ] Use distinct non-root accounts for ordinary work; review sudo permissions and authentication policy.
- [ ] Confirm guest firewall policy matches the lab's permitted traffic. Stage changes from a console with recovery access to avoid lockout.
- [ ] Evaluate AppArmor or another supported Linux security module based on the guest kernel and installed packages. Do not assume a profile is enforced merely because a package exists.
- [ ] Keep guest tools, hypervisor integrations, and shared-device features to the minimum required.
- [ ] Plan security updates during an approved maintenance window; review package changes and preserve recovery points.
- [ ] Configure appropriate logging, log retention, and integrity monitoring for the guest. Preserve original baselines; never replace them to conceal unexplained changes.
- [ ] Document each control's expected effect, verification evidence, exceptions, and rollback steps.

## Never do this automatically

Do not change host firewall/VPN/DNS/routing, restart host security services, alter protected host workspaces, erase snapshots, or apply system-wide package upgrades. Do not treat a VM lab recommendation as authorization to modify a real workstation.
