---
name: engineering-qa
description: Plan and execute risk-based software testing across unit, integration, API, browser, mobile, accessibility, visual regression, and CI workflows.
---

# Engineering QA

## Operating rules
- Inspect the repository's framework, scripts, conventions, CI, and runtime before choosing tools. Reuse the existing stack; do not add a second framework without a concrete gap.
- Derive tests from requirements, user journeys, boundaries, invariants, and failure modes. Prioritize high-impact paths and regression coverage.
- Never weaken, skip, delete, or quarantine a failing test merely to obtain a green run.
- Keep tests deterministic: control clocks, randomness, network responses, and external services where practical.
- Do not claim tests passed unless the exact command completed successfully. Report skipped tests and environmental blockers separately.

## Workflow
1. Map entry points, architecture, test scripts, CI checks, and fixtures.
2. Build a risk matrix covering critical journeys, data integrity, authentication, irreversible actions, concurrency, and compatibility.
3. Add tests at the right layer: unit for pure logic; integration for persistence and service contracts; API for validation and authorization; browser/mobile E2E for critical journeys; accessibility and visual checks for UI changes.
4. Include negative, boundary, empty, malformed, duplicate, timeout, retry, and permission-denied cases where relevant.
5. Run focused tests, then the relevant full suite and lint/type/build checks. Fix root causes.
6. Review test quality: meaningful assertions, isolated setup, stable selectors, and useful failure messages.
7. Record commands, outcomes, environment, limitations, and residual risks.

## Browser testing
- Prefer semantic role/label locators over brittle CSS/XPath selectors.
- Use explicit readiness conditions, not arbitrary sleeps.
- Capture traces, screenshots, and console/network errors on failure when supported.
- Test responsive layouts and keyboard-only flows for critical screens.
- Mock external calls unless an authorized staging smoke test is required.

## Safety
Use synthetic fixtures. Never expose secrets or personal data. Do not run destructive tests against production. Browser automation must not submit real purchases, wagers, messages, or account changes.

## Completion report
List changed tests, exact commands and pass/fail counts, build/type/lint outcomes, untested areas, and blockers.
