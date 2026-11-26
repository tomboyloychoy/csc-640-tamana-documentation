---
title: "Building quality software"
description: "A starting point for defining, evaluating, and improving software quality."
---

## What does quality mean?

Quality software meets people's needs reliably and remains practical to change and operate. It is
not just software that works once, nor is it guaranteed by choosing a particular language or
framework. A team must understand the problem, decide which qualities matter, and check whether
the product actually meets its expectations.

For Tamana, a useful task manager should help people organize their work without losing their data
or exposing it to other users. Those needs lead to different quality attributes, each of which
requires its own evidence.

## Quality attributes

| Attribute | Why it matters | Example question for Tamana |
|---|---|---|
| Functional correctness | People depend on the product to perform the actions it promises. | Can a user create, complete, and delete a task? |
| Security and privacy | Users need protection against unauthorized access to their data. | Can one user access another user's task? |
| Reliability and data integrity | Errors or restarts should not silently lose or corrupt information. | Does a saved task remain available after a restart? |
| Usability and accessibility | People need to understand and use the product with their abilities and tools. | Can a user complete the main task flow using a keyboard? |
| Maintainability | Developers need to understand, verify, and safely change the software. | Can a teammate make a change and run the relevant checks? |

These attributes can compete. For example, stricter input checks can prevent invalid data but
also make a form harder to use if the error messages are unclear. A team should explain its
choices and check the effects on the people using and maintaining the product.

## Turn a quality goal into a check

An ambition such as "the app is secure" is too broad to verify in one test. Instead, choose a
specific behavior and its conditions:

1. **Need:** A user's tasks should not be changed by another user.
2. **Criterion:** If user B attempts to update user A's task, the API returns `404` and A's
   task remains unchanged.
3. **Verification:** Create the users and task in an isolated test database, attempt the update
   as B, and check both the response and A's stored task.
4. **Conclusion:** A passing check provides evidence for that scenario, not proof that all
   authorization or security risks have been eliminated.

The application's [acceptance criteria and recorded results](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)
provide this example and other checks. Record the version, conditions, result, and limitations
when reporting evidence; distinguish a planned check from one that has actually been run.

## A practical cycle for a team

1. **Understand the need:** Identify the users, their goals, and the consequences of failure.
2. **Define criteria:** Agree on observable behavior, boundaries, and quality expectations.
3. **Design and implement:** Choose a solution, explain its tradeoffs, and keep responsibilities
   understandable.
4. **Verify:** Use appropriate tests, reviews, and user evaluation; investigate failures.
5. **Learn and improve:** Review evidence and feedback, update the product and documentation,
   and repeat as needs change.

No single test or practice proves overall quality. Use the [Tamana project guide]({{< relref "/" >}})
for the application context and reference material, and consult the
[application repository](https://github.com/tomboyloychoy/csc-640-task-management-app) for its
current implementation and verification records.
