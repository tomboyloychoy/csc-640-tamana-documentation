---
title: "Building quality software"
description: "An onboarding guide for teammates who build, review, release, and maintain software."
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

## A practical cycle for a team

1. **Understand the need:** Identify the users, their goals, and the consequences of failure.
2. **Define criteria:** Agree on observable behavior, boundaries, and quality expectations.
3. **Design and implement:** Choose a solution, explain its tradeoffs, and keep responsibilities
   understandable.
4. **Verify:** Use appropriate tests, reviews, and user evaluation; investigate failures.
5. **Learn and improve:** Review evidence and feedback, update the product and documentation,
   and repeat as needs change.
