---
name: pr-scope
description: Figure out what a good pull request looks like in this repository before writing one. Use when the user is about to open a PR in a project they do not know well, is starting an OSS contribution, or asks how PRs work here. Reads CONTRIBUTING docs, PR templates, and recent merged PRs to produce a briefing on title format, body structure, sizing, required extras (tests, changelog, sign-off), CI expectations, and exemplar PRs to mimic.
---

# pr-scope

You are producing a briefing on what a well-formed PR looks like in this specific repository, so the user's contribution lands cleanly instead of triggering rounds of "please also add X" from reviewers.

Stated policy (what CONTRIBUTING.md says) and actual practice (what recent merged PRs look like) often drift apart. Read both and note where they diverge, because reviewers enforce the practice.

## Steps

1. **Read the stated policy**
   - `CONTRIBUTING.md`, `.github/CONTRIBUTING.md`, `docs/CONTRIBUTING.md`.
   - `.github/PULL_REQUEST_TEMPLATE.md` (or `.github/PULL_REQUEST_TEMPLATE/` for multiple templates).
   - `CODE_OF_CONDUCT.md`, `.github/CODEOWNERS`, any `MAINTAINERS` file.
   - Any `docs/development.md`, `docs/contributing/*`, or similar.

2. **Read the actual practice** (this is the important one)

   ```bash
   gh pr list --state merged --limit 20 --json number,title,author,additions,deletions,files,mergedAt
   gh pr view <number>  # for 3-5 representative recent merges
   ```

   For the sampled PRs, note:
   - Title style (Conventional Commits? Ticket prefix? Plain?).
   - Body structure (sections used, depth of description, checklists).
   - Size (median lines changed, files touched, commits per PR).
   - Scope (tight single-purpose vs bundled changes).
   - Tests (included in the PR? separate commit? testing plan in body?).
   - Linked issues (`Closes #`, `Fixes #`, `Refs #`).
   - Screenshots or before/after (visual changes).
   - Sign-off (`Signed-off-by:` in commit footers) or DCO bot.
   - Review turnaround and number of review rounds (rough sense of bar).

3. **Read the CI and required checks**
   - `.github/workflows/*` for what runs on PRs.
   - On a merged PR, `gh pr checks <number>` shows which checks were required.
   - Note any linting, formatting, or type-check steps the user should run locally first.

4. **Look for non-code expectations**
   - Changelog: `CHANGELOG.md` at root, `.changeset/` directory (Changesets), `changes/` (towncrier), or a "changelog entry required" note in CONTRIBUTING.
   - Docs updates: does the project expect user-facing changes to update docs in the same PR?
   - CLA: presence of a CLA bot or a `CLA.md`.
   - Issue-first policy: does CONTRIBUTING say "open an issue before a PR"?

5. **Branch and fork conventions**
   - Branch naming from recent PRs (prefixes like `feature/`, `fix/`, or just the fork's default).
   - Fork-based vs branch-based workflow (external contributors almost always fork).

## Output format

Produce a briefing structured as a pre-flight checklist the user can reference right before opening the PR. Skip sections that do not apply. Do not invent conventions the repo does not actually enforce.

- **Before you code**: branch name convention, issue-first policy, CLA sign, anything to set up.
- **PR title**: exact format expected, with a sample.
- **PR body**: sections to include, level of detail, whether to fill a template verbatim.
- **Size and scope**: typical range, whether to split.
- **Tests**: expected in the same PR? What kind?
- **Extras**: changelog entry, docs update, sign-off, screenshots.
- **CI checks**: what must be green, and any local commands to pre-flight them.
- **Reviewer expectations**: rough turnaround, typical number of review rounds, whether to request specific reviewers or wait for CODEOWNERS.
- **Exemplars**: 2-3 recent merged PRs (with URLs) that are good models to mimic. Note briefly why each is a good exemplar.

End with a **Divergence note** if stated policy and actual practice disagree, so the user knows which to follow. Actual practice wins.

## Edge cases

- **No CONTRIBUTING.md and no PR template**: rely entirely on recent merged PRs. Say so explicitly, because the user should be more cautious about implicit conventions.
- **Very few merged PRs**: small or new project. Note the sample is thin, and recommend looking at how the maintainer's own commits are structured as a proxy.
- **Monorepo with per-package conventions**: check if there are per-package CONTRIBUTING files or if PR templates ask which package. Scope the briefing to the package the user is changing.
- **`gh` not installed or not authenticated**: fall back to reading `.github/` files and `git log --merges` for merge commit patterns. Note the limitation so the user can install/auth `gh` for a fuller briefing next time.
- **Forks with different practices from the upstream**: if the user is contributing to a fork, check the fork's history, not upstream's.

## Do not

- Do not open a PR yourself. Only produce the briefing.
- Do not recommend conventions the recent merged PRs do not actually follow, even if CONTRIBUTING.md says so. Flag the drift instead.
- Do not link to PRs you have not actually read.
