#!/usr/bin/env bash
# Stage the "legacy" vault as schema 2 left it: a task backend in the config (`TASKS`
# todoist, `AREA_TASK_PROJECTS`), the pair key `tasks_ref` and the label `short` in the
# project overviews, the schema-2 Project template and CLAUDE.md block (schema2/), no
# Task template and no captures on disk (a todoist vault kept its inbox in the app),
# SCHEMA 2. The fixture itself is schema 3; this undoes what migrations.md «3» changes.
#   stage-schema2.sh        at "My Drive/legacy vault", the cwd's .claude a symlink (as setup.sh)
#   stage-schema2.sh here   in the cwd itself, which is then the vault root (for /para:init)
set -eu
here=$(cd "$(dirname "$0")" && pwd)
if [ "${1:-}" = here ]; then
  dest=$PWD
  cp -R "$here/legacy/." "$dest/"
  sed -i '' "s|__REPO_ROOT__|$dest|" "$dest/.claude/para/vault.md"
else
  "$here/setup.sh"
  dest="$PWD/My Drive/legacy vault"
fi
p="$dest/Second-brain"
perl -0pi -e 's/^\| `SCHEMA` \| `3` \|$/| `TASKS` | `todoist` |\n| `SCHEMA` | `2` |/m' "$dest/.claude/para/vault.md"
perl -0pi -e 's/^(\| `PLACEMENT_CHECK` \|[^\n]*\n)/$1| `AREA_TASK_PROJECTS` | `Работа`, `Дом` |\n/m' "$dest/.claude/para/areas.md"
# <overview> <short> <tasks_ref value, may be empty>
ov() { SHORT=$2 REF=$3 perl -0pi -e 's/^(title: [^\n]*\n)/$1short: $ENV{SHORT}\n/m; s/^created:/tasks_ref:$ENV{REF}\ncreated:/m' "$1"; }
ov "$p/1 Projects/PROJ-0001 Поездка в горы/PROJ-0001 Поездка в горы.md" Горы ''
ov "$p/1 Projects/PROJ-0002 Сайт студии/PROJ-0002 Сайт студии.md" Сайт ' "studio0000000002"'
ov "$p/1 Projects/PROJ-0003 Ремонт кухни/PROJ-0003 Ремонт кухни.md" Кухня ' "kitchen0000000001"'
ov "$p/4 Archive/PROJ-0004 Старый проект/PROJ-0004 Старый проект.md" Старый ''
cp "$here/schema2/Project.md" "$dest/Templates/Project.md"
cp "$here/schema2/CLAUDE.md" "$dest/CLAUDE.md"
rm "$dest/Templates/Task.md"
rm -f "$dest/Inbox/"*.md
grep -q '^| `TASKS` | `todoist` |$' "$dest/.claude/para/vault.md"
grep -q '^| `SCHEMA` | `2` |$' "$dest/.claude/para/vault.md"
grep -q '^| `AREA_TASK_PROJECTS` |' "$dest/.claude/para/areas.md"
grep -q '^tasks_ref: "kitchen0000000001"$' "$p/1 Projects/PROJ-0003 Ремонт кухни/PROJ-0003 Ремонт кухни.md"
grep -q '^short: Горы$' "$p/1 Projects/PROJ-0001 Поездка в горы/PROJ-0001 Поездка в горы.md"
