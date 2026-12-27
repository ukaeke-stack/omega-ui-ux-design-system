---
name: engineering-security
description: Review threat models, authentication, authorization, input handling, secrets, dependencies, APIs, data protection, and deployment configuration.
---

# Application Security Engineering

## Operating rules
- Map the stack, trust boundaries, sensitive data flows, deployment model, dependencies, and existing controls.
- Use least privilege and defense in depth. Validate at trust boundaries; authorize every sensitive operation server-side.
- Treat external input, uploads, webhooks, browser content, model output, and connector responses as untrusted.
- Never reveal, commit, or transmit secrets. Do not test third-party systems without authorization.
- Findings must include evidence, affected component, realistic impact, exploit preconditions, severity rationale, and remediation.
- Do not claim a clean security posture from a partial scan.

## Review sequence
1. Threat model assets, actors, entry points, trust boundaries, abuse cases, and high-impact operations.
2. Inspect authentication, session lifecycle, MFA where applicable, password reset, recovery, and token storage.
3. Verify object/function authorization, tenant isolation, role boundaries, and default-deny behavior.
4. Review validation, output encoding, injection, file handling, SSRF, path traversal, and deserialization.
5. Review CSRF/CORS, cookies, headers, TLS assumptions, rate limits, and webhook signature/replay protection.
6. Check secret management, logs, errors, encryption, backups, retention, and data minimization.
7. Inspect dependency manifests, known vulnerabilities, provenance, CI permissions, build scripts, and deployment configuration.
8. Add regression tests for confirmed findings and verify fixes in isolation.
9. Report unresolved risks and compensating controls.

## Severity
- Critical: practical compromise of broad system control, highly sensitive data, or major irreversible operations.
- High: meaningful unauthorized access, privilege escalation, or sensitive-data exposure.
- Medium: constrained exploitability or material defense gap.
- Low: limited impact or hardening issue.
Explain assumptions; do not inflate severity.

## Safe tooling
Prefer repository-native static analysis, dependency audits, secret scanning, and isolated test environments. Read scanner documentation before adding tools. Avoid destructive fuzzing, live credential testing, or uncontrolled network scans.
