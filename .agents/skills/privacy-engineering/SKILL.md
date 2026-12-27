---
name: privacy-engineering
description: Apply privacy-by-design to application architecture, data collection, storage, sharing, retention, analytics, AI features, and deletion workflows.
---

# Privacy Engineering

## Objective
Minimize privacy risk throughout the data lifecycle. This workflow supports engineering review and does not replace qualified legal advice.

## Privacy review
1. Map data subjects, categories, sources, purposes, recipients, storage locations, transfers, and lifecycle stages.
2. Establish purpose and necessity for every field; remove data without a documented product need.
3. Classify data by sensitivity and impact, including credentials, precise location, health, financial, biometric, and other high-risk categories.
4. Determine lawful basis, notices, consent/opt-out, and jurisdiction-specific obligations with the responsible privacy/legal owner before launch.
5. Threat-model unauthorized access, inference, linkage, re-identification, insider misuse, accidental exposure, and model memorization.
6. Apply least privilege, tenant isolation, encryption, key rotation, access logging, and secure defaults.
7. Set retention schedules and automated expiry. Align backups and legal holds with documented deletion limitations.
8. Implement access, correction, export, objection, and deletion workflows where required; verify downstream processors and derived stores.
9. Review third-party SDKs, processors, subprocessors, telemetry, AI providers, and cross-border transfers before sharing data.
10. Test controls and document residual risk, owner, mitigation, and review date.

## AI and analytics safeguards
- Do not send personal/confidential data to models or services without approved purpose, provider terms, access controls, and retention review.
- Minimize prompt context and redact identifiers where feasible.
- Define retention and deletion for prompts, outputs, embeddings, logs, and fine-tuning datasets.
- Prevent cross-user memory/retrieval leakage; enforce per-user/tenant access filters before retrieval.
- Avoid collecting sensitive attributes for analytics without specific justification and approval.

## Engineering controls
Use data inventories, schema classification, field-level access where appropriate, secrets management, encryption, scoped service accounts, audit trails, secure deletion, and tested incident procedures. Never log tokens, passwords, payment data, or unnecessary raw personal records.

## Deliverables
Provide data-flow map, collection-purpose matrix, retention/deletion design, access model, processor inventory, threat assessment, test evidence, unresolved risks, and accountable approval owner. A checklist alone does not establish legal compliance.
