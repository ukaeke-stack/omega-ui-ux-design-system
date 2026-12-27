---
name: engineering-cicd-release
description: Design and maintain reliable CI pipelines, build verification, release automation, environment promotion, rollback, and software supply-chain controls.
---

# CI/CD and Release Engineering

## Operating rules
- Inspect existing workflows, branch protections, deployment environments, and release conventions before changing pipeline design.
- Prefer reproducible builds, pinned or constrained dependencies, least-privilege credentials, and explicit artifact provenance.
- Separate build, test, security checks, packaging, and deployment stages. Promote the same verified artifact between environments where feasible.
- Never expose secrets in logs or artifacts. Do not weaken checks to make a pipeline green.
- Production deployment, irreversible migrations, and user-visible release actions must respect the project's authorization policy.

## Pipeline workflow
1. Map triggers, branches, environments, secrets, permissions, artifacts, and deployment targets.
2. Define required quality gates: formatting/lint, type checks, unit/integration tests, build, dependency/security scans, and targeted end-to-end checks.
3. Use caching only when cache keys and invalidation are correct; avoid caches that hide stale build inputs.
4. Pin action versions and third-party dependencies to reviewed versions or immutable references where practical.
5. Scope workflow permissions to the minimum required. Protect deployment credentials and separate untrusted PR execution from privileged workflows.
6. Produce traceable artifacts with commit SHA, build metadata, and provenance.
7. Promote through staging/smoke checks before production where applicable.
8. Define deployment health checks, rollback triggers, migration compatibility, and recovery steps.
9. Verify workflow runs and report exact results, not just configuration changes.

## Reliability and security
- Handle retries idempotently and avoid duplicate releases.
- Use concurrency controls to prevent overlapping deployments.
- Avoid running untrusted code with write-capable tokens or production secrets.
- Keep logs useful but scrub secrets and personal data.
- Test rollback procedures in a safe environment; a documented rollback that has never been tested is an assumption.

## Completion report
Record workflow files changed, triggers, permissions, checks, artifact identifiers, run URLs/status, deployment effects, and unresolved risks.
