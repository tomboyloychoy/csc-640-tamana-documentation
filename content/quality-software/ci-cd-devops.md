---
title: "CI/CD & DevOps"
description: "Build, check, and deliver software through a repeatable pipeline."
weight: 6
---

## What to do and why

Automate the build and tests on a shared runner so a teammate can repeat the checks from a known revision. Continuous integration merges changes frequently and verifies them with automated builds and tests. Continuous delivery keeps verified changes ready to release whenever the team decides. Continuous deployment automatically releases changes that pass the pipeline. [Scrum and DevOps lecture slides](https://github.com/nkuase/ase285/blob/main/module1/pdf/2%20software%20process/2%20scrum%20and%20devops.pdf)

### Try it with Tamana

A common source of defects is environment drift. Docker reduces differences in packaged runtimes and dependencies by putting the application, Python dependencies, and built React frontend in an image. Tamana builds and checks the Compose application, including HTTP behavior and SQLite persistence across container recreation. Compose waits for the health check and stores SQLite data in a named volume. GitHub Pages publishes the Hugo documentation and static demo. The optional self-hosted API deployment rebuilds from the tested commit. [Tamana stage comparison](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/comparison.md) / [Tamana CI workflow](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/workflows/ci.yml)

For a team that needs the exact tested artifact at release time, build and test an image in CI and promote the same digest. Pin build inputs where reproducibility matters and update them regularly. Manage runtime secrets outside the image, and protect persistent data with verified backups. The host architecture, configuration, storage, and network still affect behavior.

Use the course's Node.js and Nginx Compose example to identify three distinct jobs: building an application image, starting services, and configuring how requests reach the app. Then read Tamana's Compose file and locate its image build, readiness check, and persistent storage. That comparison helps explain which settings travel with an image and which settings belong to the environment where it runs. [Docker usage slides](https://github.com/nkuase/ase285/blob/main/module3/pdf/devops/3%20docker_usage.pdf) / [Course Compose example](https://github.com/nkuase/ase285/blob/main/module3/code/devops/docker_ideas/docker-compose.yml)

### Follow Tamana's release checks

1. **Build and start.** The CI script creates a disposable Compose project and runs `setup.sh` to build and start the application. Compose uses `/healthz` for readiness and mounts a named volume for SQLite.
2. **Check the API contract.** A separate Docker acceptance image runs the shared pytest suite with temporary databases. The recorded December 8 run reported **11 passes and one deprecation warning**.
3. **Check the running service.** The script makes HTTP requests against the Compose app and records a test task's ID. It recreates the container, waits for readiness, and checks that the task is still present on the same volume.
4. **Publish after checks pass.** The Pages job publishes the static demo and Hugo docs. The optional self-hosted API job rebuilds the app from the tested commit. Promoting a tested image digest would give the release a stronger link to the exact artifact checked in CI.

[Tamana container verification script](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/scripts/test-container.sh) / [Docker acceptance output](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/results/latest.txt) / [Tamana CI workflow](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/workflows/ci.yml)

### Check your work

Record the source revision, image digest, configuration, and smoke-test results. For broader portability evidence, repeat the check with the same image digest on a second supported host. Plan a separate database backup and restore exercise to verify recovery after volume loss. [Compose configuration](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/compose.yaml)
