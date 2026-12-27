---
name: backup-disaster-recovery
description: Design, test, and operate backups, restoration, disaster recovery, and business continuity for databases, files, services, and critical workflows.
---

# Backup and Disaster Recovery

## Objective
Ensure critical data and services can be restored to a known-good state within explicitly agreed recovery objectives.

## Planning
1. Inventory systems, data stores, object storage, secrets/configuration, queues, scheduled jobs, DNS, dependencies, and external providers.
2. Classify criticality and define Recovery Time Objective (RTO) and Recovery Point Objective (RPO) with service owners.
3. Identify accidental deletion, corruption, credential compromise, ransomware, provider outage, region loss, and faulty deployment scenarios.
4. Choose appropriate backup methods: snapshots, point-in-time recovery, logical exports, object versioning, and configuration-as-code.
5. Encrypt backups, restrict access, separate backup credentials from production, and protect immutable/off-site copies where justified.
6. Define frequency, retention, geographic separation, consistency requirements, and backup verification.
7. Document restore dependencies and order, including secrets, identity, database, object storage, application, queues, and DNS.

## Implementation
- Automate backups and alert on missed, failed, incomplete, or unexpectedly small backups.
- Verify integrity with checksums, metadata checks, and periodic restore tests.
- Keep recovery credentials and procedures accessible during production identity-provider outages.
- Protect against deletion/overwrite by compromised production credentials.
- Ensure database and object-store backups are mutually consistent where references cross resources.
- Document provider limits, export formats, restore times, and costs.

## Recovery exercises
1. Restore in an isolated environment first.
2. Measure actual restore time and recovered data point; compare with RTO/RPO.
3. Validate row counts, constraints, object references, application startup, authentication, and critical user journeys.
4. Test partial recovery, full environment rebuild, credential rotation, and rollback from a bad migration.
5. Record gaps, owners, remediation dates, and retest outcomes.

## Incident operation
Use an incident lead, timeline, communication channel, evidence preservation, and explicit go/no-go checks. Avoid overwriting recoverable evidence. After recovery, reconcile outage-period writes and verify monitoring.

## Deliverables
Provide system inventory, RTO/RPO, backup matrix, retention/access policy, restore runbook, latest restore-test evidence, measured recovery times, and unresolved risks. A successful backup job does not prove restoration works.
