---
title: "API reference"
description: "The ten implemented Stage 1 endpoints, authentication rules, inputs, and responses."
---

The local FastAPI application implements all ten Stage 1 endpoints. Task and profile data is scoped to the authenticated user; the administrator endpoint requires an administrator token. This API is served by the local Python application, not by the static GitHub Pages demo.

## Base URL and authentication

The local base URL is `http://127.0.0.1:8000`. Register and log in using a username and password. Login returns a bearer token; send it with protected requests:

```http
Authorization: Bearer <access_token>
```

Regular user routes require a valid user token. `/api/admin/users` requires an administrator token. Provision a local administrator with `TAMANA_ADMIN_USERNAME` and `TAMANA_ADMIN_PASSWORD` in the ignored `.env` file; see [setup instructions]({{< relref "setup" >}}). Do not use development defaults in a deployed environment.

## Endpoint list

| # | Method | Path | Access | Success |
|---|---|---|---|---|
| 1 | `GET` | `/api/tasks` | User | `200` — current user's tasks |
| 2 | `POST` | `/api/tasks` | User | `201` — created task |
| 3 | `PUT` | `/api/tasks/{task_id}` | User; task must be owned by caller | `200` — updated task |
| 4 | `DELETE` | `/api/tasks/{task_id}` | User; task must be owned by caller | `204` — empty response |
| 5 | `GET` | `/api/tags` | User | `200` — built-in and in-use custom tags |
| 6 | `POST` | `/api/auth/register` | Public | `201` — created profile |
| 7 | `POST` | `/api/auth/login` | Public | `200` — bearer token |
| 8 | `GET` | `/api/users/me` | User | `200` — current profile |
| 9 | `PATCH` | `/api/users/me` | User | `200` — updated profile |
| 10 | `GET` | `/api/admin/users` | Admin | `200` — user profiles |

## Tasks and tags

### `GET /api/tasks`

Returns an array of the authenticated user's tasks. Optional query parameters:

| Parameter | Values / behavior |
|---|---|
| `status_filter` | `all` (default), `active`, or `completed`; other values return `422` |
| `tag` | Case-insensitive exact tag filter |
| `q` | Searches task title and description |

### `POST /api/tasks`

Accepts a JSON object with a required `title` and optional `description`, `tag`, `due_date`, and `priority`. Defaults are an empty description, `Personal` tag, no due date, and `normal` priority. A task is created as incomplete and assigned to the authenticated user.

### `PUT /api/tasks/{task_id}`

Accepts the task fields `title`, `description`, `tag`, `due_date`, and `priority`, plus optional boolean `completed` (defaults to `false`). Omitted task fields use the same defaults as task creation, so this is a full update rather than a partial-field patch. Updates only a task owned by the caller. A missing or other user's task returns `404`.

### `DELETE /api/tasks/{task_id}`

Deletes a task owned by the caller. Success returns `204 No Content` with an empty body; a missing or other user's task returns `404`.

### `GET /api/tags`

Returns the built-in tags `School`, `Work`, `House`, `Personal`, and `Other`, plus custom tags currently used by the caller's tasks. A custom tag disappears when no task belonging to that user uses it.

Task titles must not be blank and are limited to 160 characters; descriptions to 1,000 characters; tags to 32 characters. Priorities are `low`, `normal`, or `high`. Due dates use `YYYY-MM-DD` or `null`. Invalid values return `422` with a JSON `detail`.

## Accounts and profiles

### `POST /api/auth/register`

Public JSON input: `username`, `password`, and optional `display_name` (defaults to the username). Usernames are 3–30 letters, numbers, or underscores and are case-insensitive. Passwords must be at least 8 characters. Display names must contain non-whitespace text and be no longer than 80 characters. Success returns `201` with the profile fields `id`, `username`, and `display_name`; duplicate usernames return `409`.

### `POST /api/auth/login`

Public JSON input: `username` and `password`. Success returns:

```json
{"access_token":"<signed-jwt>","token_type":"bearer"}
```

Invalid credentials return `401`; invalid input returns `422`.

### `GET /api/users/me`

Returns the authenticated user's `id`, `username`, and `display_name`.

### `PATCH /api/users/me`

Accepts `{"display_name":"New display name"}`. The value must be non-blank and at most 80 characters. Returns the updated profile.

### `GET /api/admin/users`

Returns profile fields for users ordered by ID. A valid regular-user token receives `403`; missing or invalid authentication receives `401`.

Password values and password hashes are not included in user responses. Accounts are stored in SQLite and passwords are bcrypt-hashed.

## Responses and further reference

| Status | Meaning |
|---|---|
| `200` | Request succeeded |
| `201` | Task or account created |
| `204` | Task deleted; response has no body |
| `401` | Missing/invalid token or invalid credentials |
| `403` | Authenticated user lacks administrator access |
| `404` | Task not found or not owned by caller |
| `409` | Username is already taken |
| `422` | Invalid or incomplete input |

Errors use a JSON object with a `detail` field. The local `/docs` page provides an informational OpenAPI reference; use an API client or the test suite to send requests. The application repository also maintains a detailed [API tutorial](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/docs/api-documentation.md), its [PDF export](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/docs/api-documentation.pdf), and the [acceptance contract](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md).
