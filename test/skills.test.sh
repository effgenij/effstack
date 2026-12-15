#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
project="$tmp/clean project"
mkdir "$project"
export HOME="$tmp/home"
install_skills() { sh "$root/install-skills.sh" "$project" "$@"; }
install_skills
[[ ! -e "$project/openspec" ]]
skills="$project/.agents/skills"
diff -r "$root/skills" "$skills"
for name in eff-plan eff-tasks; do
	grep -qx "name: $name" "$skills/$name/SKILL.md"
done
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
if install_skills --update; then exit 1; fi
[[ ! -e "$tmp/outside/SKILL.md" ]]
unlink "$skills/effstack"
# A late conflict must not leave a partial backup or modify the project.
mv "$skills/eff-tasks/SKILL.md" "$tmp/original"
mkdir "$skills/eff-tasks/SKILL.md"
if install_skills --update; then exit 1; fi
if [[ -e "$HOME/.local/state/effstack/backups" || -e "$skills/effstack" ]]; then
	echo "late conflict left a partial backup or changed the project" >&2
	exit 1
fi
grep -qx 'local edit' "$skills/eff-review/SKILL.md"
rmdir "$skills/eff-tasks/SKILL.md"
mv "$tmp/original" "$skills/eff-tasks/SKILL.md"
echo keep > "$skills/eff-review/notes.txt"
install_skills --update
cmp "$root/skills/eff-review/SKILL.md" "$skills/eff-review/SKILL.md"
grep -qx keep "$skills/eff-review/notes.txt"
shopt -s nullglob
backups=("$HOME"/.local/state/effstack/backups/*)
[[ ${#backups[@]} == 1 ]]
grep -qx 'local edit' "${backups[0]}/.agents/skills/eff-review/SKILL.md"
install_skills --update
again=("$HOME"/.local/state/effstack/backups/*)
[[ ${#again[@]} == 1 ]]
[[ -f "$skills/effstack/SKILL.md" ]]
echo 'ok: clean project, repeat, config, conflict, symlink, update and backup'
