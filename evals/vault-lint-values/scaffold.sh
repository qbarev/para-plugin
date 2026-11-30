#!/usr/bin/env bash
# PROJ-0003 with two plan versions and two task notes (stage-planned.sh tasks v2), then
# two faults: a task status outside the allowed set, and v2's supersedes naming a note
# that is not v1's file.
set -eu
"$(dirname "$0")/../fixtures/stage-planned.sh" tasks v2
p="$PWD/My Drive/legacy vault/Second-brain/1 Projects/PROJ-0003 Ремонт кухни"
perl -pi -e 's/^status: blocked$/status: wip/' "$p/Tasks/Нанять плиточника.md"
perl -pi -e 's/^supersedes: .*/supersedes: "[[План v1 — Кухня]]"/' "$p/Plan/План v2 — Ремонт кухни.md"
