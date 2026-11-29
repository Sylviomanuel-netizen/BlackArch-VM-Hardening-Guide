#!/usr/bin/env bash
# BLACKARCH OPS | Guest VM audit | Read-only, no privilege escalation
set -u
export LC_ALL=C
printf '%s\n' 'BLACKARCH OPS // VM READ-ONLY AUDIT'
printf '%s\n' 'Run inside an authorized laboratory guest only.'
printf '\n%s\n' '[OS]'
if [ -r /etc/os-release ]; then grep -E '^(NAME|PRETTY_NAME|VERSION_ID)=' /etc/os-release; fi
uname -srmo
printf '\n%s\n' '[Virtualization detection (heuristic)]'
if command -v systemd-detect-virt >/dev/null 2>&1; then systemd-detect-virt || true; else echo 'unavailable'; fi
printf '\n%s\n' '[Interfaces (may contain private network details)]'
if command -v ip >/dev/null 2>&1; then ip -brief address show || true; else echo 'ip unavailable'; fi
printf '\n%s\n' '[Listening sockets (may contain private details)]'
if command -v ss >/dev/null 2>&1; then ss -lntu || true; else echo 'ss unavailable'; fi
printf '\n%s\n' '[Active service names]'
if command -v systemctl >/dev/null 2>&1; then systemctl --no-pager --plain --type=service --state=running --no-legend 2>/dev/null | awk '{print $1}' || true; else echo 'systemctl unavailable'; fi
printf '\n%s\n' '[Security controls: status only]'
if command -v aa-status >/dev/null 2>&1; then aa-status --enabled >/dev/null 2>&1 && echo 'AppArmor enabled' || echo 'AppArmor status unavailable or not enabled'; else echo 'aa-status unavailable'; fi
if command -v systemctl >/dev/null 2>&1; then for svc in auditd suricata; do printf '%s: ' "$svc"; systemctl is-active "$svc" 2>/dev/null || true; done; fi
printf '\n%s\n' 'AUDIT COMPLETE. No changes requested. Review output before sharing.'
