# Phase 02: Read-only baseline

Run these **inside the isolated guest**, not on the host. The following commands are read-only and do not install, restart, or modify services.

```bash
printf '%s\n' '=== OS ==='
cat /etc/os-release
uname -r
printf '%s\n' '=== Boot and security ==='
systemd-detect-virt || true
cat /sys/kernel/security/lsm 2>/dev/null || true
printf '%s\n' '=== Services ==='
systemctl --no-pager --type=service --state=running
printf '%s\n' '=== Listening sockets ==='
ss -lntup
printf '%s\n' '=== Firewall ==='
command -v nft >/dev/null && sudo nft list ruleset || true
printf '%s\n' '=== Storage ==='
lsblk -o NAME,TYPE,SIZE,FSTYPE,MOUNTPOINTS
```

**Note:** `sudo nft list ruleset` requires elevated privileges but is read-only. Review terminal output before sharing; interface names, addresses, process names, paths, and other details can reveal private information.

## Evaluate

- Identify unexpected listeners and enabled services, but do not disable them automatically.
- Determine which LSM and firewall mechanisms are actually active.
- Record a clean snapshot and its restoration method before any changes.
- Compare against the requirements of the guest's intended lab role, not a generic one-size-fits-all score.

No baseline is declared clean solely because these commands complete.
