---
name: engineering-data-pipelines
description: Design reliable data ingestion, transformation, validation, lineage, and delivery pipelines with reproducibility and data-quality controls.
---

# Data Engineering and Pipeline Reliability

## Objective
Move data from source to consumers without losing provenance, meaning, ordering, or evidence of quality.

## Pipeline workflow
1. Inventory sources, owners, access terms, schemas, cadence, retention, and permitted uses.
2. Define canonical entities and event semantics before ingestion. Preserve source identifiers and raw payloads where lawful and practical.
3. Separate raw, normalized, curated, and serving layers. Version transformations.
4. Capture source/provider, retrieval time, source event time, ingestion time, timezone, parser version, and transformation version.
5. Validate schema, required fields, uniqueness, referential integrity, ranges, units, null rates, freshness, and cross-field consistency.
6. Quarantine malformed records with reason codes; do not silently coerce or discard them.
7. Make jobs idempotent with stable keys, upserts, deduplication, and checkpoints. Handle late, duplicated, and out-of-order events.
8. Make backfills bounded, observable, and resumable. Compare expected and actual counts and key distributions.
9. Track lineage from source through transformations to published datasets and derived outputs.
10. Monitor freshness, volume, schema drift, failures, retries, cost, and quality.

## Time and analytical integrity
- Store instants in UTC with explicit source timezone and original timestamp text where relevant.
- Distinguish event, observation, publication, ingestion, and availability time.
- Never infer missing timestamps without marking estimates and excluding them from strict eligibility where required.
- For time-dependent modelling, enforce point-in-time joins and prevent future information entering historical features.
- Preserve revisions and corrections where auditability matters.

## Operational safeguards
Use least-privilege credentials, secret managers, encryption, bounded concurrency, rate-limit handling, dead-letter queues, and tested restore/replay procedures. Do not log credentials or unnecessary sensitive payloads.

## Deliverables
Provide source inventory, data contract, schema, lineage, quality rules, pipeline topology, retry/backfill strategy, monitoring, and measured validation. Report provenance and quality gaps prominently.
