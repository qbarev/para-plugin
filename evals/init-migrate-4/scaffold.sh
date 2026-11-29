#!/usr/bin/env bash
# A vault set up at schema 3, as /para:init left it then: the legacy fixture with projects
# holding Notes/, Resources/, Results/ and an optional Tasks/ only, the schema-3 Project and
# Task templates and CLAUDE.md block (stage-schema3.sh), staged in the cwd (init takes
# REPO_ROOT from pwd).
exec "$(dirname "$0")/../fixtures/stage-schema3.sh" here
