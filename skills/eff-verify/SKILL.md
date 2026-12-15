---
name: eff-verify
description: Check a local fix against acceptance criteria, repeat the original scenario, and report observed results. Does not fix code when invoked directly.
---

# Verify the result

Example: /skill:eff-verify Check exports for both an empty list and a regular report.

- Identify the revision under test: base, affected files, and final diff,
  including new files. Compare the scope with the request. A standalone check
  does not authorize code edits, publication, or changes to external data.
- Map each criterion to a check. Run the project's commands and compare results
  with the baseline. Repeat the original scenario **separately from the test**
  using fresh temporary data. Check a related normal case. A successful exit
  code or stub response alone does not prove the observable outcome.
- Use actual exit codes and observations. PASS means the check confirmed the
  criterion. FAIL means it ran and found a violation. BLOCKED means it could not
  run, for example because a test or dependency was missing, even if the command
  exited with a nonzero code. Use SKIPPED for a deliberate omission and explain
  why. Use NOT_APPLICABLE when the check does not apply. Report pre-existing
  failures separately. Rerun affected checks after code changes.

Summarize the revision and scope, then report each criterion, command, result,
and status. Include the first meaningful error and any gaps, not entire logs or
secrets. Do not claim readiness while a required criterion remains unconfirmed.
Verification does not replace independent review.
