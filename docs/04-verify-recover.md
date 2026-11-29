# Phase 04: Verification and recovery

## Verify after each approved guest change

1. Confirm the guest still boots and intended services operate.
2. Re-run the relevant **read-only** checks from Phase 02.
3. Confirm the guest network remains isolated and no unintended ports are exposed.
4. Check that security controls are active in the intended mode.
5. Record observed outcomes separately from expected outcomes.

## Rollback procedure

Before a change, record the snapshot identifier, hypervisor-specific restore instructions, and what guest data may be lost by reverting. Stop the change if no tested recovery path exists.

If validation fails, **stop further changes**. Use the hypervisor's documented snapshot restoration workflow only after confirming the correct guest and understanding the impact on any data created after the snapshot. Do not restore or restart another research VM.

## Evidence template

| Field | Entry |
|---|---|
| Guest / lab ID | Sanitized identifier |
| Change | Description |
| Authorization | Reference |
| Pre-change snapshot | Private reference |
| Expected result | Description |
| Observed result | Description |
| Verification | Pass / fail / unknown |
| Rollback | Not needed / completed / pending |

Remove identifiers, private paths, IP addresses, secrets, and sensitive logs before public disclosure.
