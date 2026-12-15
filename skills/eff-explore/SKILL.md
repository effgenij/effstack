---
name: eff-explore
description: Investigate a local bug and its scope without edits. Use for diagnosis in effstack, including before deciding whether to fix the bug.
---

# Investigate without changing the project

Example: /skill:eff-explore Why does exporting an empty list crash?

- Identify the user's intent, project rules, current revision, and pending edits.
  Read relevant requirements, tests, ADRs, and open changes if available.
  Do not initialize OpenSpec or write a report into the project.
- Compare the symptom with expected behavior. Cite the source of that expectation,
  not just what the code does today. Prefer FFF for search, then rg or another
  available tool. Check consumers and search limits. An existing graph can
  suggest connections, but it cannot prove that none exist.
- Trace the data flow, form a hypothesis, and test it. Reproduce the symptom
  with isolated temporary data, avoiding side effects in the project and external
  systems. If you cannot reproduce it safely, explain the gap. Do not edit
  project files.
- Separate facts backed by references from assumptions. Report the cause,
  the scope of the risk, how to verify the result, and what remains unknown.
  If the cause, expected behavior, or risk is unclear, continue investigating
  or ask one question that resolves the uncertainty. Unknown risk is not low risk.

If the fix requires changing a contract or touching another repository, stop
before editing, explain the impact, and ask the user to approve the new scope.
Otherwise return your findings to the calling skill. When invoked directly,
stop here.
