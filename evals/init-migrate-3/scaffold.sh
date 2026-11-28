#!/usr/bin/env bash
# A vault set up at schema 2, as /para:init left it then: the legacy fixture with a todoist
# backend, tasks_ref and short in the overviews, the schema-2 Project template and
# CLAUDE.md block (stage-schema2.sh), staged in the cwd (init takes REPO_ROOT from pwd).
exec "$(dirname "$0")/../fixtures/stage-schema2.sh" here
