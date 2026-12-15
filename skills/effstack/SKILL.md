---
name: effstack
description: Route effstack requests to local bug fixes or OpenSpec feature planning. Use when explicitly requested or selected by the project.
---

# Choose the workflow

Example: /skill:effstack Fix the crash when exporting an empty list.

Track steps in the agent's TODO tool or, if unavailable, in a short checklist
in chat. Read the linked skills as needed, resolving paths relative to this
file. If a required skill is missing, report it instead of silently switching
workflows.

For new behavior or a contract change, use [eff-plan](../eff-plan/SKILL.md).
For decomposition of an agreed plan, use [eff-tasks](../eff-tasks/SKILL.md).
For an explicit Apply of an existing change, follow its OpenSpec apply
instructions, not the local fix path. If intent is unclear, ask first.

## Local bug fix

1. Read [eff-explore](../eff-explore/SKILL.md). Start with a read-only
   investigation. If the user asked only for a diagnosis, stop after reporting
   your findings. Clarify ambiguous intent. Proceed only with explicit permission
   to fix a confirmed, low-risk local defect. Assess risk from the evidence:
   you reproduced the cause, the fix is reversible and confined to one project,
   and it neither changes the contract nor touches live data. If these conditions
   hold, continue to step 2 in this session. Do not stop at a promise to proceed
   or ask for permission twice. If evidence is missing, name the blocker.
2. Check the working tree for conflicting edits. Preserve other people's work.
   Read [eff-tdd](../eff-tdd/SKILL.md), establish RED, make the smallest fix,
   and confirm GREEN. Simplify your diff only if you can remove complexity
   without changing behavior. Rerun affected checks after edits.
3. Read [eff-verify](../eff-verify/SKILL.md) and verify the final revision.
4. Independent [eff-review](../eff-review/SKILL.md) requires a fresh session
   without the author's conversation history. Provide the requirement, scope,
   exact diff under review, and checks. If delegation is unavailable or not
   authorized, give the user a command for a fresh session and stop at
   “awaiting review.” Self-review does not count. Check findings against the
   code. Fix only confirmed issues within scope, then repeat verification and
   independent review. After three rounds, refer unresolved issues to the user
   rather than claiming success.

Report the scope of the diff, RED and GREEN results, the original scenario,
limitations, and a separate review verdict. Say “ready locally” only when all
required checks pass and an independent reviewer has approved this revision.
Do not create an OpenSpec change, stage log, or ticket. Commits, publication,
and tracker updates each require separate permission.
