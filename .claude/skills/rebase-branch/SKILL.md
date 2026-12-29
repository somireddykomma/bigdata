---
name: rebase-branch
description: Rebase the current branch onto the latest main without an interactive editor. Use when updating a branch with upstream changes, working through rebase conflicts, or when `git rebase --continue` fails because no editor is available.
---

# Rebase a Branch Without an Editor

## Editor Error on Continue

When running `git rebase --continue` in a non-interactive terminal, git fails with:

```
error: Terminal is dumb, but EDITOR unset
```

**Fix:** Prefix with `GIT_EDITOR=true` to skip the editor:

```bash
GIT_EDITOR=true git rebase --continue
```

## Resolving Conflicts During Rebase

For each conflict:

1. Resolve the conflict in the file
2. Stage the resolved file: `git add <file>`
3. Continue with: `GIT_EDITOR=true git rebase --continue`

### Keep "Ours" (Current Base) Version

During rebase, "ours" is the branch you're rebasing onto (e.g., main):

```bash
git checkout --ours <file> && git add <file>
```

### Keep "Theirs" (Your Branch) Version

During rebase, "theirs" is your branch's version:

```bash
git checkout --theirs <file> && git add <file>
```

## Common Rebase Workflow

```bash
# Fetch latest and rebase
git fetch origin main
git rebase origin/main

# For each conflict, resolve then:
git add <resolved-files>
GIT_EDITOR=true git rebase --continue

# Force push rebased branch
git push --force-with-lease origin <branch-name>
```
