---
name: engineering-documentation
description: Create and maintain accurate developer documentation, API references, architecture decision records, onboarding guides, runbooks, and changelogs tied to actual implementation.
---

# Technical Documentation Engineering

## Quality rules
- Documentation must describe the current implementation, not intended or assumed behavior.
- Verify commands, paths, configuration names, API schemas, and examples against the repository.
- Clearly distinguish required configuration, optional settings, defaults, and environment-specific behavior.
- Never include secrets, real personal data, or fabricated outputs.
- Prefer concise task-oriented documentation with an owner or update trigger for high-risk operational guides.

## Workflow
1. Identify the reader and task: user guide, developer onboarding, API consumer, operator, or incident responder.
2. Inspect source code, schemas, tests, configuration, CI, and deployment definitions as primary evidence.
3. Structure content around prerequisites, steps, expected outcomes, troubleshooting, and rollback where relevant.
4. Document APIs with request/response schemas, authentication, authorization, errors, pagination, idempotency, and versioning.
5. Record material architecture decisions with context, options, decision, consequences, and date.
6. Keep setup instructions reproducible and verify commands in a clean or documented environment.
7. Link docs to code ownership, tests, releases, and source definitions where practical.
8. Review documentation changes alongside implementation changes; remove stale instructions.

## Required safeguards
- Mark examples as illustrative when not executable.
- Do not claim an integration, feature, or deployment exists without evidence.
- Explain destructive commands and their scope before presenting them.
- Document data semantics and timestamps precisely where correctness depends on them.

## Completion report
List files updated, source evidence checked, commands/examples verified, known omissions, and documentation maintenance triggers.
