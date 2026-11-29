#!/usr/bin/env bash
# Stage the "legacy" vault as schema 4 left it: no Retro template, the schema-4 CLAUDE.md
# block (schema4/), SCHEMA 4. The fixture itself is schema 5; this undoes what
# migrations.md «5» changes.
#   stage-schema4.sh        at "My Drive/legacy vault", the cwd's .claude a symlink (as setup.sh)
#   stage-schema4.sh here   in the cwd itself, which is then the vault root (for /para:init)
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
rm "$dest/Templates/Retro.md"
if [ -f "$dest/CLAUDE.md" ]; then
  BLOCK=$(cat "$here/schema4/block.md") perl -0pi -e 's/<!-- para:begin -->.*?<!-- para:end -->/$ENV{BLOCK}/s' "$dest/CLAUDE.md"
fi
sed -i '' 's/^| `SCHEMA` | `5` |$/| `SCHEMA` | `4` |/' "$dest/.claude/para/vault.md"
grep -q '^| `SCHEMA` | `4` |$' "$dest/.claude/para/vault.md"
