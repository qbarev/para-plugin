#!/usr/bin/env bash
# A vault at schema 4 (stage-schema4.sh), staged in the cwd (init takes REPO_ROOT from pwd).
exec "$(dirname "$0")/../fixtures/stage-schema4.sh" here
