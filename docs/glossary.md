# Glossary

Shared vocabulary for portal sync and RMS operations.

## Organizations & schemes

| Term | Meaning |
|------|---------|
| **DISCOM** | Distribution Company — state/UT utility that distributes electricity to end consumers |
| **MSEDCL** | Maharashtra State Electricity Distribution Company Limited |
| **PM Surya Ghar** | Central rooftop solar scheme (Muft Bijli Yojana) — national portal for applications, installation status, and subsidy processing |
| **MNRE** | Ministry of New and Renewable Energy — scheme policy owner |

## Systems & devices

| Term | Meaning |
|------|---------|
| **RMS** | Remote Monitoring System — cloud/dashboard view of inverter and plant performance |
| **Data logger** | Device that collects inverter/meter readings and pushes to RMS / cloud |
| **Inverter** | Converts DC from panels to AC; often the source of generation telemetry |
| **IoT connectivity** | SIM / Wi‑Fi / Ethernet path from logger/inverter to the monitoring platform |
| **Portal sync** | Process of aligning field/RMS records with government and DISCOM portal records |

## Identifiers (keep consistent across systems)

| Identifier | Typical use |
|------------|-------------|
| **Consumer number** | DISCOM billing / net-metering account |
| **Application / PR number** | PM Surya Ghar (or vendor) application reference |
| **Plant / site ID** | Internal RMS or vendor asset ID |
| **Device / logger serial** | Hardware identity for connectivity and warranty |
| **Inverter serial** | Maps generation data to the correct plant |
| **Meter number** | Bi-directional / net meter registered with DISCOM |

## Process terms

| Term | Meaning |
|------|---------|
| **Asset registration** | Creating or linking the plant on DISCOM / national portals |
| **Reconciliation** | Comparing RMS/field values with portal values and closing gaps |
| **Subsidy pipeline** | Path from verified installation/generation data to subsidy release |
| **Data mismatch** | Same logical plant has conflicting values across systems |
| **Sync run** | One documented pass of checklist + log for a site or batch |

## Status labels (recommended)

Use these consistently in sync logs:

- `Pending` — not yet attempted
- `In progress` — actively being synced
- `Synced` — portals match RMS / field source of truth
- `Mismatch` — difference found; needs reconciliation
- `Blocked` — waiting on third party, credentials, or field visit
- `Closed` — resolved and verified
