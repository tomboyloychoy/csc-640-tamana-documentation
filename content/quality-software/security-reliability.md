---
title: "Security & Reliability"
description: "Protect user data and make failure behavior predictable."
weight: 7
---

## What to do and why

Authenticate a request to identify its caller, then authorize the action against the relevant resource. Validate incoming data at the server boundary. Give clients consistent error responses and record enough context to diagnose a failure. Keep passwords, tokens, and sensitive payloads out of logs.

Use the course's confidentiality, integrity, and availability model to decide what to verify. In Tamana, task listing should keep other users' tasks confidential, a rejected update should preserve the original record, and readiness gives an initial signal about whether the service is available. Each property calls for different evidence. [Course security slides](https://github.com/nkuase/ase285/blob/main/module2/pdf/security/1%20security-integrity.pdf)

### Try it with Tamana

A request without valid credentials receives `401`. A signed-in user who tries to edit someone else's task receives `404`, and the owner's task remains unchanged. A signed-in non-admin who requests the admin user list receives `403`. These cases demonstrate different checks for identity, ownership, and role. [Tamana API acceptance criteria](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)

### Check your work

Exercise owner, other-user, and unauthenticated cases. Verify the stored data after a rejected write. Review error output and logs for useful context, such as a request identifier and status, and for accidental exposure of secrets.
