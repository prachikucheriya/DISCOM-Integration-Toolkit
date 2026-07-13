# Sample sync run

Filled example pack showing how to use the toolkit templates together.

> Fictional identifiers for training only — not real consumer or portal data.

## Scenario

Ops desk runs a morning portal sync for three Maharashtra rooftop sites. One syncs cleanly, one has a capacity mismatch affecting subsidy status, one is RMS-offline.

## Files in this folder

| File | Role |
|------|------|
| [README.md](README.md) | This overview |
| [sync-log.md](sync-log.md) | Completed sync log for the run |
| [incident-INC-20260713-01.md](incident-INC-20260713-01.md) | Mismatch case for Site B |
| [field-data-SITE-A104.md](field-data-SITE-A104.md) | Example field pack (Site A reference) |

## Run at a glance

| Run ID | `SYNC-20260713-01` |
|--------|-------------------|
| Operator | A. Sharma |
| Date | 2026-07-13 |
| Result | 1 Synced · 1 Mismatch · 1 Blocked (offline) |

## How to practice

1. Read [portal sync checklist](../../docs/workflows/portal-sync-checklist.md).
2. Compare blank [templates](../../templates/) to these filled files.
3. Walk Site B through [subsidy reconciliation](../../docs/workflows/subsidy-data-reconciliation.md).
