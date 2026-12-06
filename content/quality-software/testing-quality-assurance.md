---
title: "Testing & Quality Assurance"
description: "Combine focused tests and acceptance checks to evaluate a change."
weight: 5
---

## What to do and why

Use a unit test for isolated behavior, an integration test for interactions such as an API writing to a database, and a functional test for an externally visible workflow. To practice TDD, write a failing test for the next behavior, make it pass with a focused change, then refactor while the test stays green. Coverage shows which code ran and can help identify gaps. Check whether assertions actually verify the risky behavior. [HW2 software testing questions](https://github.com/nkuase/ase420/blob/main/module1/questions/2.%20APIEC/Q7.%20Software_Testing.md) / [Testing slides](https://github.com/nkuase/ase420/blob/main/module1/pdf/2.%20APIEC/07.%20Software%20Testing.pdf)

### Compare checks in HW3

The [HW3 filter check]({{< relref "coding-standards.md#follow-one-acceptance-rule-across-the-versions" >}}) evaluates which tasks the Clear Completed rule keeps. A functional browser check would add two active tasks and one completed task, select Clear Completed, and verify that both active rows remain, the completed row is gone, the completed count is zero, and Clear Completed is disabled. Use the same expected behavior for all three implementations so the comparison measures a shared requirement. [HW3 feature criteria](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/HW3.md)

### Try it with Tamana

For a task update, use an integration check with an isolated database to verify both the response and the stored task. A browser check can confirm that a user sees the change in the workspace. Tamana recorded 11 passes against each stage with the shared acceptance suite on December 6, 2026. This supports preservation of the tested behavior across the two stages. [Acceptance criteria and recorded results](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)

### Check your work

Record the revision, command, environment, expected result, and observed result. Include a failure path and a state assertion. Identify a meaningful gap, such as keyboard accessibility or database restore, and specify the separate verification it needs.
