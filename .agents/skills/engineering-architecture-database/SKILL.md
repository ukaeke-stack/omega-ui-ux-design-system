---
name: engineering-architecture-database
description: Design and review application architecture, service boundaries, APIs, relational data models, migrations, persistence, and operational scalability.
---

# Architecture and Database Engineering

## Design principles
- Start from product requirements, quality attributes, constraints, and observed failure modes. Avoid architecture for hypothetical scale.
- Prefer the simplest design that preserves clear ownership, explicit contracts, testability, and safe evolution.
- Keep domain rules out of transport and persistence glue. Make dependencies and side effects visible.
- Choose technology based on operational fit, capability, cost, reliability, and portability.
- Document consequential trade-offs and rejected alternatives.

## Architecture workflow
1. Map components, entry points, data flows, external dependencies, and deployment boundaries.
2. Define functional requirements and quality attributes: availability, latency, consistency, security, privacy, recovery, and growth.
3. Identify domain boundaries and data ownership. Avoid duplicated sources of truth.
4. Specify API/event contracts, validation, versioning, error behavior, pagination, idempotency, and compatibility.
5. Define observability, failure isolation, retry/timeout policies, and disaster recovery.
6. Produce a small architecture decision record for material choices.
7. Validate with a thin end-to-end vertical slice before broad implementation.

## Database design
- Model entities, relationships, cardinality, lifecycle, ownership, and invariants before choosing columns.
- Use appropriate primary/foreign keys, unique/check constraints, and indexes based on real query patterns.
- Store timestamps in UTC with explicit semantics; distinguish event, ingestion, publication, and update time.
- Use transactions for multi-step invariants. Design idempotent writes and safe retries.
- Plan migrations as expand/migrate/contract when compatibility requires it. Make backfills restartable, observable, and bounded.
- Preserve provenance for imported/derived data; never silently overwrite conflicting source facts.
- Define retention, deletion, backup, restore, and access policies for sensitive data.
- Avoid storing secrets or unnecessary personal data in application tables.

## Scalability and operations
Measure bottlenecks before splitting services. Consider connection limits, queue capacity, hot partitions, pagination, caching consistency, rate limits, backups, restore tests, and graceful degradation. Include rollback and data-reconciliation plans for risky schema changes.
