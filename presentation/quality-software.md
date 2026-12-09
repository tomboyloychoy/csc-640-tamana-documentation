---
marp: true
theme: default
size: 16:9
paginate: true
title: Building Quality Software
author: Nga Phan
style: |
  section {
    background: #f7f8f4;
    color: #1d2b2a;
    font: 29px/1.45 "Segoe UI", Arial, sans-serif;
    padding: 58px 76px;
    border-top: 10px solid #176b58;
  }
  section.lead { background: #104c40; color: #f7f8f4; }
  section.lead h1, section.lead a { color: #e8f3ed; }
  h1, h2, strong, a { color: #104c40; }
  h1 { font-size: 54px; }
  h2 { font-size: 39px; }
  table { font-size: 23px; }
  th, td { padding: 10px 14px; }
  blockquote { color: #38534e; }
  small { font-size: 18px; }
---

<!-- _class: lead -->
<!-- _paginate: skip -->

# Building Quality Software

An onboarding guide for new teammates

Nga Phan · CSC 640

[Hugo report](https://tomboyloychoy.github.io/csc-640-tamana-documentation/)

---

## Define quality as observable behavior

| Attribute | Question a teammate can verify |
|---|---|
| Correctness | Can an owner create and update a task? |
| Security | Can someone else read or change it? |
| Reliability | Does the task survive container recreation? |
| Maintainability | Can a teammate change the feature and repeat the checks? |
| Usability | Can a user complete the task flow with a keyboard? |

**Start with the need. Agree on a check before changing the code.**

[HW2 requirements](https://github.com/nkuase/ase420/blob/main/module1/questions/2.%20APIEC/Q2.%20Requirements.md)

---

## HW3 · Same Todo rule, different abstractions

**Clear Completed** removes completed items and preserves the active ones.

| Approach | Benefit | Cost |
|---|---|---|
| JavaScript + DOM | Direct browser code with one render function | Explicit DOM synchronization |
| TypeScript + DOM | Typed task data and actions | Compiler step and type maintenance |
| React + TypeScript | Components render from state and props | Dependencies, build tooling, and state ownership decisions |

**Evidence:** 12 isolated filter checks passed. All three apps also passed the same F1-F5 browser flow in Chrome.

[HW3 source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/README.md) · [Course Todo slides](https://github.com/nkuase/csc640/blob/main/pdf/2%20High%20level%20languages%20-%20Todo%20app/todo-app.pdf)

---

## HW4 · Keep a check stable while the design changes

> When B tries to update A's task, return `404` and leave A's stored task unchanged.

- **Stage 1** used direct SQL and explicit validation.
- **Stage 2** used SQLAlchemy and Pydantic, with React for the UI. Shared schemas and models reduce scattered logic. Sessions, migrations, and the UI build add work.
- **Observed:** The shared suite passed **11 tests per stage** with fresh test databases. Use separate checks for recovery, accessibility, and load.

[Stage comparison](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/comparison.md) · [Acceptance criteria and results](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)

---

## Docker · Check the running release

1. Build and start the app with Compose, then wait for `/healthz`.
2. Run acceptance tests in a separate image with temporary databases. **11 passed, one warning.**
3. Test the running API over HTTP. Recreate the app container and verify that the existing task survives on the same volume.
4. Publish the static demo and guide after CI passes.

**Team takeaway:** Deploy a tested image by digest when you need the exact artifact that passed CI. Tamana's optional API job rebuilds from a tested revision.

[Container checks](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/scripts/test-container.sh) · [Recorded Docker results](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/results/latest.txt)

---

## Use this workflow on your next change

1. **Specify** a user need and a success or failure condition.
2. **Implement** the smallest reviewable change with a clear design boundary.
3. **Verify** the expected behavior and record the revision, setup, result, and limits.
4. **Release and learn** from health signals, user feedback, and any regression.

Use the [ten-chapter report](https://tomboyloychoy.github.io/csc-640-tamana-documentation/quality-software/) for examples and checks by topic.

AI assistance through Copilot and OpenAI Codex supported drafting and revision. Course material and project evidence are linked on the relevant slides.
