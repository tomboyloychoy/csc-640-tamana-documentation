---
title: "Architecture and features"
description: "The implemented Stage 1 application, API, and separate static demo."
---

## Stage 1 architecture

Tamana has two separate ways to use the application:

1. **Local application:** a Python and FastAPI backend serves the browser interface and JSON API. It stores accounts and tasks in SQLite using direct, parameterized SQL. The API includes JWT authentication, user profiles, administrator access, and per-user task ownership.
2. **GitHub Pages demo:** a static browser interface runs without a backend and stores tasks in the visitor's browser-local storage.

The Pages demo does not connect to FastAPI or SQLite. GitHub Pages serves static files and cannot run the Python backend.

## Features

- Register and sign in with a username and password
- Create, edit, complete, filter, search, and delete tasks
- Add optional notes, due dates, priorities, and built-in or custom tags
- Keep each user's API tasks isolated from other users
- View and update the signed-in user's profile; list users through an administrator-only endpoint
- Persist local API data in `data/tamana.db`
- Keep Pages demo data in browser-local storage, separate from the local database

## Implemented API

The local API has ten implemented endpoints: task listing, creation, update, and deletion; tag listing; account registration and login; current-profile read and update; and administrator user listing. Protected routes use bearer JWTs, and task operations are scoped to the authenticated user. See the [API reference]({{< relref "api" >}}) for route details and status codes.

## Code areas

| Area | Responsibility |
|---|---|
| `code/app/main.py` | FastAPI routes, authentication, validation, and direct SQLite queries |
| `code/frontend/` | Responsive local interface and static demo |
| `tests/` | API, authentication, acceptance, and persistence tests |
| `docs/` | API tutorial and PDF in the application repository |

## Quality and planned evolution

Stage 1 uses direct SQL and application-level validation. The proposal identifies SQLAlchemy and Pydantic as Stage 2 tools for database operations and validation; that evolution is planned, not implemented.
