---
name: eff-finish
description: Check whether an effstack task or change is ready, summarize results and perform only explicitly authorized completion actions.
---

# Finish at the authorized boundary

Example: /skill:eff-finish Check local readiness and draft an MR description. Do not publish.

Compare the agreed tasks, criteria, docs, ADRs and glossary with the current
diff, including staged and new files. Identify stray edits or temporary files.
Check that [eff-verify](../eff-verify/SKILL.md) and the required
[eff-review](../eff-review/SKILL.md) cover this revision. If evidence is stale,
repeat affected checks and review. Report missing evidence and unresolved
blockers before proceeding. Approval cannot override a blocked required check.

Local readiness is a valid stopping point. Follow only the actions the user
explicitly authorized for this scope. A request may cover several named steps.
Verify each result before continuing and stop on failure.

- Commit only reviewed task changes. Inspect the index, exclude unrelated
  work and follow project conventions, falling back to Conventional Commits.
- Distinguish commit, push, PR/MR, merge and release. Report actual references
  and links. Describe scope, tests, risks, limitations and related issues.
  Draft tracker updates for linked issues, but obtain permission to post.
- Merge requires its own approval. Confirm the target branch contains the
  intended result in every required repository. Only then, with separate
  archive permission, use the native OpenSpec archive workflow and confirm
  that the changes reached the live specs. Skip archive without a change.
- Keep branches and worktrees unless explicitly authorized to remove them.
  Check for unsaved work, untracked files and unmerged commits before removal.
  When uncertain leave them intact.

Report what changed, what passed, the review verdict, what was actually
published and what remains. Do not write a separate state file.
