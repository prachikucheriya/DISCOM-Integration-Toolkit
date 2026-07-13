# Workflow: Portal sync checklist

**Use when:** Running a scheduled or ad-hoc sync for one site or a batch.  
**Output:** Completed [sync log](../../templates/sync-log-template.md) + status update in tracker.

## Prerequisites

- [ ] Portal credentials valid (PM Surya Ghar + DISCOM / MSEDCL as needed)
- [ ] Access to RMS dashboard for the sites in scope
- [ ] Site list with consumer number, PR / application number, plant ID
- [ ] Blank sync log copied for this run

## Run metadata

| Field | Value |
|-------|-------|
| Run ID | `SYNC-YYYYMMDD-##` |
| Operator | |
| Date / time (IST) | |
| Scope | ☐ Single site ☐ Batch (count: ___) |
| Portals in scope | ☐ RMS ☐ PM Surya Ghar ☐ MSEDCL / DISCOM |

## Per-site procedure

### A. Identity lock

1. Open RMS site by **plant / site ID**.
2. Confirm consumer number and PR number match the work order / tracker.
3. If identity conflict → mark `Mismatch`, stop portal edits, open incident.

### B. Connectivity & data freshness

4. Check logger / inverter **online** status and last successful data push.
5. Note last reading timestamp in the sync log.
6. If offline > agreed threshold → follow connectivity branch in [troubleshooting](integration-troubleshooting.md); continue portal status check only if required.

### C. DISCOM / MSEDCL check

7. Verify consumer and meter still match [MSEDCL](../portals/msedcl.md) / [DISCOM](../portals/discom-generic.md) records.
8. Note interconnection / net-metering status.
9. Screenshot or record portal status + as-of time.

### D. PM Surya Ghar check

10. Open application by PR number ([PM Surya Ghar](../portals/pm-surya-ghar.md)).
11. Compare capacity, consumer details, and milestone status to RMS + DISCOM.
12. Update only authorized fields; otherwise log gap for reconciliation.

### E. Close the row

13. Set status: `Synced` | `Mismatch` | `Blocked`.
14. Link evidence (screenshot paths, ticket IDs).
15. If `Mismatch` / `Blocked`, create or update [incident report](../../templates/incident-report-template.md).

## Batch wrap-up

- [ ] All sites in scope have a sync-log row
- [ ] Mismatch queue prioritized (subsidy-critical first)
- [ ] Credentials / session logged out on shared machines
- [ ] Run summary sent to ops lead (counts: synced / mismatch / blocked / offline)

## Exit criteria

Run is complete when every in-scope site has a logged status and open issues have owners.
