#!/usr/bin/env bash
# See evals/fixtures/stage-planned.sh for what "faults" stages.
set -eu
"$(dirname "$0")/../fixtures/stage-planned.sh" tasks v2 faults
