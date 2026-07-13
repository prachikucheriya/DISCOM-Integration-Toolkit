# Workflow: Subsidy data reconciliation

**Use when:** Field / RMS data disagrees with PM Surya Ghar or DISCOM records in a way that affects subsidy or compliance.  
**Output:** Root cause, corrected system of record (where authorized), and closed or escalated [incident](../../templates/incident-report-template.md).

## When to trigger

- Subsidy desk or consumer reports delay / rejection
- Portal status stuck while RMS shows healthy generation
- Capacity, consumer number, or meter differs across systems
- Duplicate applications or wrong plant mapped to PR

## Principles

1. **Freeze conflicting edits** until source of truth is chosen per [portal sync overview](../architecture/portal-sync-overview.md).
2. Prefer **DISCOM bill** for consumer identity; **commissioning pack** for capacity/serials; **PM Surya Ghar** for scheme milestone status.
3. Every correction needs **evidence** (bill photo, serial photo, portal screenshot with date).

## Reconciliation steps

### 1. Open the case

| Field | Value |
|-------|-------|
| Incident ID | `INC-YYYYMMDD-##` |
| Plant / site ID | |
| Consumer number | |
| PR / application number | |
| Reported by | |
| Subsidy impact | ☐ Yes ☐ No ☐ Unknown |

### 2. Build a three-way compare

| Field | Field / docs | RMS | DISCOM | PM Surya Ghar | Match? |
|-------|--------------|-----|--------|---------------|--------|
| Consumer number | | | | | |
| Consumer name | | | | | |
| Capacity kW | | | | | |
| Meter number | | | | | |
| Inverter serial | | | | | |
| Commissioning date | | | | | |
| Portal / scheme status | — | — | | | |

Mark each row `OK` or `DIFF`.

### 3. Classify the mismatch

| Class | Example | Typical fix path |
|-------|---------|------------------|
| Identity error | Wrong consumer on PR | Correct portal mapping; escalate if locked |
| Capacity error | 3 kW vs 5 kW | Align to commissioning docs; update authorized portals |
| Timing lag | Field done, portal pending | Wait SLA or push DISCOM ticket; document as-of |
| Device mapping | Serial on wrong site | Fix RMS binding; re-sync |
| Missing evidence | Portal needs upload | Attach docs; recheck status |
| Process skip | Meter not linked | Complete DISCOM step first |

### 4. Remediate

1. Assign owner per system (field / RMS admin / portal operator / DISCOM desk).
2. Apply corrections in the correct order: **identity → DISCOM → PM Surya Ghar → RMS labels**.
3. Re-run the three-way compare.
4. Capture post-fix screenshots.

### 5. Close or escalate

**Close** when all subsidy-critical fields match and portal status progressed or has a documented external blocker.

**Escalate** when:

- Portal fields are locked without vendor rights
- DISCOM master data is wrong on their side
- Suspected duplicate subsidy / dual applications

Attach the incident report and notify ops lead.

## Exit criteria

Case closed with final status `Closed` or accepted `Blocked` with external ticket ID and next review date.
