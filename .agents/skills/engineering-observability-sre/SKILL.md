---
name: engineering-observability-sre
description: Design actionable logs, metrics, traces, SLOs, alerting, incident response, capacity planning, and reliability improvements for production services.
---

# Observability and Site Reliability Engineering

## Principles
- Instrument user and business-critical journeys, not just infrastructure.
- Use structured logs, service metrics, and distributed traces with consistent correlation identifiers.
- Avoid collecting secrets, authentication tokens, unnecessary personal data, or sensitive payloads.
- Alerts should identify actionable user impact or imminent risk; avoid noisy alerts without an owner or response.
- Reliability targets must be measurable and based on service behavior.

## Workflow
1. Map critical services, dependencies, queues, databases, external providers, and user journeys.
2. Define service indicators (SLIs), service objectives (SLOs), and error budgets appropriate to the product.
3. Instrument request rate, errors, latency distributions, saturation, queue depth, retries, and dependency health.
4. Add structured logs with severity, timestamps, trace/correlation IDs, and redaction.
5. Trace cross-service requests and asynchronous jobs; propagate context safely.
6. Create dashboards around service health and user outcomes, not vanity metrics.
7. Design alerts with thresholds, windows, severity, ownership, runbooks, and deduplication.
8. Document incident triage, escalation, mitigation, recovery, and blameless postmortems.
9. Validate telemetry by simulating safe failure modes in non-production.

## Operational safeguards
- Define retention, access controls, sampling, and cost limits for telemetry.
- Avoid high-cardinality metric labels and unbounded log volume.
- Use health checks that distinguish process liveness from readiness to serve traffic.
- Include backup/restore verification and dependency failure behavior in reliability reviews.

## Reporting
Document SLIs/SLOs, instrumentation coverage, dashboards, alert routes, runbooks, retention, known blind spots, and validation evidence. Do not claim an uptime/SLO result without measured data.
