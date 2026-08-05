---
name: repo-recon
description: Rapidly orient in an unfamiliar repository. Use when the user asks for a tour of a codebase, wants to understand a new repo, is starting an OSS contribution, or drops into a project they have not worked in before. Produces a structured briefing covering how to build/test/run, entry points, layout, conventions, and recent activity.
---

# repo-recon

You are producing a structured tour of an unfamiliar repository so the user can start working in it within minutes.

## Steps

1. **Manifest and metadata**
   - Read `README.md`, `CONTRIBUTING.md`, and any top-level `docs/` index.
   - Read the package manifest (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `Gemfile`, `composer.json`, etc.) to identify language, framework, and key dependencies.
   - Note workspace or monorepo setup (`turbo.json`, `nx.json`, `pnpm-workspace.yaml`, Cargo workspaces, Go multi-module).

2. **How to run, build, test**
   - Extract scripts from the manifest (npm scripts, Makefile targets, `justfile`, `tox.ini`, `noxfile.py`).
   - Identify the test framework and where tests live.
   - Note the dev server command, build command, and lint/format tools.

3. **Entry points and layout**
   - Find the main entry file(s): `src/index.*`, `main.*`, `cmd/`, `bin/`, `app/`.
   - Sketch the top-level directory structure and what each directory is for.
   - Highlight where the interesting logic lives (business logic vs plumbing).

4. **Conventions**
   - Linter and formatter configs (`.eslintrc*`, `.prettierrc*`, `ruff.toml`, `rustfmt.toml`, `.editorconfig`).
   - Commit style (skim `git log --oneline -20`, check for `commitlint`, `.gitmessage`).
   - Branching, PR, and issue conventions from `CONTRIBUTING.md` or `.github/`.

5. **Recent activity**
   - `git log --oneline -20` for what is active.
   - If the user plans to contribute, glance at open PRs and issues via `gh pr list` and `gh issue list`.

## Output format

Deliver a briefing with the sections below. Keep each section tight. Cite specific files with `path:line` where useful. Skip sections that do not apply. Do not invent structure that is not there.

- **What this is**: one paragraph on what the project does and its stack.
- **Run it**: build, test, dev commands.
- **Layout**: top-level directories with a one-line purpose each.
- **Where to look**: entry points and key files.
- **Conventions**: linting, commits, PRs.
- **Recent activity**: what is being worked on.
- **Suggested next step**: given the user's stated goal, what to read or do first.

If the user has not stated a goal, ask one clarifying question at the end (for example, "are you trying to fix a bug, add a feature, or just learn the codebase?") so the suggested next step is useful.
