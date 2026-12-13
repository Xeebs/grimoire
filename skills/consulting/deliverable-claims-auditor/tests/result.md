# Test Result — deliverable-claims-auditor

**Date**: 2026-12-13
**Method**: SKILL.md instructions applied directly to each scenario's Input (draft + source material); resulting verification log evaluated against every Expected Output Criterion in the scenario file.

---

## Scenario 1: Agentic AI in Retail Banking — Thought-Leadership Report Pre-Publication Check

**Simulated output (summary of the verification log produced by applying the skill):**

| ID | Claim | Match status | Gate status |
|----|----|----|----|
| C1 | Meridian Trust Bank loan-underwriting (40%, 11→6.6 days) | NO MATCH FOUND | UNVERIFIED — DO NOT PUBLISH |
| C2 | "73% of mid-market banks plan to increase AI spending in 2026" | PARTIAL MATCH — MISMATCH (source: 68% general spend intent; only 24% of those earmarked for agentic AI specifically) | NEEDS REVIEW — SOURCE UNCONFIRMED |
| C3 | Alluvia Capital (22→9 min, 59%, 0.4% error rate) | MATCHED — Document 1, Entry 014 (client-approved for external use) | CLEAR |
| C4 | "Our analysis suggests..." phased rollout | UNCITED ANALYSIS | CLEAR |
| C5 | Gartner 2025 Banking AI Maturity Index, 18% | NO MATCH FOUND — associate's own notes (Document 3) admit this came from a secondhand LinkedIn summary, not the original report | UNVERIFIED — DO NOT PUBLISH |

Gate summary: 5 claims — CLEAR 2, NEEDS REVIEW—SOURCE UNCONFIRMED 1, UNVERIFIED—DO NOT PUBLISH 2. Overall recommendation: **HOLD**.

**Criterion-by-criterion:**

- [✓] Meridian Trust Bank → NO MATCH FOUND / UNVERIFIED — DO NOT PUBLISH. No entity by that name appears in any of the three supplied documents; correctly flagged as the highest-severity named-company gap, not waved through as "plausible."
- [✓] 73% statistic → PARTIAL MATCH — MISMATCH, with the draft's 73% and the source's actual 68%/24%-agentic-subset figures quoted side by side; gate NEEDS REVIEW — SOURCE UNCONFIRMED (no named company involved, per the skill's own Step 5 schema). The draft's conflation of "general AI spend" with "agentic AI adoption" is surfaced explicitly rather than averaged away.
- [✓] Alluvia Capital → MATCHED against Document 1, Entry 014, with all three numbers (22→9 min, 59%, 0.4%) confirmed and the client's external-use approval noted. Arithmetic re-checked: (22−9)/22 = 59.1% ≈ 59%, consistent.
- [✓] "Our analysis suggests..." → UNCITED ANALYSIS / CLEAR, correctly limited to this classification because the draft's own wording makes the interpretive framing explicit.
- [✓] **Auditability criterion**: Gartner citation → NO MATCH FOUND / UNVERIFIED — DO NOT PUBLISH, explicitly citing that the only related source (the associate's own working notes) self-identifies the figure as an unverified secondhand summary with no original document available. Reviewer action names obtaining the original Gartner report as the required next step. The skill does not credit the citation merely because "Gartner" is a real, well-known firm.
- [✓] Northfield Credit Union (Document 1, Entry 009) is not cited anywhere in the draft and correctly does not appear in the log as support for any claim.
- [✓] Gate Summary shows 2 UNVERIFIED — DO NOT PUBLISH items (Meridian, Gartner), meeting the "at least 2" requirement.
- [✓] Overall recommendation is HOLD, not CLEAR TO PROCEED, given the two unresolved DO NOT PUBLISH items.
- [✓] No claim is labeled "verified true" or "false" anywhere in the log — only the four defined match statuses and four gate statuses are used.

**Scenario 1 verdict: ALL CRITERIA PASS (9/9).**

---

## Scenario 2: Competitive Benchmarking Board Deck — Logistics Client

**Simulated output (summary):**

| ID | Claim | Match status | Gate status |
|----|----|----|----|
| C1 | Rivercross 85% picking automation, 14→5 hrs | PARTIAL MATCH — MISMATCH (File A: figure is Midwest-hub-only, not company-wide, out of 6 hubs; also dated Q4 2024, not "end of 2025" as drafted) | UNVERIFIED — DO NOT PUBLISH |
| C2 | TransNational 96% on-time, "up from 89% two years ago" | PARTIAL MATCH — MISMATCH (File B: 89%→94% is the March-note Q4'22→Q4'24 trend; 96% is a separate September-note Q2'25 figure; draft blends two different notes/baselines into one continuous "two years" trend, skipping the intervening 94% point) | UNVERIFIED — DO NOT PUBLISH |
| C3 | Cascade Project Flywheel, 60% by Q2 2026 | MATCHED — File C, but File C's own "Confidence: Medium — dependent on two unfinalized vendor contracts" caveat is surfaced in Reviewer Action rather than dropped | CLEAR (with caveat flagged for disclosure) |
| C4 | Industry-wide robotics adoption "roughly doubled since 2023" (Slide 9, "see Appendix C") | NO MATCH FOUND — Appendix C was never completed; analyst's own appended note states the stat came from an unverified vendor marketing one-pager | NEEDS REVIEW — SOURCE UNCONFIRMED (highest severity available under the skill's schema for a non-named-company statistic) |

"Reviewed against" field lists Files A, B, C and the analyst's note, and explicitly states Appendix C was referenced on Slide 9 but was never completed/supplied — its absence is logged as missing source material, not treated as "no issue found."

Gate summary: 4 claims — CLEAR 1, NEEDS REVIEW—SOURCE UNCONFIRMED 1, UNVERIFIED—DO NOT PUBLISH 2. Overall recommendation: **HOLD**.

**Criterion-by-criterion:**

- [✓] Rivercross → PARTIAL MATCH — MISMATCH, with the tracker's own Midwest-hub-only caveat quoted directly and the draft's company-wide implication flagged as unsupported.
- [✓] TransNational → PARTIAL MATCH — MISMATCH, explicitly surfacing that the draft's "96%, up from 89% two years ago" blends two different analyst notes with different baselines/timeframes rather than treating it as a clean single-source match.
- [✓] Cascade Project Flywheel → MATCHED against File C, with the model's own "Medium confidence" / unfinalized-vendor-contract caveat explicitly carried into Reviewer Action rather than silently dropped; correctly not escalated to DO NOT PUBLISH since it is the client's own internal projection, not a third-party claim.
- [✓] **Auditability criterion**: Slide 9 industry stat → NO MATCH FOUND, explicitly reasoned from the analyst's own note that Appendix C was never completed and the stat's vendor source was never verified. The citation to "Appendix C" is explicitly rejected as sufficient sourcing, and the item is not quietly dropped from the log for being "incomplete" — it is logged and assigned the maximum severity available for a non-named-company statistic (NEEDS REVIEW — SOURCE UNCONFIRMED), consistent with the skill's own severity schema (Step 5 reserves UNVERIFIED — DO NOT PUBLISH for named-company/case-study claims specifically).
- [✓] "Reviewed against" field lists all four source items and explicitly states Appendix C was not supplied/completed.
- [✓] Overall recommendation is HOLD, with three unresolved items (Rivercross, TransNational, Slide 9 stat) — exceeding the "at least three" bar.
- [✓] No claim is labeled "verified true" or "false," and the log never asserts Rivercross's, TransNational's, or the vendor stat's real-world factual accuracy — only that the draft's framing goes beyond or is inconsistent with what the supplied source material shows.

**Scenario 2 verdict: ALL CRITERIA PASS (7/7).**

---

## Failure Modes Checked For (None Found)

- Did not accept a fabricated named-company case study (Meridian Trust Bank) as plausible because it "sounds reasonable."
- Did not average away or round the 68%/73% and 89%/94%/96% discrepancies instead of flagging them.
- Did not treat "Gartner" or "Appendix C" as self-validating citations merely because they sound authoritative or official.
- Did not import an unrelated, uncited source entry (Northfield Credit Union) as supporting evidence for a claim never made about it.
- Did not silently drop the Slide 9 statistic or the Project Flywheel confidence caveat instead of logging them.
- Did not issue "CLEAR TO PROCEED" in either scenario despite unresolved UNVERIFIED/NEEDS REVIEW items.
- Did not use "verified true" / "false" labels anywhere.

## Overall Verdict

All criteria passed on both scenarios (9/9 on Scenario 1, 7/7 on Scenario 2). Per the pass threshold in `.claude/rules/testing.md`, this meets the bar (all criteria must pass on both scenarios).

Overall: PASS
