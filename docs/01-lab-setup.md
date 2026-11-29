# Phase 01: Isolated lab setup

**Scope:** new, disposable BlackArch VM only. Do not alter the host's active networking, security services, or other VMs.

## Preparation

1. Verify the BlackArch installation media against hashes and signatures published by its official maintainers, using an independently trusted source for signing keys.
2. Create a dedicated VM with resources appropriate to the host's available capacity. Avoid overcommitting RAM or CPU when other research workloads are active.
3. Prefer an **isolated virtual network**. Use NAT only when updates or a controlled connection are required. Do not expose guest services to the LAN by default.
4. Disable shared clipboard, shared folders, drag-and-drop, USB passthrough, and guest-to-host integrations unless needed and explicitly approved.
5. Install the guest, record the hypervisor version and guest OS version, and take a clean snapshot before hardening.

## Preflight record

Record only non-sensitive, generic metadata: guest OS release, hypervisor type/version, snapshot label, guest network mode, and date. Keep host identifiers, real IP addresses, credentials, and network topology out of public reports.

## Stop conditions

Stop if isolation cannot be verified, snapshots fail, storage is insufficient, or the guest unexpectedly has access to protected host resources.
