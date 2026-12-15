#!/bin/sh
# Install only the local Bugfix skills. No global files or OpenSpec configuration.
set -eu
fail() { echo "$1" >&2; exit 1; }
[ "$#" -eq 1 ] && [ -d "$1" ] || fail 'Использование: sh install-skills.sh /path/to/project'
src=$(CDPATH='' cd -P "$(dirname "$0")/skills" && pwd)
dest=$(CDPATH='' cd -P "$1" && pwd)/.agents/skills
[ ! -L "$1/.agents" ] && [ ! -L "$dest" ] || fail "Симлинк в пути: $dest"
set -- effstack eff-explore eff-tdd eff-verify eff-review

# Check all names before copying the first skill.
for name do
	file="$dest/$name/SKILL.md"
	[ -f "$src/$name/SKILL.md" ] || fail "Нет исходника: $name"
	[ ! -L "$dest/$name" ] && [ ! -L "$file" ] || fail "Симлинк: $name"
	if [ -e "$dest/$name" ]; then
		[ -f "$file" ] || fail "Конфликт: $file"
		cmp -s "$src/$name/SKILL.md" "$file" || fail "Конфликт: $file"
	fi
done

mkdir -p "$dest"
for name do
	[ ! -d "$dest/$name" ] || continue
	mkdir "$dest/$name"
	cp "$src/$name/SKILL.md" "$dest/$name/"
done
printf 'effstack: %s\n' "$dest"
