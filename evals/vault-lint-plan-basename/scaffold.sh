#!/usr/bin/env bash
# See evals/fixtures/stage-planned.sh for what "renamed" stages.
set -eu
"$(dirname "$0")/../fixtures/stage-planned.sh" tasks v2 renamed
