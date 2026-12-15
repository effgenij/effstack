---
name: eff-review
description: Review a specific revision of a local fix against requirements, code, and verification evidence. Read-only, with no automatic edits.
---

# Independent review

In a fresh session: /skill:eff-review Review the diff against HEAD. Empty exports must retain the header row.

1. Identify the base and all changed files, including staged changes and new
   files. Review the entire diff unless the user explicitly narrows the scope.
   “Review against the README” makes the README a source of requirements, not
   the only file to review. Ask for the revision or requirement if unavailable.
   If you witnessed the implementation, label this a self-review, not independent
   approval.
2. Read related code, tests, current requirements, and ADRs. Check the fix against
   the task, look for regressions in consumers, and assess code quality and test
   coverage. Find a concrete input that could break the solution. Check whether
   the regression test catches the original defect. Do not edit files or publish
   the review.
3. For each finding, give its severity, whether the diff introduced it, file and
   line, scenario, expected and observed behavior, impact, and a suggested fix.
   Separate facts from hypotheses. Do not block on stylistic preferences.

Give a code verdict and list verification gaps separately. Critical and High
findings block completion. Confirmed Medium findings within scope require a fix.
Low findings and suggestions do not require another round. Refer out-of-scope
issues to the user. Review the corrected revision in a fresh context. Approval
neither verifies a skipped scenario nor authorizes a commit.
