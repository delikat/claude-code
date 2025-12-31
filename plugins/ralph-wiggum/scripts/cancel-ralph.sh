#!/usr/bin/env bash

# Cancel Ralph Script
# Cancels the active Ralph Wiggum loop
#
# NOTE: This script exists because Claude Code blocks multi-line bash
# commands in plugin command files for security reasons.

set -euo pipefail

STATE_FILE=".claude/ralph-loop.local.md"

if [[ -f "$STATE_FILE" ]]; then
  ITERATION=$(grep '^iteration:' "$STATE_FILE" | sed 's/iteration: *//')
  rm "$STATE_FILE"
  echo "Cancelled Ralph loop (was at iteration $ITERATION)"
else
  echo "No active Ralph loop found."
fi
