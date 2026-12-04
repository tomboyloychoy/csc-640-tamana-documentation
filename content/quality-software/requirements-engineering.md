---
title: "Requirements Engineering"
description: "Turn stakeholder needs into a bounded story and testable acceptance criteria."
weight: 1
---

## What to do and why

Interview the people who use and support the product. Ask what they are trying to finish, where the current process fails, and what they do when something goes wrong. Write down the scope, including which roles, workflows, and exceptions belong in the first release. Use a use-case diagram when it helps stakeholders see who interacts with the system and where its boundary lies. [HW2 requirements questions](https://github.com/nkuase/ase420/blob/main/module1/questions/2.%20APIEC/Q2.%20Requirements.md) / [Use-case diagram slides](https://github.com/nkuase/ase420/blob/main/module1/pdf/2.%20APIEC/06.%20Requirements%20and%20Use%20Case%20Diagrams.pdf)

Review one small slice with stakeholders before elaborating the entire backlog. For Tamana, walk through a successful owner edit and a rejected edit by another user. Use any disagreement about shared editing to clarify scope before expanding the design. This applies the course's lesson on getting feedback early when requirements can change. [Waterfall to Agile slides](https://github.com/nkuase/ase285/blob/main/module1/pdf/2%20software%20process/1%20waterfall%20to%20agile.pdf)

### Try it with Tamana

Write this example story "As a signed-in task owner, I want to update my task so I can keep my plan current." Scope the story to updating an existing task and protecting tasks owned by other users. Treat shared editing as a separate decision. A positive criterion is that the owner receives `200` and can retrieve the updated values. A boundary criterion is that another signed-in user receives `404` and the original task remains unchanged. [Tamana acceptance criteria](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)

### Check your work

Ask another teammate to identify the actor, the goal, and one scenario outside the agreed scope. They should be able to turn each criterion into a test with a clear setup, action, and expected outcome.
