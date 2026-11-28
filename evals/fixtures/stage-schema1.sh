#!/usr/bin/env bash
# Stage the "legacy" vault as schema 1 laid it out: every folder inside Second-brain/,
# Inbox/ and Templates/ included, the four PARA folders without numbers, SCHEMA 1.
# The fixture itself is schema 2; this undoes exactly what migrations.md «2» does.
#   stage-schema1.sh        at "My Drive/legacy vault", the cwd's .claude a symlink (as setup.sh)
#   stage-schema1.sh here   in the cwd itself, which is then the vault root (for /para:init)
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
mv "$p/1 Projects" "$p/Projects"
mv "$p/2 Areas" "$p/Areas"
mv "$p/3 Resources" "$p/Resources"
mv "$p/4 Archive" "$p/Archive"
mv "$dest/Templates" "$p/Templates"
mkdir -p "$p/Inbox"
sed -i '' 's/^| `SCHEMA` | `2` |$/| `SCHEMA` | `1` |/' "$dest/.claude/para/vault.md"
sed -i '' 's#^| `PLACEMENT` | `2 Areas/#| `PLACEMENT` | `Areas/#' "$dest/.claude/para/areas.md"
sed -i '' 's#"newFileFolderPath": "Inbox"#"newFileFolderPath": "Second-brain/Inbox"#' "$dest/.obsidian/app.json"
printf '{\n  "folder": "Second-brain/Templates"\n}\n' > "$dest/.obsidian/templates.json"
grep -q '^| `SCHEMA` | `1` |$' "$dest/.claude/para/vault.md"
grep -q '^| `PLACEMENT` | `Areas/' "$dest/.claude/para/areas.md"
[ -d "$p/Projects" ] && [ -d "$p/Templates" ] && [ ! -e "$dest/Templates" ]
