# LedgerLock

**Autonomous Enterprise Financial Reconciliation & ERP Clearing Engine**

## Problem statement

Finance teams still match invoices against bank transactions and ERP records largely by hand. Invoices arrive as PDFs in inconsistent layouts, vendor names and amounts rarely line up exactly, and exceptions pile up at month end. The result is slow close cycles, costly manual review, and real risk: duplicate payments, missed discrepancies, and fraud that slips through spreadsheets.

Fully automating this is also risky. An AI that clears a $50,000 payment without oversight is a liability, not a feature.

## Purpose

LedgerLock is an end-to-end pipeline that automates routine reconciliation while keeping humans in control of high-stakes decisions:

- **Ingest** invoices (PDF) and transaction data on a schedule, with full lineage.
- **Extract** structured, validated invoice fields from messy documents.
- **Reconcile** invoices against ledger and bank records, flagging mismatches.
- **Decide** with an AI agent that auto-clears low-risk matches and pauses for human approval above a $10,000 threshold.
- **Audit** every decision, so each cleared entry can be traced and explained.

## Planned stack

| Layer | Tools |
|---|---|
| Orchestration & warehouse | Apache Airflow 3, PostgreSQL 17, dbt |
| Document extraction | PyMuPDF, Pydantic v2 |
| Agent & human-in-the-loop | LangGraph (PostgresSaver checkpoints, interrupt-based approval) |
| Demo UI | Streamlit |

## Progress

- [x] Repo scaffold: MIT license, `.gitignore`, `.env.example`
- [x] Postgres 17 in Docker Compose, with separate `airflow` and `recon` databases
- [x] Airflow 3 scheduler and API server
- [ ] Raw invoice and transaction ingestion DAG
- [ ] dbt staging and reconciliation models
- [ ] PDF extraction with Pydantic validation
- [ ] LangGraph agent with human approval above $10k
- [ ] Streamlit demo

## Status

🚧 Early development. Built walking-skeleton first: a thin end-to-end slice, then each layer deepened.

## License

MIT