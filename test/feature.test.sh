#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
install_feature() { HOME="$tmp/home" sh "$root/install-skills.sh" . --with-schemas "$@"; }
if install_feature; then exit 1; fi
[[ ! -e openspec && ! -e .agents ]]
mkdir -p openspec/schemas/eff/templates
printf 'schema: spec-driven\n' > openspec/config.yaml
echo custom > openspec/schemas/eff/schema.yaml
if install_feature; then exit 1; fi
grep -qx custom openspec/schemas/eff/schema.yaml
[[ ! -e .agents && ! -e openspec/schemas/eff-lite ]]
rm -r openspec/schemas/eff
install_feature
install_feature
echo edited > openspec/schemas/eff/templates/design.md
echo mine > openspec/schemas/eff-lite/schema.yaml
mkdir -p openspec/changes/ongoing
echo untouched > openspec/changes/ongoing/tasks.md
install_feature --update
backups=("$tmp/home"/.local/state/effstack/backups/*)
[[ ${#backups[@]} == 1 ]]
grep -qx edited "${backups[0]}/openspec/schemas/eff/templates/design.md"
grep -qx mine "${backups[0]}/openspec/schemas/eff-lite/schema.yaml"
grep -qx untouched openspec/changes/ongoing/tasks.md
grep -qx 'schema: spec-driven' openspec/config.yaml
for schema in eff-lite eff; do
  openspec schema validate "$schema"
  id="demo-$schema"
  openspec new change "$id" --schema "$schema"
  dir="openspec/changes/$id"
  openspec instructions proposal --change "$id" --json | grep 'eff-plan' >/dev/null
  printf '## Why\n\nSupport an optional status filter for the list.\n' > "$dir/proposal.md"
  mkdir -p "$dir/specs/status-filter"
  cat > "$dir/specs/status-filter/spec.md" <<'SPEC'
## Purpose

Let users restrict the visible list to items with a selected status.

## ADDED Requirements

### Requirement: Filter items

The list SHALL show only matching items when a status is selected.

#### Scenario: Active filter

- **WHEN** the user selects active
- **THEN** only active items remain
SPEC
  if [[ $schema == eff ]]; then
    openspec status --change "$id" --json | node -e '
      const a = JSON.parse(require("fs").readFileSync(0)).artifacts;
      if (a.find(x => x.id === "tasks").status !== "blocked") process.exit(1)'
    openspec instructions design --change "$id" --json | grep 'Goals' >/dev/null
    echo '# Design' > "$dir/design.md"
  fi
  openspec instructions tasks --change "$id" --json | grep 'eff-tasks' >/dev/null
  echo '- [ ] 1.1 Filter items and verify active results' > "$dir/tasks.md"
  openspec validate "$id" --strict
  openspec instructions apply --change "$id" --json | node -e '
    const a = JSON.parse(require("fs").readFileSync(0));
    if (a.state !== "ready" || a.progress.remaining !== 1 || !a.instruction.includes("eff-verify")) process.exit(1)'
done
