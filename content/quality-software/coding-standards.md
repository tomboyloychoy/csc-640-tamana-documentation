---
title: "Coding Standards"
description: "Write code and conventions a new teammate can follow."
weight: 3
---

## What to do and why

Agree on a small set of language-specific conventions for formatting, naming, file structure, and public interfaces. Use names from the product domain, put related behavior together, and reserve comments for intent or constraints that a reader cannot infer from the code.

## HW3 case study: One Todo app, three levels of abstraction

HW3 holds the product requirements constant. Each version adds and displays todos, toggles completion, deletes one item, and clears all completed items. That makes it possible to compare how the same behavior is expressed. JavaScript is already a high-level language with automatic memory management. In this comparison, it gives the developer direct control of the browser DOM. TypeScript adds static checking to JavaScript, and React adds declarative UI components. The submitted React version uses TypeScript. [HW3 requirements](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/HW3.md) / [Course Todo app slides](https://github.com/nkuase/csc640/blob/main/pdf/2%20High%20level%20languages%20-%20Todo%20app/todo-app.pdf)

### What each implementation buys

| Implementation | Quality lesson from the code | Cost |
|---|---|---|
| **JavaScript and the DOM** | A single `renderTodos()` function updates the list, counters, empty state, and button together. Each edit calls it after updating the array. This keeps visible state consistent through one rendering path. [JavaScript source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/javascript-todo/app.js) | The page runs directly in the browser with no build step. The developer owns DOM construction and must remember to render after a state change. |
| **TypeScript and the DOM** | The `Todo` interface gives `id`, `text`, and `completed` explicit types. Under the strict configuration, passing a string ID to `toggleTodo(id: number)` would be caught at compile time. The typed `getElement` helper also checks the actual element at runtime. [TypeScript source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/typescript-todo/app.ts) / [Compiler configuration](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/typescript-todo/tsconfig.json) | Add a compiler step and maintain types. The code still updates the DOM directly and validates user input at runtime. |
| **React with TypeScript** | `App` owns the task array, `TodoForm` handles input, and `TodoList` and `TodoItem` display tasks and report actions through typed callbacks. Updating state with `setTodos` drives a render, and both counters derive from that state. The component boundaries give changes to input, rendering, and state a clear place to go. [React App](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/react-todo/src/App.tsx) / [TodoForm](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/react-todo/src/components/TodoForm.tsx) / [TodoItem](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/react-todo/src/components/TodoItem.tsx) | Node, React, and Vite add dependencies and a build step. Developers also need to understand which component owns state and how actions flow through props. [React build configuration](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/react-todo/package.json) |

### Follow one acceptance rule across the versions

For HW3 criterion **F5**, given an active task A, a completed task B, and an active task C, selecting **Clear Completed** should leave A and C in order and remove B. The JavaScript and TypeScript handlers apply `filter` and call `renderTodos()`. React applies the same filter inside a functional state update. The business rule stays the same while the responsibility for synchronizing the UI changes. [HW3 requirements](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/HW3.md) / [JavaScript source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/javascript-todo/app.js) / [TypeScript source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/typescript-todo/app.ts) / [React App](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/react-todo/src/App.tsx)

For this guide, we extracted the filter expressions at HW3 revision `a7096f5` and evaluated mixed, all-completed, all-active, and empty lists. **All 12 filter checks passed.** Active items retained their order and input arrays stayed unchanged. [HW3 self-assessment, rows 2-3, 3-3, and 4-4](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/HW3_rubric.md)

We also checked out the same revision in a fresh directory. The TypeScript and React apps both passed `npm ci` and `npm run build` with Node 22.16.0. All three apps passed the same functional flow in headless Chrome 158.0.8127.108: reject blank input, add and display tasks, delete a single task, complete and reopen a task, then complete it again and clear it. The active rows remained in order, the completed count returned to zero, and the Clear Completed button was disabled. This verifies the tested browser flow. Every version stores tasks in memory, and broader browser coverage and accessibility need separate checks. [HW3 build and run instructions](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/README.md)

### Lessons to use on a team

- **Choose the abstraction that addresses the change you expect.** Direct DOM code is a reasonable starting point when one small page has a straightforward workflow. Add static types when shared data and callbacks need clearer contracts. Use components when UI responsibilities can evolve independently.
- **Keep one owner for mutable state.** In the React example, `App` owns which tasks are complete and the list renders the props it receives. Store the task data once and derive counters from it so counts stay in sync after an update.
- **Use types and behavioral tests together.** TypeScript can catch a string passed where a numeric ID is expected. Reversing the filter to `todo.completed` would still produce valid typed code, yet it would violate F5. A check with both active and completed tasks catches that mistake. [HW3 TypeScript source](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/typescript-todo/app.ts)
- **Keep the behavior stable during refactoring.** When a handler mixes validation, task changes, and rendering, extract a function only when its name can describe a coherent responsibility. Run the same acceptance check before and after the change. [Extract Method slides](https://github.com/nkuase/ase420/blob/main/module2/pdf/2.%20Refactoring/06%20Extract%20Method.pdf)

### Check your work

Have a teammate trace Clear Completed from the button to the state change and name the code responsible for updating the display. Then run the same browser scenario in all three implementations and record the revision, app, expected result, and observed result. See [Testing & Quality Assurance]({{< relref "testing-quality-assurance.md" >}}) for how to record evidence.
