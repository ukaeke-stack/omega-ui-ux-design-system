---
name: llm-evaluation-testing
description: Build repeatable evaluations for LLM applications, agents, retrieval, prompts, and model changes, including factuality, safety, tool use, and regression testing.
---

# LLM Evaluation and Testing

## Objective
Replace anecdotal prompt testing with versioned, reproducible evidence about model and application behaviour.

## Evaluation workflow
1. Define intended capabilities, prohibited behaviours, user impact, and measurable acceptance criteria.
2. Build a representative dataset from real task patterns, edge cases, adversarial inputs, and production failures. Sanitize personal and confidential data.
3. Version prompts, system instructions, model/provider/version, sampling settings, retrieval corpus, tool schemas, and evaluator code.
4. Establish a baseline before changing components.
5. Evaluate dimensions separately: task success, factual correctness, groundedness, instruction following, tool selection, argument validity, safety, latency, and cost.
6. Prefer deterministic assertions. Use model graders only with calibrated rubrics, sampled human review, and disagreement tracking.
7. Run paired comparisons. Report sample size, uncertainty, segment-level results, and regressions.
8. Add confirmed production failures to a sanitized regression set.
9. Gate releases on critical safety and correctness thresholds; do not let aggregate scores hide severe failures.
10. Monitor live outcomes and drift; roll back or route traffic away when thresholds fail.

## Agent-specific tests
Test correct tool/account selection; schema-valid arguments; permission denial; prompt injection in pages/files/tool responses; fabricated completion/citations; duplicate side effects after retries; context overflow; stale/conflicting memory; unavailable tools; cancellation; and partial completion.

## Retrieval and RAG
Measure retrieval recall/precision, source coverage, freshness, attribution correctness, answer faithfulness, and abstention when evidence is insufficient. Test stale, contradictory, irrelevant, and malicious documents. Record corpus version and indexing settings.

## Reporting
Include dataset, model and prompt versions, environment, metric definitions, sample sizes, segment results, failure examples, cost/latency, baseline comparison, and release recommendation. Mark untested areas. An LLM-judge score is not objective ground truth.
