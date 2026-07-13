# Portal sync overview

End-to-end model for synchronizing rooftop solar IoT / RMS data with national and DISCOM portals.

## Goal

Ensure that **one physical plant** has consistent identity and performance records across:

1. Field devices (inverter, logger, meter)
2. Vendor RMS / monitoring dashboard
3. PM Surya Ghar national portal
4. State DISCOM portal (e.g. MSEDCL)

Accurate sync supports **subsidy processing**, **compliance reporting**, and **asset management**.

## High-level flow

```mermaid
flowchart LR
  subgraph field [Field]
    PV[PV array]
    INV[Inverter]
    DL[Data logger]
    MTR[Net meter]
  end

  subgraph vendor [Vendor / Ops]
    RMS[RMS dashboard]
    OPS[Support / sync desk]
  end

  subgraph gov [Portals]
    PSG[PM Surya Ghar]
    DISCOM[DISCOM / MSEDCL]
  end

  PV --> INV --> DL --> RMS
  MTR -.-> DISCOM
  RMS --> OPS
  OPS -->|asset + generation sync| PSG
  OPS -->|registration + meter linkage| DISCOM
  PSG <-->|status / subsidy| DISCOM
```

## Sync stages

| Stage | Primary systems | Outcome |
|-------|-----------------|---------|
| **1. Commission** | Field + RMS | Devices online; site ID created |
| **2. Register** | DISCOM + PM Surya Ghar | Consumer / application / plant linked |
| **3. Validate** | All | Identifiers and capacity match |
| **4. Sync** | RMS → portals | Telemetry / status updated per schedule |
| **5. Reconcile** | All | Mismatches logged and closed |
| **6. Report** | Portals | Subsidy / compliance evidence ready |

## Sources of truth (by data type)

| Data type | Prefer as source of truth | Notes |
|-----------|---------------------------|-------|
| Consumer / meter numbers | DISCOM bill / portal | Do not invent; copy from official docs |
| Application / scheme status | PM Surya Ghar | Drive subsidy milestones from portal status |
| Live generation / uptime | RMS (when device online) | Portal may lag; document as-of timestamps |
| Nameplate capacity (kW) | Commissioning docs / invoice | Reconcile if portal differs |
| Site address / consumer name | DISCOM / KYC docs | Match spelling carefully |

## Typical sync cadence

| Cadence | Activity |
|---------|----------|
| Daily | Connectivity health; failed uploads; open mismatch queue |
| After commissioning | Full asset registration checklist |
| Weekly / fortnightly | Batch portal status refresh for in-pipeline sites |
| On subsidy query | Targeted reconciliation for that consumer / PR |
| After firmware / SIM change | Re-verify IoT path and first successful data push |

## Failure domains

Most integration issues fall into one of:

1. **Connectivity** — SIM, APN, Wi‑Fi, firewall, logger offline
2. **Identity** — wrong consumer no., PR, or serial mapped to site
3. **Timing** — portal lag vs RMS real-time values
4. **Access** — expired portal credentials or role permissions
5. **Process** — step skipped (e.g. meter not linked before subsidy check)

See [Integration troubleshooting](../workflows/integration-troubleshooting.md).

## Related workflows

- [Portal sync checklist](../workflows/portal-sync-checklist.md)
- [Asset registration](../workflows/asset-registration.md)
- [Subsidy data reconciliation](../workflows/subsidy-data-reconciliation.md)
