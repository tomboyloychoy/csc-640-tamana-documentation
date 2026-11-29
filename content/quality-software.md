---
title: "Building quality software"
description: "A starting point for defining, evaluating, and improving software quality."
---

## What does quality mean?

Quality software meets people's needs reliably and remains practical to change and operate. It is
not just software that works once, nor is it guaranteed by choosing a particular language or
framework. A team must understand the problem, decide which qualities matter, and check whether
the product actually meets its expectations.

For Tamana, a useful task manager should help people organize their work without losing their data
or exposing it to other users. Those needs lead to different quality attributes, each of which
requires its own evidence.

## Quality attributes

| Attribute | Why it matters | Example question for Tamana |
|---|---|---|
| Functional correctness | People depend on the product to perform the actions it promises. | Can a user create, complete, and delete a task? |
| Security and privacy | Users need protection against unauthorized access to their data. | Can one user access another user's task? |
| Reliability and data integrity | Errors or restarts should not silently lose or corrupt information. | Does a saved task remain available after a restart? |
| Usability and accessibility | People need to understand and use the product with their abilities and tools. | Can a user complete the main task flow using a keyboard? |
| Maintainability | Developers need to understand, verify, and safely change the software. | Can a teammate make a change and run the relevant checks? |

These attributes can compete. For example, stricter input checks can prevent invalid data but
also make a form harder to use if the error messages are unclear. A team should explain its
choices and check the effects on the people using and maintaining the product.

## Docker and environment consistency

A common source of defects is environment drift: a developer, CI runner, and production host
may use different Python versions, system libraries, or package versions. Docker can reduce this
risk by packaging the application, runtime, and dependencies in an image built from a
version-controlled Dockerfile. Containers started from the same image use the same packaged
software, making failures easier to reproduce and reducing "works on my machine" discrepancies.
This supports reliability, maintainability, and repeatable delivery; it does not by itself prove
functional correctness or security.

An image is not automatically reproducible just because a Dockerfile exists. Image tags can
change, and unpinned package downloads can resolve to different versions. Pin the base image by
digest and application dependencies to specific versions, control other build inputs, and make
build steps deterministic when reproducible builds are required. Review and update those pins
regularly to receive security fixes. Docker's guidance on
[reproducible builds](https://docs.docker.com/build/building/reproducible-builds/) and
[image best practices](https://docs.docker.com/build/building/best-practices/) explains these
tradeoffs.

For deployment, build and test an image in CI, then promote the **same image digest** to staging
and production instead of rebuilding separately or installing dependencies on each host. An image
digest identifies the image content; a mutable tag alone does not. Keep environment-specific
configuration outside the image and record the source revision, image digest, test results, and
deployment configuration for traceability. This follows the separation of
[build, release, and run](https://www.12factor.net/build-release-run).

Production containers also require operational controls:

- Review and update pinned images and dependencies regularly for security fixes. Scan images,
  use a minimal runtime image, and run as a non-root user where practical.
- Supply secrets through the deployment platform's secret management rather than embedding them
  in the image or source. For secrets needed during a build, use
  [build secret mounts](https://docs.docker.com/build/building/secrets/), not Dockerfile `ARG`
  or `ENV`.
- Place persistent data on appropriate storage. A container's writable layer is removed with the
  container; [Docker volumes](https://docs.docker.com/engine/storage/volumes/) can outlive it,
  but are not backups and a local volume is not automatically shared across hosts. Test backup,
  restore, and storage permissions.
- Monitor application health and logs, and test the configuration, network access, and resource
  limits of the target environment.

The image does not eliminate all environment differences: host kernel and CPU architecture,
runtime configuration, secrets, mounted data, network services, and resource limits can still
affect behavior. A container is not a substitute for tests, vulnerability management, backups,
or production monitoring.

### Example acceptance check

The following is an example of a check a team can apply to a containerized application, not a
recorded result:

1. Build an image in CI from a named source revision and record its image digest.
2. Run the existing application tests in a containerized test environment with the same pinned
   runtime and dependencies, and smoke-test the built application image.
3. Start that same image digest on two supported, clean hosts with the same non-secret
   configuration. Verify that both expose the application and pass the same representative
   user scenario.
4. Record the image digest, host architectures, configuration, commands, and results. A pass is
   evidence for these hosts and scenarios, not a guarantee of identical behavior everywhere.

## Turn a quality goal into a check

An ambition such as "the app is secure" is too broad to verify in one test. Instead, choose a
specific behavior and its conditions:

1. **Need:** A user's tasks should not be changed by another user.
2. **Criterion:** If user B attempts to update user A's task, the API returns `404` and A's
   task remains unchanged.
3. **Verification:** Create the users and task in an isolated test database, attempt the update
   as B, and check both the response and A's stored task.
4. **Conclusion:** A passing check provides evidence for that scenario, not proof that all
   authorization or security risks have been eliminated.

The application's [acceptance criteria and recorded results](https://github.com/tomboyloychoy/csc-640-task-management-app/blob/main/tests/acceptance.md)
provide this example and other checks. Record the version, conditions, result, and limitations
when reporting evidence; distinguish a planned check from one that has actually been run.

## A practical cycle for a team

1. **Understand the need:** Identify the users, their goals, and the consequences of failure.
2. **Define criteria:** Agree on observable behavior, boundaries, and quality expectations.
3. **Design and implement:** Choose a solution, explain its tradeoffs, and keep responsibilities
   understandable.
4. **Verify:** Use appropriate tests, reviews, and user evaluation; investigate failures.
5. **Learn and improve:** Review evidence and feedback, update the product and documentation,
   and repeat as needs change.

No single test or practice proves overall quality. Use the [Tamana project guide]({{< relref "/" >}})
for the application context and reference material, and consult the
[application repository](https://github.com/tomboyloychoy/csc-640-task-management-app) for its
current implementation and verification records.
