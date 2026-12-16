---
name: eff-explore
description: Investigate current behavior, consumers and constraints without edits before an effstack plan or local fix.
---

# Investigate without changing the project

Example: /skill:eff-explore Why does exporting an empty list crash?

- Identify the user's intent, project rules, current revision, and pending edits.
  Read relevant requirements, tests, ADRs, and open changes if available.
  Do not initialize OpenSpec or write a report into the project.
- For a home repo or an unfamiliar checkout, use the search procedure below
  before drawing conclusions about scope.
- For feature planning, map existing behavior, affected consumers, constraints,
  unknowns and verification options. Return to Plan without diagnosing a bug
  or changing files. For a defect, continue below.
- Compare the symptom with expected behavior. Cite the source of that expectation,
  not just what the code does today.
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

## Search and repository coverage

1. From the planning root, run `python3 <skill-dir>/scripts/context.py .` for
   a compact inventory when useful. It reports Git state and graph presence for
   the root and immediate children of `Repos/` or `repos/`. Resolve the skill path
   from this file. Inspect the project map for additional roots, skipped links
   and worktrees. Without Python, check each root with Git directly.
2. Prefer FFF session tools. Use `fffind` for paths, `ffgrep` for text and
   `definitions_only` for possible declarations. Batch literal alternatives
   with `fff-multi-grep` when available. Check paginated results, exclusions and
   fuzzy match notices. Search each relevant checkout explicitly. If FFF is
   unavailable use `rg --files` and `rg -n -F -- 'term'` there, or host search.
3. For architecture questions, query a trusted existing graph with
   `graphify query 'term' --graph graphify-out/graph.json --budget 1200`.
   For ambiguous paths, query the product graphs separately. A merged graph
   preserves origins but does not prove a cross-service call. Confirm both
   sides in current source, tests and contracts. If graph data is absent,
   stale or incompatible, proceed with direct search. Do not build, update,
   merge, or upload graphs during read-only exploration.
4. Return per-repository evidence, exclusions and gaps. An unsearched root,
   a truncated page or a graph miss cannot establish absence.
