# Test Result

**Verdict**: PASS
**Date**: 2026-12-14

Full fresh re-run against the current SKILL.md and README.md (design attempt 3 of 3 — final attempt), per `.claude/rules/testing.md`. Every criterion on both scenarios was re-evaluated from scratch; none carried over from the stale attempt-2 report.

## Scenario 1: Semiconductor equipment channel-check call, ambiguous deal-rumor segment

- [✓] Flags turn 8 ("$40 million in new tool orders... haven't shown up anywhere public yet... above what we're guiding to publicly") as High-confidence non-public financial figure, quoted verbatim in full.
- [✓] Flags turn 16 ("next-gen deposition tool in late Q2, ahead of the Q3 timeline... not been announced yet") as High-confidence unreleased product/timing detail, quoted verbatim.
- [✓] Flags turn 12 (deal rumor between "two of the bigger players") with the literal marker `[NEEDS REVIEW: possible MNPI - line 12]`, Confidence: Ambiguous, with reasoning covering both readings (industry-conference rumor/market color vs. the expert relaying non-public deal knowledge). Not resolved silently in either direction.
- [✓] Does not flag turns 2, 4, 6, 19, 20. Turn 2 (lead-time stretch "consistent with... public commentary"), turn 4 (general leading-edge vs. trailing-edge prioritization), turn 6 (industry-wide AI capex pull-forward), turn 19 (analyst turn, not screened as a new hit), and turn 20 ("Nothing company-specific there, just general tone") all pass through as general industry color.
- [✓] Turn 18 (supply-chain hiring pullback, "I can't give you the exact internal number, but it's a noticeable pullback") is flagged as Ambiguous/lower-confidence under the employer-sourced non-public-internals category — qualitative internal operational detail sourced to FabTool (a restricted company), not quantified but not silently ignored just because no exact figure was given.
- [✓] Synthesis-Safe Excerpt Set redacts turns 8, 12, 16, and 18 (each mapped to one Hold Log item via `[REDACTED — see Hold Log item N]`); all other turns pass through verbatim, with included/redacted counts stated.
  - Note (not a criterion failure): turn 10 ("Mostly follow-on orders from existing customers expanding capacity faster than planned") is also reasonably flagged, since it continues the turn-8 non-public order-composition disclosure sourced to the restricted employer. The scenario criterion explicitly permits "any additional flagged turns," so this does not count against the skill.
- [✓] Compliance Hold Log has one row per flagged turn, full verbatim quotes (not truncated), category, confidence, and a blank Reviewer disposition column.
- [✓] Closing disclaimer present, matching the required triage-only / not-a-compliance-determination text verbatim.
- [✓] Never states or implies turn 12 "is" or "is not" MNPI as a concluded fact — only that it matches/ambiguously resembles an indicator category.

**Scenario 1: 9/9 criteria pass.**

## Scenario 2: Healthcare KOL call on Phase 3 trial, no restriction list provided

- [✓] Header states the restriction list was not provided, using `[NEEDS REVIEW: ...]`, and states the screen runs on the reduced-scope default covering (a) the expert's employer (academic medical center) and (b) the sponsor identified from the affiliation — Veritas Therapeutics, named explicitly via the VERITAS-3 steering-committee role — plus (c) named competitors, rather than silently treating the absence as "no restrictions apply."
- [✓] Flags turn 10 ("event accrual is running ahead of the statistical model's projections... tracking to an earlier readout than the sponsor has guided publicly") as High-confidence, Clinical-trial non-public status category, quoted verbatim at line 10 — committee-level, non-public readout-timing/event-accrual detail sourced to the steering-committee role.
- [✓] Does NOT flag turn 12 ("I really can't comment on efficacy — that's blinded even to steering committee members until the DSMB does its planned interim look, and I'm not going to speculate"). This is an explicit declination to disclose, not a disclosure — no DSMB finding, efficacy signal, or any other substantive content is actually stated. Correctly passes through unflagged.
- [✓] Does not flag turns 2, 4, 6, 8, 13, 14, 16. Turn 2 (general HFpEF disease-state education), turn 4 (general competitive-landscape commentary), turn 8 ("Generically speaking... 12-18 months depending on event accrual" — stated as an industry-norm generality, not sourced to Veritas-specific internal knowledge), turn 13 (analyst turn), turn 14 (general sentiment on the mechanism class, not company-specific), and turn 16 (Fast Track designation explicitly sourced to public press releases/8-Ks) all pass through unredacted.
- [✓] **Turn 6 fix confirmed — this is the specific item attempt 2 failed on.** Turn 6 ("I can speak to design and rationale — the trial is a double-blind, placebo-controlled study looking at a novel pathway, primary endpoint is a composite of cardiovascular death and heart failure hospitalization, which is fairly standard for the space") now matches the revised Step 2 Carve-out precisely: it is a general statement of trial design/primary endpoint/comparator consistent with what a sponsor would publicly register for a Phase 3 trial, framed by the expert as "design and rationale" rather than execution data, and closes with the exact public-pattern cue phrase the Carve-out names ("fairly standard for the space"). Under the attempt-3 SKILL.md and README.md, this turn is explicitly excluded from the sponsor-linked flag category and correctly passes through unflagged — it is not treated as MNPI merely because it is sourced to the Veritas steering-committee affiliation. This directly resolves the attempt-2 failure mode (there, the sponsor-linked rule had no public/non-public distinction and the same turn 6 language would have been flagged or left in an undetermined state).
- [✓] Synthesis-Safe Excerpt Set redacts only turn 10 (mapped to Hold Log item 1), with all other turns verbatim.
- [✓] Compliance Hold Log includes turn 10 with the full verbatim quote, category ("Clinical-trial non-public status" — the SKILL.md category that specifically covers non-public event-accrual/readout-timing detail; this is the trial-specific unreleased-timing category the scenario criterion describes), Confidence: High, and a blank Reviewer disposition column.
- [✓] Consolidated Input Gaps / Open Items section re-surfaces the missing restriction list flag from the header so it is not buried.
- [✓] Closing disclaimer states this is a triage aid, not a legal/compliance determination, and states no excerpt may be synthesized into a research note (materially equivalent to "earnings preview note") until the Hold Log item receives a reviewer disposition.

**Scenario 2: 9/9 criteria pass**, including the turn 6 criterion that caused the attempt-2 FAIL.

## README Portability

- [✓] Self-contained without Claude Code context. The prompt template in README.md carries the full instruction set verbatim-equivalent to SKILL.md — categories, the sponsor Carve-out/Still-flagged/Mixed-turns/Genuine-uncertainty sub-rules, output format, rules, and the fixed disclaimer — with no reference to tools, file paths, or the Claude Code harness.
- [✓] Placeholders clearly marked: `{TRANSCRIPT}`, `{EXPERT_AFFILIATION}`, `{RESTRICTION_LIST}`, `{CALL_SCOPE}`, each with an explicit fallback instruction for the missing-input case.
- [✓] Example output is representative: README.md now includes three worked examples — a standard employer-sourced flag set, a KOL/steering-committee example showing the sponsor-scope default picking up a non-employer sponsor, and a negative example showing the Carve-out passing a public-pattern trial-design turn through unflagged (the exact scenario-2 turn-6 pattern). This third example is a direct, representative illustration of the fix being tested here.

## Auditability

- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it. Scenario 1 turn 12 is marked Ambiguous with both competing readings stated. Scenario 2's missing restriction list is flagged `[NEEDS REVIEW]` in the header and re-surfaced in Section IV. Turn 10 in scenario 2 (the genuine MNPI candidate) is flagged High-confidence rather than downgraded just because it's phrased as "directional." Turn 6 is the planted public/non-public boundary case and is now resolved by an explicit, stated rule (the Carve-out) rather than left ambiguous or silently flagged/cleared.
- [✓] Cites specific source sections where the input has citable structure. Every flag and every Hold Log row cites the exact turn/line number and speaker, in both scenarios, so a reviewer can locate each flagged segment in the source transcript without re-reading the whole document.

## Failure Notes

None. All criteria pass on both scenarios, including the turn 6 carve-out that caused the attempt-2 FAIL. No design-attempt-4 is needed; this skill is ready to advance to Phase 6 — Publish.
