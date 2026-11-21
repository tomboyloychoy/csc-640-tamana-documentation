---
title: "Setup and local development"
description: "Configure and run the authenticated Stage 1 FastAPI and SQLite application."
---

## Requirements

- Python 3.10 or newer
- Git, to clone the application repository
- PowerShell on Windows (or an equivalent terminal on another platform)

The application source is maintained in the [Tamana task-management app repository](https://github.com/tomboyloychoy/csc-640-task-management-app).

## Create an environment and run the app

From the application repository root, run:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
# Replace the placeholder secret and optionally configure the admin account.
notepad .env
python -m uvicorn code.app.main:app --reload --env-file .env
```

Open [http://127.0.0.1:8000](http://127.0.0.1:8000). The SQLite database is created automatically at `data/tamana.db` when the app starts. Stop the development server with `Ctrl+C`.

If PowerShell prevents environment activation, either enable script execution for your user according to your organization's policy or run the commands using a shell that supports virtual-environment activation. The app can also be started with the environment's Python directly:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
# Replace the placeholder secret and optionally configure the admin account.
notepad .env
.\.venv\Scripts\python.exe -m uvicorn code.app.main:app --reload --env-file .env
```

## Run tests

Install the development dependencies and run the tests from the application repository root:

```powershell
python -m pip install -r requirements-dev.txt
python -m pytest -q
```

## Data and environment

The local API persists data in SQLite at `data/tamana.db`; keep local database files out of commits unless test evidence explicitly requires a fixture. The `.env.example` file lists settings for the JWT signing key, token lifetime, and optional administrator account. Set a strong private `TAMANA_SECRET_KEY` and, if provisioning an administrator, set both `TAMANA_ADMIN_USERNAME` and `TAMANA_ADMIN_PASSWORD` in `.env`. Never commit `.env` or use development fallback credentials outside local development.

The local app requires registration and login before accessing tasks. The GitHub Pages demo uses browser-local storage instead, so its data is separate from the API and is not synchronized with another browser or device.
