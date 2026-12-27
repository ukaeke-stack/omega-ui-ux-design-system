---
name: mlops-model-engineering
description: Build reproducible machine-learning training, validation, deployment, monitoring, and retraining workflows with strict data and model governance.
---

# Machine Learning Engineering and MLOps

## Objective
Turn experiments into reproducible, monitored, rollback-capable production systems without weakening scientific validity.

## Lifecycle
1. Define target, unit of analysis, prediction horizon, decision context, and evaluation metrics.
2. Audit labels, features, timestamps, missingness, duplicates, leakage risks, selection bias, and provenance before training.
3. Create deployment-faithful chronological splits. Keep preprocessing, feature selection, calibration, and threshold tuning inside training folds.
4. Establish simple baselines before complex models.
5. Track code commit, dataset snapshot, feature definitions, model/library versions, seeds, hyperparameters, environment, and evaluation outputs.
6. Use reproducible pipelines and immutable artifacts. Register only models passing documented gates.
7. Evaluate discrimination and decision quality separately: calibration, ranking, proper scoring rules, subgroup performance, stability, uncertainty, and operational cost.
8. Validate on untouched out-of-time data. Do not repeatedly tune against the final test set.
9. Deploy gradually with shadow, canary, or champion/challenger routing. Keep rollback and compatibility plans.
10. Monitor input drift, data quality, prediction distribution, calibration, delayed labels, segment performance, latency, and failures.
11. Retrain only under documented triggers and rerun full validation. Preserve prior artifacts and results.

## Feature and label governance
- Features must be available at the actual prediction cutoff.
- Distinguish label availability time from event completion time.
- Prevent leakage through post-event data, future aggregates, duplicate entities, and overlapping windows.
- Record feature lineage, units, null handling, and point-in-time semantics.
- Preserve the label version used in each evaluation when labels can be revised.

## Production controls
Use model signatures, schema validation, bounded inference resources, safe fallbacks, health checks, access control, artifact integrity checks, and explicit rollback. Monitor performance and fairness where relevant.

## Deliverables
Provide model card, dataset/feature lineage, experiment record, split methodology, baseline comparison, calibration and uncertainty analysis, release evidence, deployment/rollback plan, and monitoring thresholds. A successful training job alone does not prove usefulness.
