# Sync log — sample

**Run ID:** `SYNC-20260713-01`  
**Operator:** A. Sharma  
**Date (IST):** 2026-07-13 10:15  
**Notes:** Maharashtra batch; MSEDCL + PM Surya Ghar in scope  

| # | Plant / site ID | Consumer no. | PR / app no. | RMS online? | Last data (IST) | DISCOM status | PM Surya Ghar status | Capacity kW (RMS / portal) | Status | Evidence / ticket | Operator initials |
|---|-----------------|--------------|--------------|-------------|-----------------|---------------|----------------------|----------------------------|--------|-------------------|-------------------|
| 1 | SITE-A104 | 012345678901 | PSG-MH-77821 | Y | 2026-07-13 10:02 | Net meter active | Installation verified | 5 / 5 | Synced | `shots/A104-psg.png` | AS |
| 2 | SITE-B220 | 098765432109 | PSG-MH-78102 | Y | 2026-07-13 09:55 | Net meter active | Pending verification | 5 / 3 | Mismatch | `INC-20260713-01` | AS |
| 3 | SITE-C055 | 011122233344 | PSG-MH-76990 | N | 2026-07-10 18:40 | Net meter active | Installation verified | 3 / 3 | Blocked | SIM offline — field ticket FT-5521 | AS |

## Run summary

| Metric | Count |
|--------|------:|
| Sites in scope | 3 |
| Synced | 1 |
| Mismatch | 1 |
| Blocked | 1 |
| Offline (RMS) | 1 |

## Follow-ups

| Plant ID | Action | Owner | Due |
|----------|--------|-------|-----|
| SITE-B220 | Reconcile capacity; update portal with commissioning pack | A. Sharma | 2026-07-14 |
| SITE-C055 | Field SIM / antenna check | Field desk | 2026-07-15 |

## Sign-off

| Role | Name | Date |
|------|------|------|
| Operator | A. Sharma | 2026-07-13 |
| Reviewer (optional) | R. Patel | 2026-07-13 |
