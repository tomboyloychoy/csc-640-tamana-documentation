# Building quality software

This repository contains a Hugo guide to building quality software. It uses the Tamana CSC 640
semester project as an example to explain and apply the concepts. Start with
[`content/quality-software/_index.md`](./content/quality-software/_index.md) for quality
attributes and a practical improvement cycle. The published guide links to ten chapters on
the practices teammates use to build, release, and maintain software.

## Preview the documentation

Install [Hugo Extended](https://gohugo.io/installation/) (the site uses version 0.145.0 in CI).
From the repository root, run:

```bash
hugo server -D
```

Open the local URL printed by Hugo in your browser. The preview includes drafts; stop it with
`Ctrl+C`. Run `hugo --minify` to build the site into `public/`. With Bash available, run
`bash run.sh build` to build and verify that the homepage, guide index, and each chapter exist.
GitHub Actions uses the same check before publishing the site.

## Tamana project evidence

See the application repository for the current setup and API guides, implementation, and
recorded acceptance results. [Tamana project](https://github.com/tomboyloychoy/csc-640-task-management-app)

## HW5 deliverables

- [Published Hugo report](https://tomboyloychoy.github.io/csc-640-tamana-documentation/)
- [Marp presentation source](presentation/quality-software.md) and [exported PDF](presentation/quality-software.pdf)
- [Submission rubric](HW5_rubric.md) and [repository revision history](https://github.com/tomboyloychoy/csc-640-tamana-documentation/commits/main/)

The [November 25 revision](https://github.com/tomboyloychoy/csc-640-tamana-documentation/commit/f2b3055)
reframed the site as a quality guide. The [November 28 revision](https://github.com/tomboyloychoy/csc-640-tamana-documentation/commit/70756ff)
added the Docker rationale. The [December 3 revision](https://github.com/tomboyloychoy/csc-640-tamana-documentation/commit/779eeed)
introduced the ten chapters, and the [December 5 revision](https://github.com/tomboyloychoy/csc-640-tamana-documentation/commit/2f74007)
added the HW3 comparison and completed the site cleanup.

## AI assistance disclosure

AI assistance through the **Copilot SDK in VS Code** and **OpenAI Codex** supported documentation
drafting and revisions. The project authors are responsible for reviewing and verifying the
submitted content.
