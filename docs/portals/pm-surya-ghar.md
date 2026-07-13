# PM Surya Ghar portal

Reference notes for synchronizing rooftop solar assets with the **PM Surya Ghar** national portal (subsidy and scheme compliance).

> Portal URLs, form labels, and menus change over time. Treat this as a process guide — verify current UI paths on each run.

## Role in the stack

| Need | Portal contribution |
|------|---------------------|
| Scheme application tracking | Application / PR status |
| Installation milestones | Vendor / DISCOM progress markers |
| Subsidy eligibility evidence | Verified capacity, consumer linkage, completion |
| Compliance reporting | Status exports / screenshots for audit |

## Data commonly synced or verified

- Consumer name and address (match DISCOM KYC)
- Consumer number / DISCOM account
- Sanctioned / installed capacity (kW)
- Vendor / installer details
- Device identifiers if required (inverter / logger serials)
- Commissioning / completion dates
- Net-metering / interconnection status (as reflected from DISCOM)

## Pre-sync checklist

- [ ] RMS site exists and devices are online (or offline reason documented)
- [ ] Consumer number and PR / application number recorded in internal tracker
- [ ] Capacity and commissioning date match field paperwork
- [ ] Portal login role can view / update the target application
- [ ] DISCOM-side registration not blocking scheme status (if applicable)

## Sync steps (operator)

1. Open the application by **PR / application number** (never search by name alone if duplicates exist).
2. Compare identity fields against [field data checklist](../../templates/field-data-checklist.md).
3. Confirm capacity and dates against commissioning pack.
4. Update portal fields only where you have documented authority and evidence.
5. Capture **as-of** timestamp, portal status, and any mismatch in the [sync log](../../templates/sync-log-template.md).
6. If subsidy-related fields disagree with RMS/DISCOM, open [subsidy reconciliation](../workflows/subsidy-data-reconciliation.md).

## Common mismatch patterns

| Symptom | Likely cause | First action |
|---------|--------------|--------------|
| Application not found | Wrong PR / typo | Recheck paperwork; search alternate ID |
| Capacity differs from RMS | Portal not updated after redesign | Reconcile with invoice / work order |
| Status stuck | DISCOM step incomplete | Check meter / interconnection on DISCOM portal |
| Consumer details mismatch | Spelling / joint account naming | Align to DISCOM bill spelling |
| Device serial missing | Never entered at registration | Update from field serial photos |

## Evidence to retain

- Portal status screenshot (date visible)
- Sync log row for the site
- Supporting PDF / photo for any correction (bill, commissioning certificate, serial label)

## Related

- [Portal sync checklist](../workflows/portal-sync-checklist.md)
- [MSEDCL](msedcl.md) when Maharashtra consumer linkage is required
- [DISCOM generic](discom-generic.md) for other states
