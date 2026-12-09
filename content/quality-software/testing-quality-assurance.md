---
title: "Testing & Quality Assurance"
description: "Combine focused tests and acceptance checks to evaluate a change."
weight: 5
---

## What to do and why

Use a unit test for isolated behavior, an integration test for interactions such as an API writing to a database, and a functional test for an externally visible workflow. To practice TDD, write a failing test for the next behavior, make it pass with a focused change, then refactor while the test stays green. Coverage shows which code ran and can help identify gaps. Check whether assertions actually verify the risky behavior. [HW2 software testing questions](https://github.com/nkuase/ase420/blob/main/module1/questions/2.%20APIEC/Q7.%20Software_Testing.md) / [Testing slides](https://github.com/nkuase/ase420/blob/main/module1/pdf/2.%20APIEC/07.%20Software%20Testing.pdf)

### Compare checks in HW3

The [HW3 checks]({{< relref "coding-standards.md#follow-one-acceptance-rule-across-the-versions" >}}) exercise the Clear Completed rule at two levels. The isolated check evaluates which tasks the filter keeps. The functional check clicks the control in the browser and verifies the remaining rows, count, and disabled state. All three implementations use the same expected behavior so the comparison measures a shared requirement. [HW3 feature criteria](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/HW3.md)

## HW4 case study: Preserve behavior through a redesign

**Requirement.** A signed-in user can edit their own tasks. If user B tries to update a task owned by user A, the API must return `404`, omit A's task data from the response, and leave the stored task unchanged. Check both the response and the state by reading the task again as A. [Task update criteria](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)

| | HW4 Stage 1 | HW4 Stage 2 |
|---|---|---|
| How the change was built | FastAPI and SQLite with parameterized SQL, explicit row conversion, and application-level validation. | SQLAlchemy models and request-scoped sessions centralize database work. Pydantic schemas make data contracts explicit, and React separates the workspace from the API calls. |
| Tradeoff | Fewer framework layers, with more database and validation details managed in application code. | Shared models and schemas simplify changes across endpoints. The team also owns session lifetimes, schema updates, migrations, and a frontend build. |
| Recorded result | **11 passed, 0 failed** at revision `0285931`. | **11 passed, 0 failed** in the working tree based on revision `60363c1`. |

The December 6, 2026 results used the same `python -m pytest -q tests/test_acceptance.py` invocation on each stage with fresh pytest temporary databases. Reusing the assertions gives the team a stable check during the redesign. The result applies to the tested cases, including task ownership. Backup restoration, accessibility, and performance each need their own evidence. [Stage comparison](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/comparison.md) / [Results and revisions](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md#results-record)

### Check your work

Record the revision, command, environment, expected result, and observed result. Include a failure path and a state assertion. Identify a meaningful gap, such as keyboard accessibility or database restore, and specify the separate verification it needs.
