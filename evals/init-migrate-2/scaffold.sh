#!/usr/bin/env bash
# A vault set up at schema 1, as /para:init left it then: the legacy fixture laid out the
# old way (stage-schema1.sh), staged in the cwd (init takes REPO_ROOT from pwd), with the
# schema-1 CLAUDE.md block and an IGNORE entry that names a path through an old folder:
# the first topic folder under Resources/ (the books folder of the fixture).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
"$here/../fixtures/stage-schema1.sh" here
cp "$here/CLAUDE.schema1.md" "$PWD/CLAUDE.md"
topic=$(cd "$PWD/Second-brain/Resources" && ls | LC_ALL=C sort | head -1)
sed -i '' "s#^| \`IGNORE\` | |\$#| \`IGNORE\` | \`Second-brain/Resources/$topic\` |#" "$PWD/.claude/para/vault.md"
grep -q "^| \`IGNORE\` | \`Second-brain/Resources/$topic\` |\$" "$PWD/.claude/para/vault.md"
