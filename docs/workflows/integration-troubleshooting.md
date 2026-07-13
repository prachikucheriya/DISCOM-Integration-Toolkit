# Workflow: Integration troubleshooting

**Use when:** Portal sync fails, RMS shows stale/offline data, or integration steps error during registration / subsidy flows.  
**Output:** Diagnosed failure domain, fix or workaround, and [incident report](../../templates/incident-report-template.md) if not resolved in-session.

## Triage order

Work top-down — do not edit portal master data until identity and connectivity are cleared.

```text
1. Identity   → correct plant / consumer / PR?
2. Connectivity → device online, data arriving in RMS?
3. Access     → portal login / role / session valid?
4. Process    → required DISCOM / scheme step completed?
5. Data       → field values vs portal values?
6. Escalate   → vendor NOC / DISCOM / scheme helpdesk
```

## Decision guide

### 1. Identity

| Check | Pass looks like | If fail |
|-------|-----------------|---------|
| Plant ID in tracker | Unique, matches RMS | Stop; resolve duplicate / wrong site |
| Consumer number | Matches bill | Correct tracker; do not sync wrong account |
| PR number | Opens correct application | Recheck paperwork |

### 2. Connectivity (IoT / RMS)

| Symptom | Checks | Actions |
|---------|--------|---------|
| Logger offline | SIM balance/APN, antenna, power, inverter COM | Field visit or remote SIM/APN fix |
| Online but no generation | Inverter fault, CT, midnight clock, zero irradiance | Device troubleshooting; note separately from portal sync |
| Delayed data | Poll interval, portal lag vs RMS | Document as-of; avoid “false mismatch” |
| Wrong site receiving data | Serial / device binding | Rebind in RMS; purge bad mapping |

### 3. Access

- [ ] Password / OTP / session not expired
- [ ] Role can view the target application / consumer
- [ ] Not blocked by concurrent login / captive portal
- [ ] Shared vault credentials rotated if lockout occurred

### 4. Process / portal

| Symptom | Likely gap | Next workflow |
|---------|------------|---------------|
| Scheme status stuck | DISCOM meter / interconnection incomplete | [MSEDCL](../portals/msedcl.md) / DISCOM checklist |
| Cannot update fields | Wrong role or stage lock | Escalate with screenshots |
| Sync “done” but subsidy rejected | Hidden field mismatch | [Subsidy reconciliation](subsidy-data-reconciliation.md) |
| API / bulk upload error (if used) | Schema, auth, rate limit | Capture payload ID / error text; retry after fix — no exploit testing on production |

### 5. Data quality

Re-run a mini three-way compare (consumer, kW, meter, serials). Any `DIFF` → reconciliation workflow.

## Severity

| Level | Definition | Response |
|-------|------------|----------|
| S1 | Fleet-wide portal outage or mass wrong mapping | Page ops lead; halt batch edits |
| S2 | Subsidy-critical single site blocked | Same-day reconciliation |
| S3 | Single site offline / cosmetic mismatch | Next sync cycle + incident if > SLA |
| S4 | Documentation / training gap | Backlog |

## Evidence pack (always attach)

- RMS screenshot (status + last data time)
- Portal screenshot (status + date)
- Device serial / consumer bill if identity involved
- Timeline of changes already attempted

## Exit criteria

Issue resolved **or** incident filed with severity, owner, and next action date. Return successful sites to the [portal sync checklist](portal-sync-checklist.md) cadence.
