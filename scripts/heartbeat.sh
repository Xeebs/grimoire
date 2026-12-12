#!/bin/bash
# Grimoire pipeline heartbeat — cron-driven, single-shot per invocation.
#
# Fires hourly (see crontab). Each invocation runs one full autonomous
# heartbeat cycle per CLAUDE.md's Autonomous Heartbeat Protocol: resume
# from pipeline/state.json, research, ideate/design, test, and publish
# at most one skill, then exit.
#
# Uses an flock advisory lock, same pattern as Iris's scripts/heartbeat.sh —
# two overlapping claude workers writing pipeline/state.json and queue.md
# concurrently can corrupt each other's in-flight edits.
#
# Kill switch: `touch pipeline/PAUSED` skips every run until removed.

set -uo pipefail

GRIMOIRE="/home/xhasan/my-projects/grimoire"
LOG_DIR="$GRIMOIRE/logs"
LOCK_FILE="$GRIMOIRE/pipeline/worker.lock"
PAUSE_FILE="$GRIMOIRE/pipeline/PAUSED"
LOG_FILE="$LOG_DIR/heartbeat-$(date +%Y%m%d).log"
CLAUDE="/home/xhasan/.local/bin/claude"

log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"; }

mkdir -p "$LOG_DIR"
find "$LOG_DIR" -name "heartbeat-*.log" -mtime +30 -delete 2>/dev/null || true

if [ -f "$PAUSE_FILE" ]; then
    log "SKIP — pipeline/PAUSED present, pipeline is paused"
    exit 0
fi

exec 9>"$LOCK_FILE"
if ! flock -n 9; then
    log "SKIP — another heartbeat worker holds the lock"
    exit 0
fi

cd "$GRIMOIRE" || { log "ERROR — cannot cd to $GRIMOIRE"; exit 1; }

log "Starting Grimoire heartbeat cycle"

PROMPT='Execute exactly one full Grimoire autonomous heartbeat cycle now, following CLAUDE.md exactly: read pipeline/state.json, resume from the recorded current_phase, and proceed through whichever of Feedback Check, Research, Ideate & Design, Test, and Publish are next due, spawning the dedicated subagents (researcher, skill-designer, quality-auditor, publisher) via the Agent tool exactly as CLAUDE.md specifies rather than doing that work yourself inline. Respect the Cycle Limit (at most one full skill published per cycle) and the Usage Limit Rules. If you approach a rate limit mid-cycle, write the current state to pipeline/state.json with rate_limit_hit true and exit cleanly rather than erroring. When the cycle is complete, or cleanly paused on a rate limit, stop — do not start a second cycle in this invocation.'

"$CLAUDE" -p "$PROMPT" \
    --permission-mode auto \
    --permission-prompts none \
    --output-format text \
    >>"$LOG_FILE" 2>&1
code=$?

if [ "$code" -eq 0 ]; then
    log "Heartbeat cycle finished (exit 0)"
else
    log "ERROR — heartbeat cycle exited with code $code"
fi

flock -u 9
exit 0
