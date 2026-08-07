# claude-code-kit

Labi's collection of Claude Code skills, agents, slash commands, and hooks. Personal setup, shared in case any of it is useful to you.

## Install

Clone anywhere, then run the installer. It symlinks the contents into `~/.claude/` so edits in this repo are live immediately.

```bash
git clone https://github.com/Labi-Joy/claude-code-kit.git
cd claude-code-kit
./install.sh
```

The installer only touches `~/.claude/skills/`, `~/.claude/agents/`, `~/.claude/commands/`, and `~/.claude/hooks/`. Your `settings.json` is not modified.

## Skills

- **repo-recon**: orient yourself in an unfamiliar repo. Produces a briefing covering how to build/test/run, entry points, layout, conventions, and recent activity.
- **commit-mimic**: draft a commit message that matches the project's existing style. Samples recent git history, detects conventions (prefix style, casing, tense, body format, footers), and writes a message that fits both the staged changes and the project's tone.
- **pr-scope**: figure out what a good pull request looks like in a repo before opening one. Reads CONTRIBUTING docs, PR templates, and recent merged PRs to produce a pre-flight checklist covering title format, body structure, sizing, required extras, CI expectations, and exemplar PRs to mimic.

## Uninstall

```bash
./install.sh --uninstall
```

Removes only the symlinks this repo created.
