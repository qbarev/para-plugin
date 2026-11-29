#!/usr/bin/env bash
# Stage the "legacy" vault as schema 3 left it: active projects with Notes/, Resources/,
# Results/ and an optional Tasks/ only, the schema-3 Project and Task templates, no
# Research, Plan or Journal template, the schema-3 CLAUDE.md block (schema3/), SCHEMA 3.
# The fixture itself is schema 4; this undoes what migrations.md «4» changes.
#   stage-schema3.sh        at "My Drive/legacy vault", the cwd's .claude a symlink (as setup.sh)
#   stage-schema3.sh here   in the cwd itself, which is then the vault root (for /para:init)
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
# the subfolders schema 4 added, where they hold nothing but the git placeholder
for d in "$p/1 Projects"/PROJ-*/; do
  for s in Research Plan Journal Tasks; do
    if [ -d "$d$s" ] && [ -z "$(ls -A "$d$s" | grep -vx .gitkeep)" ]; then rm -rf "$d$s"; fi
  done
done
cp "$here/schema3/Project.md" "$here/schema3/Task.md" "$dest/Templates/"
rm "$dest/Templates/Research.md" "$dest/Templates/Plan.md" "$dest/Templates/Journal.md"
if [ -f "$dest/CLAUDE.md" ]; then
  BLOCK=$(cat "$here/schema3/block.md") perl -0pi -e 's/<!-- para:begin -->.*?<!-- para:end -->/$ENV{BLOCK}/s' "$dest/CLAUDE.md"
fi
sed -i '' 's/^| `SCHEMA` | `4` |$/| `SCHEMA` | `3` |/' "$dest/.claude/para/vault.md"
grep -q '^| `SCHEMA` | `3` |$' "$dest/.claude/para/vault.md"
[ ! -e "$p/1 Projects/PROJ-0001 Поездка в горы/Plan" ]
[ -d "$p/1 Projects/PROJ-0002 Сайт студии/Tasks" ]
