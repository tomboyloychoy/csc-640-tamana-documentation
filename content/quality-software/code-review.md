---
title: "Code Review"
description: "Use peer review and automated checks to verify a change before merge."
weight: 9
---

## What to do and why

Give reviewers a short description of what changed, the acceptance criterion, and evidence from the relevant tests. Ask them to check behavior, failure cases, and maintainability. Use a linter for team conventions and static analysis for issues that can be found without running the program. Configure required checks where the team wants automation to block a merge.

### Try it with Tamana

For task edits, ask the reviewer to trace the ownership check and inspect the test for a rejected update. Tamana's workflow includes Python syntax compilation, pytest, and container verification. Those checks automate part of the review and provide feedback while the change is being evaluated. [Tamana CI workflow](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/workflows/ci.yml)

### Check your work

A reviewer should be able to state which criterion the change satisfies and point to supporting evidence. Resolve feedback in the pull request and identify which automated checks are actually required before merge.
