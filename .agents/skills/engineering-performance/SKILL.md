---
name: engineering-performance
description: Diagnose and improve frontend, API, database, background-job, and mobile performance using reproducible measurements and controlled before/after experiments.
---

# Performance Engineering

## Non-negotiable method
- Measure before optimizing. Establish a reproducible baseline under a documented environment and representative workload.
- Identify the bottleneck from traces, profiles, query plans, waterfalls, or resource metrics; do not optimize by intuition.
- Change one meaningful variable at a time. Compare under equivalent conditions and retain changes only when measurements and correctness support them.
- Protect reliability, accessibility, and data correctness. Faster incorrect behavior is a regression.
- Report measurement variance and avoid unsupported universal claims.

## Workflow
1. Define the objective and metric: p50/p95/p99 latency, throughput, error rate, LCP/INP/CLS, memory, CPU, or query duration.
2. Record environment, dataset size, concurrency, cache state, device/network profile, and measurement method.
3. Reproduce the issue and collect a baseline with suitable profilers or tracing.
4. Locate the dominant cost: rendering, JavaScript, network, serialization, database, lock contention, queue delay, or external dependency.
5. Form a testable hypothesis and implement the smallest targeted change.
6. Re-run the same workload, compare distributions, check errors/resource use, and test correctness.
7. Add a regression benchmark or budget only when stable and meaningful.
8. Document results, trade-offs, and follow-up work.

## Common checks
- Frontend: bundle size, code splitting, render churn, layout shifts, image sizing, caching, hydration, and third-party scripts.
- API/services: payload size, blocking I/O, concurrency, connection pools, caching, timeouts, and backpressure.
- Database: query plans, indexes, N+1 access, lock duration, transactions, pagination, and data growth.
- Background work: queue depth, retry storms, duplicate processing, scheduling delays, and memory leaks.
- Mobile: startup time, frame drops, memory pressure, battery/network use, and low-end device behavior.

Never introduce caching without defining invalidation and consistency. Never run load tests against production without explicit authorization and a controlled plan.
