---
name: product-analytics
description: Instrument product usage and analyze activation, funnels, retention, cohorts, and experiments without compromising data quality or user privacy.
---

# Product Analytics

## Objective
Make product decisions from trustworthy behavioural evidence rather than vanity metrics or isolated anecdotes.

## Measurement design
1. Start from product goals and user outcomes. Define actionable metrics and owners.
2. Create an event taxonomy with stable names, descriptions, required properties, identity rules, and versioning.
3. Define exactly when each event fires and must not fire. Avoid duplicate events on rerenders, retries, or offline replay.
4. Distinguish anonymous, authenticated, account, device, and session identities. Document merge rules; avoid unsafe identity stitching.
5. Collect only necessary properties. Exclude credentials, sensitive free text, and unnecessary personal data.
6. Validate instrumentation in development and production with schema checks, sample review, and reconciliation against backend truth.
7. Build funnels, activation, retention, cohort, conversion, and adoption analyses with explicit denominators and time windows.
8. Segment meaningfully while checking sample size, selection effects, and survivorship bias.
9. Run experiments only with a hypothesis, primary metric, guardrails, randomization unit, sample-size rationale, and stopping rule.
10. Check data quality and metric definitions before interpreting changes.

## Analytical discipline
- Separate correlation from causation.
- Use mature cohorts for retention and disclose incomplete/right-censored data.
- Do not change metric definitions mid-series without marking or backfilling the break.
- Report absolute counts and rates, not percentages alone.
- Check instrumentation, acquisition mix, seasonality, and releases before attributing movement to a feature.
- Do not optimize a proxy metric at the expense of user outcomes or safety.

## Privacy and governance
Set purpose, consent/legal basis where applicable, retention, access, deletion, and export rules with responsible owners. Aggregate or pseudonymize where appropriate; respect opt-outs and regional requirements.

## Deliverables
Provide metric dictionary, event schema, tracking plan, validation evidence, dashboard definitions, analysis caveats, experiment protocol, and privacy review status.
