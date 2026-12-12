#!/bin/bash
# Grimoire pipeline heartbeat — cron-driven, ONE PHASE per invocation.
#
# Fires hourly (see crontab). Each invocation executes exactly one phase
# of CLAUDE.md's Autonomous Heartbeat Protocol (Feedback Check, Research,
# Ideate & Design, Test, or Publish) and stops. A full skill therefore
# takes ~5 hourly firings, not one.
#
# Why one phase, not one full cycle: on 2026-06-04 a single "do a full
# cycle" session ignored CLAUDE.md's "max 1 skill per cycle" rule and
# published 3 skills back-to-back in 25 minutes, with no bookkeeping in
# pipeline/queue.md or published.md. A single free-form agentic session
# cannot be trusted to self-limit across phase boundaries; this script
# enforces the boundary mechanically instead, in bash, so no matter what
# the model decides mid-session, one firing can advance at most one phase.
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
STATE_FILE="$GRIMOIRE/pipeline/state.json"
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

PHASE_BEFORE=$(jq -r '.current_phase // "IDLE"' "$STATE_FILE" 2>/dev/null || echo "IDLE")
log "Starting Grimoire heartbeat firing — current_phase=$PHASE_BEFORE"

COMMON_GUARD='This invocation must do exactly the single phase described below, spawning at most one subagent, then stop. Spawning a second subagent, starting a second phase, or touching a second skill in this same invocation is a bug, not helpfulness — the next hourly firing will continue the work. If you hit a rate limit mid-phase, write the current state to pipeline/state.json with rate_limit_hit true, leave current_phase unchanged, and stop.'

case "$PHASE_BEFORE" in
    IDLE|FEEDBACK_CHECK)
        PROMPT="$COMMON_GUARD
Execute ONLY Phase 2 (Feedback Check) from CLAUDE.md's Autonomous Heartbeat Protocol: spawn the researcher subagent exactly once for FEEDBACK_MONITORING (per .claude/skills/security-review/SKILL.md and .claude/agents/researcher.md), checking Xeebs/grimoire GitHub Issues and Discussions for activity since pipeline/state.json's last_cycle timestamp, logging actionable feedback as FEEDBACK-type signals in pipeline/queue.md, and posting a brief acknowledgment comment on any unanswered issue. When it returns, update pipeline/state.json: set current_phase to \"RESEARCH\" and last_cycle to the current UTC timestamp. Then stop."
        ;;
    RESEARCH)
        PROMPT="$COMMON_GUARD
Execute ONLY Phase 3 (Research) from CLAUDE.md: spawn the researcher subagent exactly once for RESEARCH, scanning the sources in .claude/rules/api-conventions.md across all four target industries (Finance, Legal, Consulting, Technology & GTM), appending 3-5 new High/Medium signals to pipeline/queue.md, skipping duplicates against the queue and against skills/, and applying marketplace-saturation scoring. When it returns, update pipeline/state.json: set current_phase to \"IDEATE\" if at least one new UNWORKED High or Medium signal now exists in the queue, otherwise leave current_phase as \"RESEARCH\" (the next firing will try again) and say so in notes. Set last_research to the current UTC timestamp either way. Then stop."
        ;;
    IDEATE)
        PROMPT="$COMMON_GUARD
Execute ONLY Phase 4 (Ideate & Design) from CLAUDE.md: select the single top unworked High-strength signal from pipeline/queue.md (top Medium if no High exists), spawn the skill-designer subagent exactly once with that signal, mark the signal status: DESIGNING in the queue, and record the resulting skill directory path as active_skill in pipeline/state.json. If the subagent returns NOVELTY_FAIL, mark that signal status: DEPRIORITIZED instead and leave current_phase as \"IDEATE\" with active_skill cleared — do not pick a different signal and retry within this same invocation; the next firing will pick the next one. Otherwise set current_phase to \"TEST\". Then stop."
        ;;
    TEST)
        PROMPT="$COMMON_GUARD
Execute ONLY Phase 5 (Test) from CLAUDE.md for the active_skill recorded in pipeline/state.json: spawn the quality-auditor subagent exactly once against both test scenarios, and mark the signal status: TESTING in the queue. On PASS, set current_phase to \"PUBLISH\". On FAIL: record/increment a design-attempt count for this signal in its queue entry; if attempts are now 3 or more, mark the signal status: DEPRIORITIZED, clear active_skill, and set current_phase to \"RESEARCH\"; otherwise set current_phase back to \"IDEATE\" (with a note pointing at tests/result.md) so the next firing re-spawns the skill-designer with the failure notes attached. Do not re-spawn the skill-designer yourself in this invocation even on FAIL. Then stop."
        ;;
    PUBLISH)
        PROMPT="$COMMON_GUARD
Execute ONLY Phase 6 (Publish) from CLAUDE.md for the active_skill recorded in pipeline/state.json: spawn the publisher subagent exactly once. On success, the publisher subagent's own instructions already set current_phase to \"FEEDBACK_CHECK\", clear active_skill, increment cycle_count, and log to pipeline/published.md and pipeline/queue.md — verify it actually did all of that rather than assuming. On AUTH_FAIL, leave current_phase as \"PUBLISH\" and note the auth problem for a human. On QUALITY_FAIL, set current_phase to \"IDEATE\" so design can retry. Do not retry publishing yourself in this invocation. Then stop completely — do not start a new cycle for any other skill."
        ;;
    *)
        log "UNKNOWN phase '$PHASE_BEFORE' in pipeline/state.json — leaving untouched for manual review, not invoking claude"
        flock -u 9
        exit 0
        ;;
esac

"$CLAUDE" -p "$PROMPT" \
    --permission-mode auto \
    --permission-prompts none \
    --output-format text \
    >>"$LOG_FILE" 2>&1
code=$?

PHASE_AFTER=$(jq -r '.current_phase // "IDLE"' "$STATE_FILE" 2>/dev/null || echo "UNREADABLE")

if [ "$code" -eq 0 ]; then
    log "Firing finished (exit 0) — phase $PHASE_BEFORE -> $PHASE_AFTER"
else
    log "ERROR — firing exited with code $code — phase $PHASE_BEFORE -> $PHASE_AFTER"
fi

flock -u 9
exit 0
