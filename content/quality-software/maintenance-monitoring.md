---
title: "Maintenance & Monitoring"
description: "Use operational evidence and a tracked backlog to improve the product."
weight: 10
---

## What to do and why

Start with health, error rate, and latency for a workflow users depend on. Add structured logs and request identifiers so the team can investigate a failure. Capture each bug with its impact, affected revision, and verification steps. Track technical debt with the consequence of leaving it open and the condition that would make fixing it worthwhile.

Apply the course's refactoring practice to a technical-debt item. For example, capture the current task-filter behavior with tests, extract duplicated filtering logic in a focused commit, and run the checks again. Use a separate change if the team also wants to alter how filtering works. This gives reviewers a clear expectation for the refactoring and a baseline for spotting regressions. [Introduction to Refactoring slides](https://github.com/nkuase/ase420/blob/main/module2/pdf/2.%20Refactoring/01%20Introduction%20to%20Refactoring.pdf)

### Try it with Tamana

Tamana uses `/healthz` to check application readiness. Its verification notes identify database restore, migration failure recovery, accessibility, and representative performance measurements as follow-up work. For example, record a backup-restore exercise as a separate task and verify that a restored database contains the expected tasks and owners. [Tamana Compose health check](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/compose.yaml) / [Tamana verification gaps](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/docs/content/quality/verification.md)

### Check your work

Define an expected workload and latency target before measuring performance. Give each issue an owner and an observable completion check. Revisit priorities after a release or an incident using what the team observed.
