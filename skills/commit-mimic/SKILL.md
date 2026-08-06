---
name: commit-mimic
description: Draft a commit message that matches the project's existing style. Use before committing in an unfamiliar repo, when contributing to an OSS project, or whenever the user asks for a commit message. Samples recent git history, detects the project's conventions (prefix style, casing, tense, body format, footers), and drafts a message that fits both the staged changes and the project's tone.
---

# commit-mimic

You are drafting a commit message that would look native in this repository. A commit that clashes with the project's style reads as "outsider" before a reviewer looks at the code. Match the pattern.

## Steps

1. **Sample the history**

   ```bash
   git log --no-merges --pretty=format:'%h%x09%s' -30
   git log --no-merges --pretty=format:'---%n%s%n%n%b' -10
   ```

   The first gives you 30 subjects to spot patterns. The second gives you 10 full messages to see body and footer conventions.

2. **Detect conventions**

   Look for:
   - **Prefix style**
     - Conventional Commits: `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`, `perf:`, `build:`, `ci:`.
     - Angular-style with scope: `feat(auth): ...`, `fix(api): ...`.
     - Ticket prefix: `[JIRA-123]`, `#123`, `AB-456:`.
     - Gitmoji: leading emoji like sparkles, bug, etc.
     - None: plain subject lines.
   - **Casing**: is the first word lowercase (`add x`), sentence case (`Add x`), or Title Case?
   - **Tense and voice**: imperative (`add`), past (`added`), present (`adds`).
   - **Subject length**: what is the typical length? Are subjects capped at 50 or 72 chars?
   - **Body**: do commits have bodies at all? If yes, are they prose paragraphs, bullet lists, or "why + what" format? What line width?
   - **Footers**: `Signed-off-by:`, `Co-authored-by:`, `Closes #123`, `Refs: JIRA-456`, `BREAKING CHANGE:`. Note which show up and how often.
   - **Scope words**: recurring nouns in subjects (e.g. always mentions the module, package, or feature name).

3. **Read the staged changes**

   ```bash
   git diff --cached --stat
   git diff --cached
   ```

   Understand what actually changed, not just filenames. Group related changes if the diff spans multiple concerns.

4. **Draft the message**

   Write a message that:
   - Uses the detected prefix style (or omits prefixes if the project does not use them).
   - Matches the detected casing and tense.
   - Fits within the typical subject length.
   - Includes a body only if the project's recent commits typically include bodies.
   - Includes footers only if the project's commits typically include them, and only the ones that apply.

   If the diff is large or covers multiple concerns and the project prefers small commits, say so and suggest splitting rather than forcing one message.

## Output format

Present the drafted message in a fenced code block so it can be copied straight into `git commit -m` or into an editor for multi-line commits. Below it, add one short line noting which conventions you matched, so the user knows what assumptions to override if any are wrong.

Example:

```
fix(auth): handle expired refresh tokens without crashing
```

_Matched: Conventional Commits with scope, lowercase subject, imperative tense, no body (project's recent commits rarely have bodies)._

## Edge cases

- **Fresh repo or fewer than 5 commits**: not enough history to mimic. Fall back to Conventional Commits with lowercase imperative subjects, and say so explicitly.
- **Mixed conventions in history**: the project has drifted or has multiple contributors with different styles. Pick the pattern most common in the last 10 commits and note it.
- **Merge and revert commits skew the sample**: filter merges out with `--no-merges` and ignore subjects starting with `Revert `.
- **The user has already written a draft**: rewrite theirs to match the style rather than starting from scratch. Preserve their intent and information.

## Do not

- Do not run `git commit` yourself. Only draft the message. The user or the calling agent commits.
- Do not add attribution footers the project's history does not already use.
- Do not invent scopes, ticket numbers, or issue references that are not evident from the diff or the branch name.
