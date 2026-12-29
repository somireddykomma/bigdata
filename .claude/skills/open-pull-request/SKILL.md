---
name: open-pull-request
description: Commit, push, review and open a GitHub pull request with a well-structured title and description. Use when the user wants to raise, open or submit a PR for the current branch, or has approved a plan that ends in opening one.
---

# Open a Pull Request

Take the current branch from local changes to an open GitHub pull request with a clear description.

## Step 1: Commit and Push (Required)

Do not run `gh pr create` until changes are committed and pushed.

1. Check working tree state:
   ```bash
   git status
   ```
2. If there are changes to include:
   - Stage tracked updates: `git add -u`
   - Stage intended untracked files explicitly: `git add <path>`
   - Do not stage build artifacts or sensitive files
3. Commit with an appropriate message.
4. Push branch:
   ```bash
   git push -u origin HEAD
   ```

If branch is already committed and pushed, continue.

## Step 2: Find the Base Branch

Detect default branch:

```bash
git remote show origin | grep "HEAD branch"
```

- Use detected branch when available (`main` or `master`).
- Default to `main` if detection fails.

## Step 3: Review the Code

Before drafting the PR, ensure a code review has been conducted on this branch.

1. Check if a code review was already run during this session.
2. If not, run the `code-review` skill on the current branch now.
3. Surface the review findings to the user.
4. If there were any findings, ask the user if they would like to address them before proceeding.
   - If yes: apply fixes and ask the user if they would like another code review before pushing. If so, repeat steps 2-4. If not, continue to the next step.
   - If no: continue to the next step.

## Step 4: Understand the Changes

Review the diff and summarize what changed before drafting title/body.

- Handle additions, deletions, and modifications.
- Call out renames when present.
- Note tests/docs/config updates when relevant.

Useful commands:

```bash
git diff --stat <base>...HEAD
git diff <base>...HEAD
```

## Step 5: Use the Repo's PR Template (If Any)

Before creating the PR body, search for the PR template. Check these paths first, before falling back to a wider search:

- `.github/pull_request_template.md`
- `.github/PULL_REQUEST_TEMPLATE.md`
- `.github/PULL_REQUEST_TEMPLATE/*`
- `docs/pull_request_template.md`
- `pull_request_template.md`

If a template exists, use it as the PR body structure and fill in relevant details from your diff analysis.

If the template contains HTML comments or markers that tooling depends on, keep them exactly as written - do not remove or reword them.

## Step 6: Write the Title and Description

### Title rules

- Use a concise, descriptive title.
- Do not automatically prepend `feat:`, `fix:`, or similar commit prefixes.

### Body defaults (when no template exists)

Use this structure:

```markdown
## Summary

Brief overview of what changed and why.

## Changes

- Key change 1
- Key change 2

## Test Plan

- [ ] Verified locally
- [ ] Added/updated tests (if needed)

## Breaking Changes

None, or describe impact and migration steps.
```

If the change is visual and media is available, reference it in the body where it belongs and upload it with `--attach` in Step 7.

## Step 7: Open the PR

Run `gh pr create` directly (do not only print the command).

If the user's invocation indicated a draft PR (e.g. "create a draft PR", "open as draft", "submit as draft"), add `--draft` to the command. Do not ask mid-flow - infer from how the user invoked the skill.

Example:

```bash
gh pr create --base <base-branch> --head $(git branch --show-current) --title "<title>" --body "<body>"
# With draft:
gh pr create --base <base-branch> --head $(git branch --show-current) --title "<title>" --body "<body>" --draft
```

Always pass `--head $(git branch --show-current)` explicitly - never rely on `gh` inferring the branch from tracking state, as this can fail even after a successful push.

### Attaching media

Upload media with `--attach` rather than linking an external host. Requires `gh` v2.99.0 or later. Repeat the flag per file:

```bash
gh pr create --base <base-branch> --head $(git branch --show-current) \
  --title "<title>" --body "<body>" --attach './login.png#The login error state'
```

A local path referenced in the body is rewritten in place to point at the uploaded asset, keeping its position and alt text. An attachment the body never references is appended at the end. When both before and after states have media, put their references in a two-column table:

```markdown
| Before | After |
| --- | --- |
| ![Before](./before.png) | ![After](./after.png) |
```

No media is not a blocker. Describe the change in text and move on.

Capture the URL returned by `gh pr create` and return a clickable markdown link:

```markdown
✅ **PR Created:** [#123 - PR Title](https://github.com/org/repo/pull/123)
```

## Edge Cases

- If `gh pr create` reports no commits between base and head, re-check commit/push status and branch.
- If multiple PR templates exist, choose the one most relevant to the repository workflow.
- For stacked branches, keep `--base` aligned with the intended parent branch, not always `main`.
- On `gh` older than v2.99.0 the flag does not exist and the command fails. Check `gh --version` before using it.
- `--attach` takes images and video only, and `gh` rejects anything else. Images cap at 10 MB and video at 100 MB.
