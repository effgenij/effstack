---
name: eff-tasks
description: Turn an agreed outcome into verifiable tasks and execution steps. Use for effstack TODOs or an authorized OpenSpec tasks artifact.
---

# Decompose the agreed result

Example: /skill:eff-tasks Break down CSV compatibility work. Show dependencies.

Read the agreed scope, acceptance criteria, constraints and verification plan.
If a new trade-off or scope change appears, return just that decision to
[eff-plan](../eff-plan/SKILL.md). Do not ask for settled decisions again.

- A task delivers one observable result in one executor context. Include its
  tests and relevant documentation. Steps like RED, GREEN and review belong
  in the executor's TODO, not in separate tasks. Keep small work small.
- Order tasks by dependencies. Mark independent work only when contracts are
  settled and writes can be isolated. Do not launch agents or create tickets.
- Cover every acceptance criterion. Name the target, a concrete verification,
  prerequisite IDs and relevant links. For CSV compatibility, support both
  headers in the importer before changing the exporter, then verify the exchange.

## Choose one source of progress

Without a change, use the agent TODO or a short chat checklist. For a preview,
return the draft only. Do not initialize OpenSpec or write a second task file.

When authorized to write tasks for an existing change, read status, the tasks
instructions and their actual dependencies. Write only to the resolved tasks
path using the schema template. Keep completed entries and stable IDs. Use one
checkbox per outcome, for example:

- [ ] 1.1 Import both CSV headers — verify equal records for old and new files.
- [ ] 1.2 Export the new header — depends on 1.1; verify the exact first row.

For `eff-lite` write exactly one task. If the work no longer fits, stop and ask
before switching the same change to `eff`. Recheck status and complete the
required design before tasks. Do not recreate the change or change project defaults.

Show tasks, dependencies, repositories, checks and exclusions. Writing tasks
is not Apply. Leave new tasks unchecked; completion requires verification and
review. Do not edit product code, commit, publish or archive.
