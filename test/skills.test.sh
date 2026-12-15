#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
project="$tmp/clean project"
mkdir "$project"
install_skills() { sh "$root/install-skills.sh" "$project"; }
install_skills
[[ ! -e "$project/openspec" ]]
skills="$project/.agents/skills"
diff -r "$root/skills" "$skills"
mkdir "$project/openspec"
echo 'schema: custom' > "$project/openspec/config.yaml"
install_skills
diff -r "$root/skills" "$skills"
grep -qx 'schema: custom' "$project/openspec/config.yaml"

# A conflict at the end of the list must stop the whole installation.
rm -r "$skills/effstack"
echo 'local edit' > "$skills/eff-review/SKILL.md"
if install_skills; then exit 1; fi
grep -qx 'local edit' "$skills/eff-review/SKILL.md"
[[ ! -e "$skills/effstack" ]]
mkdir "$tmp/outside"
ln -s "$tmp/outside" "$skills/effstack"
if install_skills; then exit 1; fi
[[ ! -e "$tmp/outside/SKILL.md" ]]
echo 'ok: clean project, repeat, config, conflict, symlink'
