# Incident report — sample

**Incident ID:** `INC-20260713-01`  
**Opened:** 2026-07-13 10:40 IST  
**Severity:** ☑ S2 ☐ S1 ☐ S3 ☐ S4  
**Status:** ☐ Open ☑ In progress ☐ Blocked ☐ Closed  

## Summary

SITE-B220 shows 5 kW in RMS and commissioning docs but 3 kW on PM Surya Ghar; scheme status stuck at pending verification, delaying subsidy review.

## Identifiers

| Field | Value |
|-------|-------|
| Plant / site ID | SITE-B220 |
| Consumer number | 098765432109 |
| PR / application number | PSG-MH-78102 |
| Meter number | MSE-445566 |
| Inverter / logger serial | INV-9X22 / DL-4401 |
| DISCOM | MSEDCL |

## Failure domain

☐ Identity ☐ Connectivity ☐ Access ☐ Process ☑ Data ☐ Other:

## Timeline

| Time (IST) | Event |
|------------|-------|
| 10:22 | Capacity DIFF found during SYNC-20260713-01 |
| 10:35 | Compared commissioning work order (5 kW) vs portal (3 kW) |
| 10:40 | Incident opened; portal edit pending lead approval |

## Three-way compare (if data mismatch)

| Field | Field / docs | RMS | DISCOM | PM Surya Ghar | Match? |
|-------|--------------|-----|--------|---------------|--------|
| Consumer number | 098765432109 | 098765432109 | 098765432109 | 098765432109 | OK |
| Capacity kW | 5 | 5 | 5 (sanction note) | 3 | DIFF |
| Meter number | MSE-445566 | MSE-445566 | MSE-445566 | MSE-445566 | OK |
| Serials | INV-9X22 | INV-9X22 | — | INV-9X22 | OK |
| Status | — | Online | Net meter active | Pending verification | DIFF |

## Root cause

Portal capacity left at application-stage 3 kW after system was commissioned as 5 kW; national portal not updated post-install.

## Actions taken

1. Frozen further portal edits pending evidence pack.
2. Attached work order + inverter nameplate photo showing 5 kW system.
3. Requested authorized update on PM Surya Ghar capacity field.

## Resolution / workaround

Pending portal update. DISCOM and RMS already aligned at 5 kW.

## Evidence attached

- [x] RMS screenshot
- [x] Portal screenshot(s)
- [x] Bill / serial photo
- [x] External ticket ID: `PSG-HD-12044`

## Owners

| Role | Name | Next action | Due |
|------|------|-------------|-----|
| Primary | A. Sharma | Confirm portal capacity = 5 kW; re-sync status | 2026-07-14 |
| Escalation | R. Patel | Scheme helpdesk if field locked | 2026-07-15 |

## Closure

| Field | Value |
|-------|-------|
| Closed date | _pending_ |
| Closed by | |
| Final status | |
| Verification notes | Re-run three-way compare after portal update |
