---
name: eff-orchestrate
description: Coordinate approved tasks with dependencies, independent reviewers or multiple repositories. Use when executing or resuming work that needs coordination.
---

# Coordinate the agreed scope

Example: /skill:eff-orchestrate Apply the approved CSV migration. Importer first.

Read the user's permissions and project rules. For a change, run
`openspec status --change <id> --json` and
`openspec instructions apply --change <id> --json` in its planning root. Read
the supplied context files and reconcile task status with Git and checks.
On resume, report discrepancies first. Never infer Apply from completed
planning. Use OpenSpec as the only durable task list. Keep local steps in TODO.

1. Find tasks whose prerequisites have passed. Use one worktree per change in
   each target repository, reusing it for sequential work. Parallelize only
   independent tasks with isolated writes and settled contracts. Use separate
   worktrees for concurrent writers. Keep product edits out of the home repo.
2. Use available host tools within user limits. Prefer Pi for local exploration
   and review, Orca for isolated workers where configured. Confirm the actual
   worktree, branch and base. If required isolation cannot be established,
   report the blocker. Do simple work locally when permitted.
3. Assign a fresh executor per delegated task. Provide the objective, paths to
   requirements and ADRs, repository, exclusions, dependencies and checks.
   Require the executor to load [eff-implement](../eff-implement/SKILL.md).
   Only the coordinator dispatches workers. Keep to the user's model restrictions
   even on escalation. Use the role selection rules below.
4. Check returned evidence against the actual revision. Arrange independent
   [eff-review](../eff-review/SKILL.md) without sharing the author's reasoning.
   Return confirmed findings to the original executor under the Implement
   review limit. If the required reviewer is unavailable, leave the task open.
   Block dependent work only. Escalate unresolved causes, changing contracts
   and new repositories to the owner. Do not expand permissions.
5. For an OpenSpec task, recheck its current source path, line and description
   before marking it done. Reread apply instructions to confirm progress.
   For combined changes, inspect the integrated diff with
   [eff-refactor](../eff-refactor/SKILL.md), run [eff-verify](../eff-verify/SKILL.md)
   for each repository and the shared contract, then independently review the
   integrated version. Do not duplicate review for an unchanged single task.

Return per-repository status, evidence and blockers to [eff-finish](../eff-finish/SKILL.md).
Never treat a worker exit code as proof of completion.

## Role selection

The current session coordinates. Installing a profile does not switch the
active model. Before delegating, inspect the host's available types, resolved
provider/model and tool permissions. Explicit user constraints take priority.
If a profile cannot honor them, use an authorized override or report the gap.
Do not switch providers silently. Use only the roles the task needs.

- Pi with pi-subagents can load project profiles from `.pi/agents/eff-*.md`.
  Select `eff-explorer` for scoped reads, `eff-implementer` for one approved
  outcome, and `eff-verifier` for additional checks. Give read-only workers
  the base, exact diff and command evidence when shell access is absent.
- Use `eff-reviewer` with a fresh context. No resumed or forked author session.
  If the extension is missing, use a separate fresh session when authorized.
- For contradictory evidence, repeated failures or missing RED, request facts
  and attempted checks. The coordinator may diagnose with eff-debug, dispatch
  `eff-debugger` or reassign to a stronger allowed model. The worker never
  promotes itself. The optional `eff-coordinator` profile is for an isolated
  coordination brief. It cannot recursively dispatch agents.
- Orca does not read Pi role files automatically. Use its installed orchestration
  instructions. Check the target, model and worker identity before trusting a
  handoff. A required model or isolation constraint that cannot be honored
  blocks that dispatch.
