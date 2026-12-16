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
for name in effstack eff-explore eff-debug eff-plan eff-tasks eff-implement eff-tdd \
	eff-refactor eff-verify eff-review eff-orchestrate eff-finish eff-doctor; do
	file="$skills/$name/SKILL.md"
	grep -qx "name: $name" "$file"
	grep -q '^description: .' "$file"
	while read -r link; do
		[[ -f "$skills/$name/$link" ]] || { echo "Broken link in $file: $link" >&2; exit 1; }
	done < <(grep -Eo '\.\./[a-z-]+/SKILL\.md' "$file" || true)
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
# Exercise sh -s from the target directory, without a network dependency.
mkdir -p "$tmp/bin" "$tmp/downloads" "$tmp/network project/openspec"
export TMPDIR="$tmp/downloads" PATH="$tmp/bin:$PATH" ARCHIVE="$tmp/source.tar.gz"
RELEASE_TAG="v$(<"$root/VERSION")"
export RELEASE_TAG
tar -czf "$ARCHIVE" -C "$root/.." "${root##*/}/skills" "${root##*/}/schemas" "${root##*/}/agents" "${root##*/}/VERSION"
cat > "$tmp/bin/curl" <<'STUB'
#!/bin/sh
[ "$2" = "https://codeload.github.com/effgenij/effstack/tar.gz/refs/tags/$RELEASE_TAG" ] || exit 23
cat "$ARCHIVE"
exit "${CURL_STATUS:-0}"
STUB
chmod +x "$tmp/bin/curl"
cd "$tmp/network project"
pipe_install() { cat "$root/install-skills.sh" | sh -s -- . --with-schemas "$@"; }
pipe_install --with-roles
diff -r "$root/agents" .pi/agents
diff -r "$root/skills" .agents/skills
diff -r "$root/schemas/eff" openspec/schemas/eff
diff -r "$root/schemas/eff-lite" openspec/schemas/eff-lite
echo edited > .agents/skills/eff-plan/SKILL.md
cp -R . "$tmp/before"
if CURL_STATUS=22 pipe_install --update; then exit 1; fi
diff -r "$tmp/before" .
printf 'invalid archive\n' > "$tmp/broken.tar.gz"
if ARCHIVE="$tmp/broken.tar.gz" pipe_install --update; then exit 1; fi
diff -r "$tmp/before" .
mkdir "$tmp/wrong"
echo 0.3.0 > "$tmp/wrong/VERSION"
tar -czf "$tmp/wrong.tar.gz" -C "$tmp" wrong/VERSION
if ARCHIVE="$tmp/wrong.tar.gz" pipe_install --update 2> "$tmp/reason"; then exit 1; fi
grep -Fq "Архив не соответствует $RELEASE_TAG" "$tmp/reason"
diff -r "$tmp/before" .
pipe_install --update
diff -r "$root/skills" .agents/skills
[[ -z $(ls -A "$TMPDIR") ]]
echo 'ok: clean project, repeat, config, conflict, symlink, update, backup and stdin'
