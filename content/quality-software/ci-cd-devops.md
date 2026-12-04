---
title: "CI/CD & DevOps"
description: "Build, check, and deliver software through a repeatable pipeline."
weight: 6
---

## What to do and why

Automate the build and tests on a shared runner so a teammate can repeat the checks from a known revision. Keep a distinction between continuous integration, keeping a verified release ready for delivery, and automatically deploying a passing change. [HW2 Scrum and DevOps questions](https://github.com/nkuase/ase285/blob/main/module1/questions/2%20software%20process/Q2.%20scrum%20and%20devops.md)

### Try it with Tamana

A common source of defects is environment drift. Docker reduces differences in packaged runtimes and dependencies by putting the application, Python dependencies, and built React frontend in an image. Tamana builds and checks the Compose application, including HTTP behavior and SQLite persistence across container recreation. Compose waits for the health check and stores SQLite data in a named volume. GitHub Pages publishes the Hugo documentation and static demo. The optional self-hosted API deployment rebuilds from the tested commit. [Tamana stage comparison](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/comparison.md) / [Tamana CI workflow](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/.github/workflows/ci.yml)

For a team that needs the exact tested artifact at release time, build and test an image in CI and promote the same digest. Pin build inputs where reproducibility matters and update them regularly. Manage runtime secrets outside the image, and protect persistent data with verified backups. The host architecture, configuration, storage, and network still affect behavior.

Use the course's Node.js and Nginx Compose example to identify three distinct jobs: building an application image, starting services, and configuring how requests reach the app. Then read Tamana's Compose file and locate its image build, readiness check, and persistent storage. That comparison helps explain which settings travel with an image and which settings belong to the environment where it runs. [Docker usage slides](https://github.com/nkuase/ase285/blob/main/module3/pdf/devops/3%20docker_usage.pdf) / [Course Compose example](https://github.com/nkuase/ase285/blob/main/module3/code/devops/docker_ideas/docker-compose.yml)

### Check your work

Record the source revision, image digest, configuration, and smoke-test results. Verify readiness on a clean host and rerun a representative task flow after recreating the container. For broader portability evidence, repeat the check with the same image digest on a second supported host. Tamana separately recorded 11 passing acceptance tests and one warning in an isolated acceptance image. The Compose checks exercise the running service and its volume. [Docker acceptance output](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/results/latest.txt) / [Compose configuration](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/compose.yaml)
