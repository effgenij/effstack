---
name: effstack
description: Route a request through effstack for investigation, a direct edit, a local bug fix, feature planning, approved implementation or completion. Use when requested or selected by the project.
---

# Choose the next step

Example: /skill:effstack Fix the crash when exporting an empty list.

Read the linked skills as needed, resolving paths from this file. Report missing
skills. Track steps in the agent TODO or a short checklist in chat. Clarify
ambiguous intent. A request for analysis, planning or review ends with that
result and gives no permission to edit product code.

## Start or resume

For setup diagnostics use [eff-doctor](../eff-doctor/SKILL.md) on request.
Skip it in normal workflows.

- Begin with [eff-explore](../eff-explore/SKILL.md) or reuse current findings.
  If an existing change matches, reconcile its actual OpenSpec status with Git
  and the current request. Do not recreate it or infer Apply from a task file.
- For new behavior or a contract change, use [eff-plan](../eff-plan/SKILL.md).
  For an agreed plan, use [eff-tasks](../eff-tasks/SKILL.md) to decompose it.
  Stop at the requested planning boundary.
- For an explicit Apply, read the change's OpenSpec apply instructions and
  follow its schema. Use [eff-orchestrate](../eff-orchestrate/SKILL.md) for
  dependent tasks, multiple repositories or delegated work. For one approved
  task, use [eff-implement](../eff-implement/SKILL.md). Update OpenSpec only
  after the required checks and review of that task have passed.

## Work without a change

- **Direct edit:** check that the edit preserves behavior and contracts. For
  example, a column name used by an importer is not just a display label.
- **Bug fix:** if the cause is uncertain, use [eff-debug](../eff-debug/SKILL.md).
  For diagnosis alone stop with findings. Proceed only when the expected
  behavior and cause are confirmed, the fix is reversible, confined to one
  project, and changes neither a contract nor live data. If the risk is
  unknown, name the missing evidence. Return scope changes to the user.
- Once the user explicitly requests a bounded edit or fix and the conditions
  above hold, continue in this session. Do not ask for the same permission
  twice. Use [eff-tasks](../eff-tasks/SKILL.md) for a local TODO and
  [eff-implement](../eff-implement/SKILL.md) for execution. Do not create an
  OpenSpec change, a stage log or a tracker issue for this route.

For a review-only request use [eff-review](../eff-review/SKILL.md). When work
ends, use [eff-finish](../eff-finish/SKILL.md) to report verified results,
blockers and any pending review. Implementation alone does not authorize
publication.
