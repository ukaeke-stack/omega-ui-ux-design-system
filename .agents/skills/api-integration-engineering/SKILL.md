---
name: api-integration-engineering
description: Build secure and maintainable integrations across APIs, OAuth, webhooks, external providers, and application connectors.
---

# API and Integration Engineering

## Objective
Integrate external systems with explicit contracts, least privilege, resilient failure handling, and verifiable side effects.

## Discovery and contract
1. Identify provider documentation, API version, account/tenant, data ownership, scopes, rate limits, quotas, pricing, retention, and terms.
2. Define supported use cases and exact read/write operations. Never assume an endpoint or permission exists.
3. Model requests and responses with typed schemas, validation, pagination, and explicit optional fields.
4. Pin API versions where possible and isolate provider-specific behaviour behind adapters.
5. Define timeouts, retryability, idempotency, error mapping, and observability before production use.

## Authentication and security
- Prefer OAuth authorization-code flows with PKCE for public clients and least-privilege scopes.
- Keep secrets and tokens server-side in a secret manager; never embed them in mobile apps, source control, logs, or browser bundles.
- Encrypt tokens at rest, rotate/revoke them, and handle expiry safely.
- Validate redirect URIs, state, issuer, audience, and token signature/claims as applicable.
- Enforce tenant boundaries and authorize every operation server-side.

## Reliability
- Respect rate limits and Retry-After. Use bounded exponential backoff with jitter for transient failures.
- Do not blindly retry non-idempotent writes. Use idempotency keys or reconcile state first.
- Handle pagination, partial responses, schema drift, duplicate webhook delivery, and out-of-order events.
- Verify webhook signatures, timestamps, replay windows, and event ownership; acknowledge quickly and process asynchronously.
- Maintain dead-letter handling and audited replay tools.

## Side-effect discipline
Separate preparation from submission. Preview consequential writes, obtain required authorization, verify resulting provider state, and report actual outcomes. HTTP acceptance is not proof of asynchronous completion.

## Testing and operations
Use provider sandboxes/mocks, contract tests, sanitized fixtures, rate-limit tests, expired-token tests, duplicate-event tests, and failure injection. Monitor latency, errors, quota use, auth failures, and provider changes.

## Deliverables
Document endpoint/scope matrix, data flow, schemas, auth lifecycle, rate-limit strategy, webhook verification, idempotency, error mapping, tests, and operational ownership.
