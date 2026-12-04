---
title: "Version Control"
description: "Make changes traceable from the requirement through the pull request."
weight: 4
---

## What to do and why

For routine work, start a short-lived branch from the current main branch. Make focused commits with messages that describe the change, such as `Preserve task ownership on update`. Open a pull request with the linked issue or criterion, a short summary, test evidence, and any deployment considerations. Review the diff and checks before merging. [Course Git slides](https://github.com/nkuase/ase285/blob/main/module2/pdf/git/1%20git_ideas.pdf)

### Try it with Tamana

The Stage 2 pull request is an example of a larger milestone entering main. For a single task-edit change, propose a narrower branch containing the behavior, its acceptance check, and any necessary API documentation. This makes its intent easier to review and gives the team a smaller change to investigate if a regression appears. [Tamana Stage 2 pull request](https://github.com/tomboyloychoy/csc-640-task-management-app/pull/5)

### Check your work

Open the diff as if you were the reviewer. Confirm that every file relates to the stated purpose and that the commits and pull request point to the evidence needed to verify the behavior.
