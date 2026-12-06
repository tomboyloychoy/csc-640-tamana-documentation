---
title: "Software Architecture & Design"
description: "Choose boundaries and patterns that keep changes manageable."
weight: 2
---

## What to do and why

Start with the responsibilities the system must support. Draw how a request moves from the browser to the API and database, then mark where validation, authorization, and persistence happen. Give related behavior a clear home. Apply a pattern when it addresses a recurring change or dependency, and record where the extra abstraction would add cost. [HW2 SOLID questions](https://github.com/nkuase/ase420/blob/main/module1/questions/3.%20SOLID/Q1.%20SOLID_SRP_OCP.md) / [SOLID slides](https://github.com/nkuase/ase420/blob/main/module1/pdf/3.%20SOLID/1.%20SOLID%20-%20SO.pdf)

Use encapsulation to keep database session details behind a clear boundary. When a component needs a database session, passing it in makes that dependency visible and lets tests supply an isolated session. Keep the responsibility for opening and closing the session clear so callers can reason about its lifetime. [HW2 encapsulation and dependency injection questions](https://github.com/nkuase/ase420/blob/main/module1/questions/2.%20APIEC/Q4.%20Encapsulation_and_Dependency_Injection.md)

### Try it with Tamana

Trace a task update through the React workspace, FastAPI route, Pydantic schema, and SQLAlchemy session. React components divide UI responsibilities, while schemas and sessions give validation and database work explicit boundaries. Explain the cost too. A session introduces transaction lifecycle decisions, and a frontend build adds tooling. [Tamana stage comparison](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/comparison.md)

### Check your work

Identify which parts would change for a new editable field and which should stay stable. For scalability, describe an expected workload, then measure latency and errors under that load before proposing a storage or deployment change. A component split can improve maintainability even when capacity is still unmeasured.

For a smaller design comparison, trace how the [HW3 Todo case study]({{< relref "coding-standards.md#hw3-case-study-one-todo-app-three-levels-of-abstraction" >}}) moves UI synchronization from explicit DOM updates to React state and components while keeping the same requirements.
