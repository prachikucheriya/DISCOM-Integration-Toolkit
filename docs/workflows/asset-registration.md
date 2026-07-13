# Workflow: Asset registration

**Use when:** Onboarding a new rooftop plant into RMS and linking it to DISCOM / PM Surya Ghar.  
**Output:** Registered plant with consistent identifiers across systems + completed [field data checklist](../../templates/field-data-checklist.md).

## Prerequisites

- [ ] Commissioning pack available (capacity, serials, photos, consumer bill)
- [ ] RMS admin / create rights
- [ ] DISCOM and PM Surya Ghar access (or clear handoff owners)
- [ ] Consumer number verified from electricity bill

## Procedure

### 1. Collect & validate field pack

Complete [field-data-checklist.md](../../templates/field-data-checklist.md).

Hard stops (do not register yet):

- Missing or illegible consumer number
- Inverter / logger serial not captured
- Capacity unclear (nameplate vs work order conflict unresolved)

### 2. Create RMS site

1. Create plant / site with internal naming convention.
2. Enter consumer number, address, capacity (kW), and device serials.
3. Bind logger / inverter; confirm first heartbeat or document offline plan.
4. Record **plant / site ID** in the tracker next to consumer + PR numbers.

### 3. DISCOM / MSEDCL linkage

1. Confirm service connection and meter details ([MSEDCL](../portals/msedcl.md) or [DISCOM generic](../portals/discom-generic.md)).
2. Complete vendor-side registration steps required for this DISCOM.
3. Store DISCOM application / ticket numbers.
4. Status target: identity + meter linked or clearly `Blocked` with owner.

### 4. PM Surya Ghar linkage

1. Locate or create application; capture **PR / application number**.
2. Align consumer name, address, capacity with DISCOM source of truth.
3. Attach or verify installation evidence per current portal rules.
4. Log portal status and as-of time.

### 5. Cross-system verification

| Check | RMS | DISCOM | PM Surya Ghar |
|-------|-----|--------|---------------|
| Consumer number | | | |
| Capacity (kW) | | | |
| Meter number | | | |
| Inverter / logger serial | | | |
| Address / name spelling | | | |

All critical rows must match or have an open mismatch ticket.

### 6. Handoff to operations

- [ ] Tracker updated (`Synced` or `Mismatch` / `Blocked`)
- [ ] Sync log entry created for registration day
- [ ] Field pack archived with plant ID in filename
- [ ] Monitoring ownership assigned (who watches first 72 hours)

## Exit criteria

Asset is **registered** when plant ID, consumer number, and PR number are linked in the tracker and no unresolved *identity* mismatches remain (connectivity issues may still be open under a separate incident).
