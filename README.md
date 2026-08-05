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

## What's in here

### Skills

- **repo-recon**: orient yourself in an unfamiliar repo. Produces a briefing covering how to build/test/run, entry points, layout, conventions, and recent activity.

### Agents

_(none yet)_

### Slash commands

_(none yet)_

### Hooks

_(none yet)_

## Uninstall

```bash
./install.sh --uninstall
```

Removes only the symlinks this repo created.
