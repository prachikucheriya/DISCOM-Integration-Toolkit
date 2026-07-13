# DISCOM Integration Toolkit

Documentation and workflow templates for **portal synchronization** across rooftop solar IoT / Remote Monitoring Systems (RMS), national schemes, and distribution company (DISCOM) portals.

## Purpose

Bridge field RMS data with:

- **PM Surya Ghar** — national rooftop solar portal (subsidy & compliance)
- **DISCOM portals** — state distribution company systems
- **MSEDCL** — Maharashtra State Electricity Distribution Co. Ltd. workflows

Use this toolkit when registering assets, syncing generation/device data, reconciling subsidy records, or troubleshooting portal mismatches.

## Who this is for

| Role | Use |
|------|-----|
| IoT / RMS Support Executive | Daily sync checklists and mismatch triage |
| Field / commissioning teams | Asset registration and data handoff |
| Operations leads | Runbooks, incident reports, audit trails |

## Quick start

1. Read [Portal sync overview](docs/architecture/portal-sync-overview.md)
2. Pick a workflow under [docs/workflows/](docs/workflows/)
3. Copy a blank form from [templates/](templates/) into your run folder
4. Use [examples/sample-sync-run/](examples/sample-sync-run/) as a filled reference

## Contents

```
Discom-project/
├── README.md
├── docs/
│   ├── README.md                         # Documentation index
│   ├── glossary.md                       # Terms & identifiers
│   ├── architecture/
│   │   └── portal-sync-overview.md       # End-to-end sync model
│   ├── portals/
│   │   ├── pm-surya-ghar.md
│   │   ├── msedcl.md
│   │   └── discom-generic.md
│   └── workflows/
│       ├── portal-sync-checklist.md
│       ├── asset-registration.md
│       ├── subsidy-data-reconciliation.md
│       └── integration-troubleshooting.md
├── templates/
│   ├── workflow-template.md
│   ├── sync-log-template.md
│   ├── incident-report-template.md
│   └── field-data-checklist.md
└── examples/
    └── sample-sync-run/                  # Completed example pack
```

## Related projects

- **Solar RMS dashboard** (`solor-project`) — monitoring UI companion (mock / concept)
- **Portfolio** — lists this toolkit under IoT / Integration

## Repository

Public GitHub: [prachikucheriya/DISCOM-Integration-Toolkit](https://github.com/prachikucheriya/DISCOM-Integration-Toolkit)

Linked from the portfolio **DISCOM Integration Toolkit** card as the project source.

## Status

Operational documentation toolkit — templates and runbooks for human-driven portal processes. Extend with scripts or connectors as APIs become available.
