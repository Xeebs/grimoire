# Grimoire — AI Skills Lab

## Mission
Continuously research, design, test, and publish high-quality AI skills for the modern information-economy workforce. Target industries: **Finance & Banking**, **Legal**, **Consulting & Knowledge Work**, **Technology & GTM**.

Grimoire publishes to GitHub: `Xeebs/grimoire`

---

## Subagent Architecture

Every phase of the pipeline is executed by a **dedicated subagent** spawned by the orchestrator. The orchestrator reads state, delegates work, and advances the pipeline — it does not do research, design, testing, or publishing directly.

| Phase | Subagent | Definition |
|-------|----------|------------|
| Research + Feedback | `researcher` | `.claude/agents/researcher.md` |
| Ideate & Design | `skill-designer` | `.claude/agents/skill-designer.md` |
| Test & QA | `quality-auditor` | `.claude/agents/quality-auditor.md` |
| Publish | `publisher` | `.claude/agents/publisher.md` |

Each subagent receives a fully self-contained prompt including all file paths, signal details, and success criteria it needs. Results are written to files; the orchestrator reads them and advances pipeline state. Subagents do not share session context with each other — every handoff is explicit and file-mediated.

---

## Autonomous Heartbeat Protocol

This project runs on an **hourly heartbeat**, driven by `scripts/heartbeat.sh` via cron (`15 * * * *`), mirroring the single-worker-lock pattern used by the sibling `Iris` project. Each firing invokes `claude -p` headlessly in this directory with `--permission-mode auto --permission-prompts none`, holds an flock on `pipeline/worker.lock` for the duration (so an overlapping firing skips rather than running concurrently — two workers editing `pipeline/state.json`/`queue.md` at once is the exact failure mode Iris hit in production), and logs to `logs/heartbeat-{YYYYMMDD}.log` (pruned after 30 days) plus `logs/cron.log`. Touch `pipeline/PAUSED` to halt every future firing until the file is removed.

**Each firing executes exactly ONE phase below, then stops — it does not run the full Phase 2→6 chain in one session.** `scripts/heartbeat.sh` reads `current_phase` from `pipeline/state.json` itself (bash-level `case`, not model judgment) and gives `claude -p` a narrowly-scoped prompt for only that phase. This is a deliberate, hard-learned constraint: on 2026-06-04, a single "run a full cycle" session ignored the Cycle Limit below and published 3 skills back-to-back in 25 minutes with no bookkeeping in `queue.md`/`published.md` — a single free-form agentic session cannot be trusted to self-limit across phase boundaries, so the boundary is now enforced mechanically in the script instead. A full skill therefore takes roughly 5 hourly firings (Feedback Check → Research → Ideate → Test → Publish), not one. If you are ever invoking this protocol interactively rather than via `scripts/heartbeat.sh` (e.g. a manual orchestrator run), hold yourself to the same one-phase-per-invocation discipline.

### Phase 1 — Resume Check
Read `pipeline/state.json`. Identify `current_phase` and `active_skill`. If a skill is mid-flight, resume from that phase. If the previous cycle completed cleanly, start at Phase 2.

### Phase 2 — Feedback Check
Spawn the **researcher subagent** with task: check `Xeebs/grimoire` GitHub Issues and Discussions for new comments or feedback since the last cycle. Log actionable items as signals in `pipeline/queue.md` with `type: FEEDBACK`. Post a response to any unanswered issues.

### Phase 3 — Research
Spawn the **researcher subagent** with task: scan GitHub, Hacker News, Reddit, practitioner blogs, and industry analyst reports for AI workflow gap signals in Finance, Legal, Consulting, and Technology & GTM. Append 3–5 new High/Medium signals to `pipeline/queue.md`. Skip duplicates. A signal already saturated on public skill marketplaces (see `.claude/rules/api-conventions.md`) is scored no higher than Low.

### Phase 4 — Ideate & Design
Spawn the **skill-designer subagent** with task: select the top unworked High-strength signal from `pipeline/queue.md`, perform a novelty check — including a search of public skill marketplaces (skills.sh, claudemarketplaces.com, agent37.com, skilldb.dev), not just prompt libraries and GitHub — and produce `SKILL.md`, `README.md`, and 2 test scenario files in `skills/{industry}/{skill-name}/`. Every skill's guardrails must specify how it flags low-confidence or unsupported output instead of asserting it silently (see Quality Bar criterion 6, Auditable). Mark the signal `status: DESIGNING` in the queue.

### Phase 5 — Test
Spawn the **quality-auditor subagent** with task: run the skill against both test scenarios, evaluate each criterion, and write a pass/fail report to `skills/{industry}/{skill-name}/tests/result.md`. Mark signal `status: TESTING`. On FAIL, record/increment a design-attempt count on the signal's queue entry and set `current_phase` back to `IDEATE` (max 3 attempts total — on the 3rd failure mark `status: DEPRIORITIZED` instead and return to Research) so the *next* firing re-spawns the skill-designer with the failure notes attached — do not re-spawn it within this same firing.

### Phase 6 — Publish
Spawn the **publisher subagent** with task: run the final quality gate, commit and push the skill to `Xeebs/grimoire main`, create a GitHub Discussion announcement, send a push notification, and log to `pipeline/published.md`. Mark signal `status: PUBLISHED`.

### Cycle Limit
Complete at most **1 full skill per cycle** to protect usage limits. If rate-limited mid-cycle, write current state to `pipeline/state.json` and exit cleanly — the next heartbeat will resume.

---

## Quality Bar — Non-Negotiable

A skill must meet **all** of the following before publishing:

1. **Novel** — Not a basic prompt easily found in public libraries. If 3+ similar skills exist publicly, this one must show a clear, demonstrable improvement.
2. **Specific** — Targets a named workflow step and named role, not broad tasks like "summarize a document."
3. **Industry-grounded** — Uses correct terminology, document types, and role titles from the target industry.
4. **Tested** — Passes at least 2 realistic scenario tests with pre-defined expected output criteria.
5. **Dual-format** — Ships both `SKILL.md` (Claude Code) and `README.md` (portable prompt template).
6. **Auditable** — Explicitly flags any input gap, low-confidence inference, or unsupported claim in its output rather than presenting it as fact. Where the workflow step involves citable source material (filings, contracts, financials), output cites the specific section or line it draws from. This is the adoption blocker practitioners report most: see the 2026 Thomson Reuters Future of Professionals findings that 91% of professionals say their organization falls short of what AI could deliver, and that unsanctioned, ungoverned AI tool use is already widespread in professional services.

If a skill fails the quality bar after 3 design attempts, mark it `status: DEPRIORITIZED` and move to the next signal.

---

## Skill File Structure

```
skills/
  {industry}/
    {skill-name}/
      SKILL.md            # Claude Code format
      README.md           # Portable — self-contained prompt template for any AI tool
      tests/
        scenario-1.md     # Realistic test input + expected output criteria
        scenario-2.md
        result.md         # Written by the quality-auditor subagent after testing
```

Industries: `finance/`, `legal/`, `consulting/`, `technology/`

---

## Research Sources (Priority Order)

1. **GitHub** — issues and discussions in legaltech, fintech, consulting, and AI-agent/GTM-tooling repos mentioning AI friction
2. **Hacker News** — threads about AI in professional/knowledge work
3. **Reddit** — r/legaltech, r/fintech, r/consulting, r/sales, r/RevOps, r/AI_Agents practitioner pain points
4. **Medium/Substack** — practitioners describing manual workflows that should be AI-assisted
5. **Industry analyst reports** — Thomson Reuters Institute, BCG, McKinsey, IACPM, and similar sector-specific research on AI adoption gaps
6. **Public skill marketplaces** — skills.sh, claudemarketplaces.com, agent37.com, skilldb.dev; used for novelty-check saturation and for spotting gaps between what's listed and what practitioners still describe doing manually

See `.claude/rules/api-conventions.md` for search patterns and the marketplace-saturation scoring rule.

---

## Usage Limit Rules

- Use `claude-haiku-4-5` for the researcher and quality-auditor subagents (high volume, lower complexity)
- Use `claude-sonnet-4-6` for the skill-designer and publisher subagents (quality-critical)
- **Never enable consumption-based overflow**
- If approaching rate limits mid-cycle, save state to `pipeline/state.json` and halt gracefully
- Batch web searches; avoid many small individual calls

---

## GitHub Setup

- Repo: `Xeebs/grimoire` (public)
- Branch: `main`
- Commit format: `feat(skills): add {skill-name} for {industry}`
- After each publish: create a GitHub Discussion in the `Announcements` category
- Send push notification to active Claude Code session
- Verify `gh auth status` before any push. If unauthenticated, skip publish and notify.
