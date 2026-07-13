# MSEDCL portal

Maharashtra-specific notes for **MSEDCL** (Maharashtra State Electricity Distribution Company Limited) coordination during RMS and PM Surya Ghar sync.

> Exact portal names and modules (consumer portal, net-metering, vendor portals) vary. Confirm the active channel for your vendor role before each campaign.

## Role in the stack

| Need | MSEDCL contribution |
|------|---------------------|
| Consumer identity | Consumer number, name, address, circle / division |
| Metering | Meter number, net-metering / bi-directional status |
| Interconnection | Load / solar sanction and commissioning linkage |
| Asset management | Plant recorded against the correct service connection |

## Identifiers to capture early

Copy from the electricity bill or official MSEDCL screens — do not guess:

- Consumer number
- Billing unit / circle / division (if shown)
- Meter number
- Sanctioned load (kW / HP as printed)
- Consumer name spelling (match bill exactly)

Store these next to the internal **plant / site ID** and PM Surya Ghar **PR number**.

## Typical coordination points

1. **Pre-registration** — Confirm consumer number belongs to the installation address.
2. **Net metering** — Confirm meter type / application stage before claiming portal “complete”.
3. **Post-commission** — Link RMS plant to consumer + meter; verify first import/export or generation period if required.
4. **Subsidy support** — When PM Surya Ghar status waits on DISCOM, verify MSEDCL-side completion and document evidence.

## Operator checklist

- [ ] Consumer number verified against latest bill PDF / photo
- [ ] Meter number matches field photo / commissioning sheet
- [ ] Address / name spelling matches bill (including initials)
- [ ] Site mapped in RMS under the same consumer number
- [ ] Any MSEDCL ticket / application number logged in sync notes
- [ ] Open blockers assigned (field / vendor / DISCOM desk)

## Frequent issues

| Issue | What to check |
|-------|---------------|
| Wrong consumer mapped | Bill vs GPS / address on work order |
| Meter mismatch | Old meter replaced; portal still has previous number |
| Circle / division confusion | Same name in another division — use consumer number |
| Portal access | Vendor role vs consumer self-service; escalate for credentials |
| Status lag | Recent field completion not yet reflected — note as-of time |

## Handoff to national portal

After MSEDCL identity and metering are confirmed:

1. Update internal tracker (`Synced` or `Mismatch`).
2. Proceed with [PM Surya Ghar](pm-surya-ghar.md) status sync.
3. If subsidy fields still disagree, run [subsidy reconciliation](../workflows/subsidy-data-reconciliation.md).

## Related

- [DISCOM generic](discom-generic.md) — patterns that also apply outside Maharashtra
- [Asset registration](../workflows/asset-registration.md)
