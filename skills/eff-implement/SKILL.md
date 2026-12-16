---
name: eff-implement
description: Implement one explicitly authorized task, direct edit or confirmed local bug fix. Use for an approved OpenSpec Apply or a bounded executor assignment.
---

# Implement one outcome

Example: /skill:eff-implement Apply task 1.1 of import-csv, importer only.

1. Verify the user's authorization, scope, acceptance criteria, dependencies
   and current checkout. A plan, a task file or a worktree alone grants no
   permission. For a change, read the current OpenSpec apply instructions and
   the referenced artifacts. Stop if blocked or the scope has changed. Check
   for overlapping edits and preserve unrelated work. Track steps in the
   agent TODO, falling back to a short checklist in chat.
2. Establish the baseline. For behavior use [eff-tdd](../eff-tdd/SKILL.md).
   If the suspected cause changes, return to [eff-debug](../eff-debug/SKILL.md).
   For a direct text or configuration edit, confirm there is no contract change,
   make the smallest edit and run the appropriate check. For a standalone
   refactor start with [eff-refactor](../eff-refactor/SKILL.md) in standalone mode.
3. For code, use [eff-refactor](../eff-refactor/SKILL.md) on the task diff after
   the last GREEN. Skip duplicate passes over the same change. Run
   [eff-verify](../eff-verify/SKILL.md) on the final version. Return blockers
   immediately with evidence and leave incomplete tasks open.
4. Review the diff. For a trivial direct edit self-review can suffice. For code
   changes require independent [eff-review](../eff-review/SKILL.md). A delegated
   executor hands the exact diff, checks and scope back to the coordinator for
   this step. Never delegate recursively. If independent review is unavailable,
   give the user a fresh-session review command and report “awaiting review.”

Validate findings before fixing. Fix only confirmed issues within scope, then
repeat affected checks and independent review. After three review rounds in
total, refer any outstanding blockers or unreviewed fixes to the user. A new
contract, repository or material decision goes back to the owner before edits.

Return the revision, changed paths, results, gaps and review status. Only the
owner of the task list marks completion after required checks and review. Do
not commit, publish or archive as part of implementation.
