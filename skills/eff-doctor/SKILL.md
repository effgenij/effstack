---
name: eff-doctor
description: Check an effstack project installation, host capabilities, optional role profiles, search tools and Graphify data. Use for setup diagnostics or explicit update checks.
---

# Diagnose the selected project

Example: /skill:eff-doctor Check this home repo offline.

Run from the project root. Resolve the helper relative to this skill directory.

1. Inspect the current tool list. Pass `--fff available` if both FFF search tools
   are exposed, including confirmed override names. Pass `--fff unavailable` only
   if confirmed absent. Otherwise omit it. A package on disk proves neither.
2. Run `python3 <skill-dir>/scripts/doctor.py . --json` with that observation.
   Add `--updates` only if the user requests registry checks. It contacts PyPI
   for graphifyy and npm for pi-fff. Report unavailable or uncertain versions
   as unchecked. Never install, update, rebuild a graph or edit project files.
3. Distinguish missing required skill files from optional capabilities. If Python
   is absent, report the helper as unavailable and inspect the files manually.
   For Feature, check both schemas with `openspec schema validate eff-lite` and
   `openspec schema validate eff` when installed. For delegation compare the
   profiles with the host's available agent types and permitted models. Do not
   start workers or claim that authentication, model access or graph freshness
   has been verified from file presence.

Return only relevant findings, affected workflows, and a concrete fallback or
next check. A missing graph or role profile alone does not block local work.
