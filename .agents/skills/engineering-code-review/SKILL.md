---
name: engineering-code-review
description: Conduct evidence-led code reviews of diffs and pull requests, focusing on correctness, regressions, security, data integrity, concurrency, maintainability, and test adequacy.
---

# Advanced Code Review

## Review contract
- Review the actual diff in context of surrounding code and project conventions. Understand intended behavior first.
- Prioritize actionable defects over style preferences. Do not report speculation as fact.
- Identify concrete bugs, security risks, regressions, data-loss risks, and missing tests. Cite exact files/lines or symbols.
- Do not silently modify the reviewed change. Separate findings from optional refactoring.
- Avoid duplicates and explain user-visible or operational consequences.

## Checklist
1. Correctness: business rules, edge cases, state transitions, null/empty handling, numeric precision, time zones, ordering, and invariants.
2. Data: schema compatibility, migrations, transactions, idempotency, uniqueness, consistency, rollback, and backfill safety.
3. Security: authorization, validation, injection, secret handling, tenant isolation, and trust assumptions.
4. Reliability: retries, timeouts, cancellation, partial failure, races, concurrency, cleanup, and observability.
5. Interfaces: API compatibility, event/schema contracts, error semantics, pagination, and backwards compatibility.
6. Performance: complexity, N+1 queries, unbounded work, memory growth, caching correctness, and hot paths.
7. Tests: assertions that expose the defect, realistic fixtures, negative cases, determinism, and migration coverage.
8. Operations: configuration defaults, feature flags, deployment ordering, monitoring, and rollback.

## Finding format
- [Severity] Short title — path:line
- Evidence: what the code does and why it is wrong.
- Impact: concrete failure or exposure.
- Recommendation: smallest safe correction.
- Confidence: high/medium, with uncertainty stated.

Only raise evidence-supported findings. If no material issue is found, state review scope, checks performed, and residual limitations; do not imply exhaustive verification.
