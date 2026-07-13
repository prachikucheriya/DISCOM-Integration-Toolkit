# DISCOM portal (generic)

Cross-state patterns for working with **distribution company** portals during rooftop solar IoT / RMS integration.

Use this when the utility is **not** MSEDCL, or when you need a state-agnostic checklist. For Maharashtra, prefer [MSEDCL](msedcl.md) and use this as a supplement.

## What DISCOMs usually own

- Consumer service connection and billing identity
- Meter installation / net-metering applications
- Technical feasibility and interconnection approvals
- Official capacity and consumer master data that national schemes rely on

## Portable workflow

```text
1. Collect official identifiers (bill / sanction letter)
2. Create or confirm RMS site with those identifiers
3. Complete DISCOM registration / meter linkage steps
4. Confirm status on DISCOM portal (screenshot + as-of)
5. Sync / verify PM Surya Ghar against DISCOM truth
6. Log result; open incident if blocked
```

## Minimum data set (every DISCOM)

| Field | Required | Source |
|-------|----------|--------|
| Consumer number | Yes | Bill / portal |
| Consumer name | Yes | Bill (exact spelling) |
| Service address | Yes | Bill / KYC |
| Meter number | Yes when installed | Meter / portal |
| Sanctioned / installed kW | Yes | Sanction / commissioning |
| DISCOM application / ticket no. | If issued | Portal |
| Circle / division / subdivision | If available | Bill / portal |

## Adaptation notes by state

When onboarding a new DISCOM:

1. Document **portal URL**, **login role**, and **who owns credentials**.
2. Map local labels to the minimum data set above (e.g. “CA number” ≈ consumer number).
3. Note which steps are **consumer-led** vs **vendor-led** vs **DISCOM internal**.
4. Record typical SLA for status updates after field completion.
5. Add state-specific pitfalls to your team runbook (fork this file if needed).

## Sync hygiene

- Never overwrite DISCOM identity fields from memory — always re-read the bill or portal.
- Prefer **consumer number** as the join key across RMS, DISCOM, and PM Surya Ghar.
- If two portals disagree, freeze changes, open a [mismatch / incident](../../templates/incident-report-template.md), and escalate with evidence.

## Related

- [Portal sync overview](../architecture/portal-sync-overview.md)
- [PM Surya Ghar](pm-surya-ghar.md)
- [Integration troubleshooting](../workflows/integration-troubleshooting.md)
