#!/bin/sh
# Project-local install. Never change the project's default OpenSpec schema.
set -eu
fail() { echo "$1" >&2; exit 1; }
usage='Использование: sh install-skills.sh /path/to/project [--with-schemas] [--with-roles] [--update]'
[ "$#" -ge 1 ] && [ -d "$1" ] || fail "$usage"
project=$(CDPATH='' cd -P "$1" && pwd)
shift
with_schemas=0
with_roles=0
update=0
for arg do
	case "$arg" in
	--with-schemas) with_schemas=1 ;;
	--with-roles) with_roles=1 ;;
	--update) update=1 ;;
	*) fail "$usage" ;;
	esac
done
if [ "$with_schemas" -eq 1 ] && [ ! -d "$project/openspec" ]; then
	fail 'Сначала выполните openspec init в проекте'
fi

# Check every managed path before any project write. Leave unrelated files alone.
check_dir() {
	[ ! -L "$1" ] || fail "Симлинк: $1"
	[ ! -e "$1" ] || [ -d "$1" ] || fail "Конфликт: $1"
}

backup=''
staged=''
download=''
cleanup() {
	if [ -n "$staged" ]; then rm -f "$staged"; fi
	if [ -n "$download" ]; then rm -rf "$download"; fi
}
trap cleanup EXIT

# With curl | sh -s, $0 names the shell, not the installer.
case $- in
*s*)
	release=v0.4.0
	download=$(mktemp -d)
	curl -fsSL "https://codeload.github.com/effgenij/effstack/tar.gz/refs/tags/$release" \
		> "$download/source.tar.gz" </dev/null
	tar -xzf "$download/source.tar.gz" -C "$download" --strip-components=1
	[ "v$(head -n 1 "$download/VERSION")" = "$release" ] || fail "Архив не соответствует $release"
	root=$download
	;;
*) root=$(CDPATH='' cd -P "$(dirname "$0")" && pwd) ;;
esac

install_file() {
	src=$1
	rel=$2
	dst="$project/$rel"
	parent=${dst%/*}
	[ -f "$src" ] || fail "Нет исходника: $src"
	check_dir "$parent"
	[ ! -L "$dst" ] || fail "Симлинк: $dst"
	if [ -e "$dst" ]; then
		[ -f "$dst" ] || fail "Конфликт: $dst"
		cmp -s "$src" "$dst" && return 0
		[ "$update" -eq 1 ] || fail "Конфликт: $dst. Сравните файлы перед --update."
		[ "$phase" = check ] && return 0
		if [ "$phase" = backup ]; then
			if [ -z "$backup" ]; then
				base="${HOME:?}/.local/state/effstack/backups"
				mkdir -p "$base"
				backup=$(mktemp -d "$base/update.XXXXXXXX")
				printf 'Резервная копия: %s\n' "$backup"
			fi
			mkdir -p "$backup/${rel%/*}"
			cp -p "$dst" "$backup/$rel"
		else
			if [ -z "$backup" ] || ! cmp -s "$dst" "$backup/$rel"; then
				fail "Файл изменился во время обновления: $dst"
			fi
		fi
	fi
	[ "$phase" = copy ] || return 0
	mkdir -p "$parent"
	staged=$(mktemp "$parent/.effstack.XXXXXXXX")
	cp -p "$src" "$staged"
	mv -f "$staged" "$dst"
	staged=''
	printf '+ %s\n' "$dst"
}

for phase in check backup copy; do
	check_dir "$project/.agents"
	check_dir "$project/.agents/skills"
	for name in effstack eff-explore eff-debug eff-plan eff-tasks eff-implement eff-tdd \
		eff-refactor eff-verify eff-review eff-orchestrate eff-finish eff-doctor; do
		install_file "$root/skills/$name/SKILL.md" ".agents/skills/$name/SKILL.md"
	done
	for helper in eff-doctor/scripts/doctor.py eff-explore/scripts/context.py eff-verify/scripts/check.py; do
		install_file "$root/skills/$helper" ".agents/skills/$helper"
	done
	if [ "$with_roles" -eq 1 ]; then
		check_dir "$project/.pi"
		check_dir "$project/.pi/agents"
		for role in coordinator explorer implementer verifier debugger reviewer; do
			install_file "$root/agents/eff-$role.md" ".pi/agents/eff-$role.md"
		done
	fi
	if [ "$with_schemas" -eq 1 ]; then
		check_dir "$project/openspec"
		check_dir "$project/openspec/schemas"
		for name in eff-lite eff; do
			dir="schemas/$name"
			install_file "$root/$dir/schema.yaml" "openspec/$dir/schema.yaml"
			for file in "$root/$dir/templates/"*.md; do
				install_file "$file" "openspec/$dir/templates/${file##*/}"
			done
		done
	fi
done
printf 'effstack: %s\n' "$project/.agents/skills"
