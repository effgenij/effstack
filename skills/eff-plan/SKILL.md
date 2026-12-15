---
name: eff-plan
description: Align on a feature, contract change, or unresolved trade-off before implementation. Use for an effstack plan or to prepare an authorized OpenSpec change.
---

# Agree on behavior before writing tasks

Example: /skill:eff-plan Plan a status filter. Do not create files yet.

1. Reuse the findings from [eff-explore](../eff-explore/SKILL.md). If missing
   or stale, read the relevant code, tests, specs, ADRs and pending work first.
   Investigate facts yourself. Distinguish current behavior from user decisions
   and assumptions. If intent is unclear, ask what result the user wants.
2. Recommend the smallest sufficient solution. Decide reversible details using
   project conventions. Number only decisions that need the owner, most
   consequential first. Offer real alternatives as 1b, 1c, etc. Use concise
   Markdown by default. For complex comparisons, use an HTML view if supported,
   never a second decision log. Explain trade-offs on request.
3. Keep stable numbers across rounds. “OK” accepts the current recommendations;
   “2b” selects only that option; “2b, rest OK” accepts the rest too. “Why 2?”
   asks for an explanation. Summarize accepted and open items. Revisit only
   affected decisions when facts change. Probe dependent questions only for a
   disputed or costly decision, or on request. Skip resolved questions.
4. Return the goal, observable behavior, boundaries and exclusions, affected
   consumers, risks, acceptance criteria and verification. If a missing fact
   could change the plan, return to Explore. Flag durable trade-offs for ADRs
   and new domain terms for the glossary; ask before recording either.

## Hand off without granting Apply

For a plan-only request, stop in chat. No plan.md. For a local correction,
return to the caller; do not create a change. For new behavior, recommend
`eff-lite` for one bounded task with one capability and no contract change;
use `eff` for migrations, compatibility changes, design trade-offs or multiple
outcomes. Show why. A decision is not permission to write artifacts or code.

Only when explicitly asked to record the change:

- Run `openspec list --json` and `openspec list --specs`. If the root or schema is
  missing, stop with setup guidance. Reuse a matching change. For a new one,
  check `openspec instructions create --json` and follow the project's lifecycle
  within the authorized scope before running
  `openspec new change <id> --schema <eff-lite|eff>` with the selected name.
- Follow `openspec status --change <id> --json` and
  `openspec instructions <artifact> --change <id> --json` in dependency order.
  Use the returned paths, templates, language and rules. Read dependencies.
  Record agreed decisions, not the conversation. Preserve existing work.
- When tasks are ready, use [eff-tasks](../eff-tasks/SKILL.md). Validate with
  `openspec validate <id> --strict`. Present the plan and stop for explicit Apply.
  Never implement or publish from this skill.
