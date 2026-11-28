#!/usr/bin/env bash
# The legacy fixture laid out as schema 1 (folders unnumbered, Inbox/ and Templates/ inside
# Second-brain/, a task backend in the config) with SCHEMA 1: a vault older than the plugin.
exec "$(dirname "$0")/../fixtures/stage-schema1.sh"
