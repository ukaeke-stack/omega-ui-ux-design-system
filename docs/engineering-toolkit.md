# Reusable Engineering Toolkit

This repository is the central, version-controlled source for reusable agent skills. UI/UX Pro Max remains the design-system skill; the engineering and AI workflow skills below complement it.

## Installed skills

| Area | Skill directory | Purpose |
|---|---|---|
| QA and automated testing | `.agents/skills/engineering-qa/` | Risk-based testing across unit, API, browser, mobile, accessibility, and CI |
| Application security | `.agents/skills/engineering-security/` | Threat modelling, secure coding, dependency and deployment reviews |
| Advanced code review | `.agents/skills/engineering-code-review/` | Evidence-led diff review and actionable findings |
| Performance engineering | `.agents/skills/engineering-performance/` | Measurement-led profiling and optimization |
| Architecture and database engineering | `.agents/skills/engineering-architecture-database/` | System boundaries, API contracts, schemas, migrations, persistence |
| Accessibility engineering | `.agents/skills/engineering-accessibility/` | WCAG-informed accessibility audits and remediation |
| CI/CD and release engineering | `.agents/skills/engineering-cicd-release/` | Secure pipelines, build verification, release and rollback |
| Observability and SRE | `.agents/skills/engineering-observability-sre/` | Logs, metrics, traces, SLOs, alerting, incident response |
| Technical documentation | `.agents/skills/engineering-documentation/` | Accurate API docs, onboarding, ADRs, runbooks, changelogs |
| Mobile application engineering | `.agents/skills/engineering-mobile-development/` | Android/iOS lifecycle, offline behaviour, security, device QA |
| AI agent engineering | `.agents/skills/ai-agent-engineering/` | Bounded autonomy, orchestration, tool contracts, memory, auditability |
| LLM evaluation and testing | `.agents/skills/llm-evaluation-testing/` | Reproducible model, prompt, retrieval, and agent evaluations |
| Data engineering and pipelines | `.agents/skills/engineering-data-pipelines/` | Ingestion, validation, lineage, event-time integrity, backfills |
| ML engineering and MLOps | `.agents/skills/mlops-model-engineering/` | Reproducible training, leakage-safe validation, deployment, monitoring |
| API and integration engineering | `.agents/skills/api-integration-engineering/` | OAuth, API contracts, webhooks, retries, verified side effects |
| Product analytics | `.agents/skills/product-analytics/` | Event instrumentation, funnels, retention, cohorts, experiments |
| Privacy engineering | `.agents/skills/privacy-engineering/` | Data minimization, access, retention, deletion, AI privacy reviews |
| Backup and disaster recovery | `.agents/skills/backup-disaster-recovery/` | Backup integrity, restore testing, RTO/RPO, recovery runbooks |

## Usage policy

1. Read the relevant `SKILL.md` before starting work in a target repository.
2. Inspect the target project's stack and conventions; adapt guidance rather than imposing a new toolchain.
3. Install only project-relevant tooling. Skills are workflows/instructions, not proof that Playwright, scanners, profilers, or database tools are installed.
4. Keep actions within the target repository's authorization and safety boundaries. Use isolated test environments; do not run destructive or load tests against production.
5. Report commands, measured outcomes, evidence, and limitations. Never claim a check passed without running it.

## Upstream references and provenance

These are independently authored implementation guides in this repository, not copied vendor skill bundles. External projects are reference material; review their current license and terms before importing files or code.

- QA: https://github.com/petkrindlmann/qa-skills (MIT)
- Security: https://github.com/trailofbits/skills (CC BY-SA 4.0; attribution/share-alike obligations apply to adapted material)
- Code review: https://github.com/cbeeswax/code-review-skill
- Performance: https://github.com/open-southeners/web-performance-analysis-skill
- Web performance auditing: https://github.com/addyosmani/agent-skills

Before importing upstream content, verify its current license, compatibility, maintenance activity, dependencies, and security posture. Do not copy Trail of Bits content into this MIT-licensed repository without resolving the CC BY-SA 4.0 licensing implications. The skills authored here are original, generalized workflows; they do not reproduce upstream skill text.
