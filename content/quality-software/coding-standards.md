---
title: "Coding Standards"
description: "Write code and conventions a new teammate can follow."
weight: 3
---

## What to do and why

Agree on a small set of language-specific conventions for formatting, naming, file structure, and public interfaces. Use names from the product domain, put related behavior together, and reserve comments for intent or constraints that a reader cannot infer from the code.

### Try it with the HW3 Todo app

Follow Clear Completed through the JavaScript, TypeScript, and React with TypeScript implementations. In the first two, the code filters the array and updates the DOM. TypeScript gives task fields and functions explicit types. The React version updates state through `setTodos` and renders through components. All three still need a clear name for the action and a check that active tasks survive. [HW3 Todo app submission](https://github.com/tomboyloychoy/csc-640-hw3/blob/a7096f55dd0075f1ed661c1b72e0f314a9aa18be/README.md) / [Course Todo app slides](https://github.com/nkuase/csc640/blob/main/pdf/2%20High%20level%20languages%20-%20Todo%20app/todo-app.pdf)

Apply the course's Extract Method example when a long handler mixes validation, state changes, and rendering. Extract a block when you can give it a name that describes one responsibility. For the Todo app, check that the same active tasks remain after the change. Read the course's React example to see how it passes state and actions between components. [Extract Method slides](https://github.com/nkuase/ase420/blob/main/module2/pdf/2.%20Refactoring/06%20Extract%20Method.pdf) / [Course React Todo source](https://github.com/nkuase/csc640/blob/main/code/2%20High%20level%20languages%20-%20Todo%20app/3-todo-react/App.tsx)

### Check your work

Have a teammate locate the action, explain which data changes, and find the related check. Use the project's formatter or linter if configured. Review input handling separately from compile-time types.
