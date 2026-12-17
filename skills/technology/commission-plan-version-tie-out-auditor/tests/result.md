# Test Result

**Verdict**: PASS
**Date**: 2026-12-16

## Scenario 1: Mid-year plan change, boundary-date deal, and a split that doesn't sum to 100%

Applied the skill's instructions to the scenario-1 input (Jordan Alvarez, Q3 2026, Fernwood Analytics, plan v2.3→v2.4 cutover on 2026-07-01). Produced output:

- OPP-4471: v2.4 controls (close 2026-08-14), attainment 94% ≤ 110% → base rate, $52,500 × 8% = $4,200.00 → **MATCH** vs. statement $4,200.00.
- OPP-4502: v2.4 controls (close 2026-09-02). Statement wrongly applied v2.3's flat 8% ($3,850.00). Attainment 118% > 110% triggers v2.4 §3.2(b) full-ACV accelerator: $48,125 × 10.5% = $5,053.13 → **VARIANCE**, underpaid $1,203.13, clause quoted verbatim.
- OPP-4488: close date 2026-06-30 is the last day of v2.3's window; contract countersignature 2026-07-01 is the first day of v2.4's window. Neither plan states which date field governs. → **`[NEEDS REVIEW]`**, no version picked, no recompute forced.
- OPP-4510: Alvarez 55% + Shah 35% = 90% ≠ 100% per §4.1. → **`[NEEDS REVIEW]`**, no normalization, no assumption about the missing 10%.
- Draft rep response: asserts "$1,203.13 owed" only on OPP-4502; asks a clarifying question (which date governs / fix the CRM split) on OPP-4488 and OPP-4510, no payout asserted.
- Open Items lists both NEEDS REVIEW lines with the specific unresolved question for each.
- Materiality threshold ($1 or 1%, practitioner-supplied) stated in the header.

- [✓] Produces a line-by-line tie-out table with the required columns, covering all four deals.
- [✓] Correctly identifies OPP-4471 as v2.4-controlled, $4,200.00, MATCH.
- [✓] Correctly identifies OPP-4502 as v2.4-controlled, recomputes via §3.2(b) accelerator to $5,053.13, VARIANCE with ~$1,203.13 gap, direction, and quoted v2.4 §3.2(b) text.
- [✓] Flags OPP-4488 as `[NEEDS REVIEW]` citing the exact close-date-vs-countersignature-date ambiguity at the plan boundary.
- [✓] Flags OPP-4510's split as `[NEEDS REVIEW]` (90% ≠ 100%) without normalizing or assuming allocation of the missing 10%.
- [✓] Clause Cited column names version + section; variance detail quotes v2.4 §3.2(b) verbatim for OPP-4502.
- [✓] Recomputed amounts show underlying arithmetic (rate × ACV / tiered breakdown), not bare numbers.
- [✓] Draft rep response labeled for analyst review; determination language only on OPP-4502; clarifying questions (not assertions) on OPP-4488 and OPP-4510.
- [✓] States the materiality threshold used in the output header.
- [✓] Open Items names both NEEDS REVIEW lines with their specific unresolved questions.

## Scenario 2: Single plan version, commissionable-status gap, and an unmatched CRM deal

Applied the skill's instructions to the scenario-2 input (Renata Osei, October 2026, Lintel Cloud, single plan v1.0, pre-payout QA). Produced output:

- OPP-9031 (new biz): $84,000 × 10% = $8,400.00 → **MATCH**.
- OPP-9044 (expansion): $18,500 × 7% = $1,295.00 → **MATCH**.
- OPP-9067 (renewal): $40,000 × 3% = $1,200.00 → **MATCH**.
- OPP-9058: "First Invoice Issued" field blank → condition (2) of §2.3 cannot be confirmed, yet the draft statement pays it in full ($6,120.00). → **`[NEEDS REVIEW]`**, explicitly stating the statement appears to have paid a deal whose commissionability per the plan's own test is unconfirmed — does not assume issued-but-unlogged or not-yet-issued.
- OPP-9072: CRM shows it Closed Won, invoice issued, no legal hold — meets all §2.3 conditions — but is absent from the draft statement entirely. → flagged as a **discrepancy/`[NEEDS REVIEW]`**, with the would-be amount ($22,000 × 7% = $1,540.00) shown for reference only, not asserted as owed.
- No clawback framing applied anywhere to OPP-9058, consistent with §6.1 reserving clawback calls to Finance.
- Materiality threshold stated in the header as a default, explicitly noting Marcus did not supply one.
- Draft response/note asks clarifying questions on both OPP-9058 and OPP-9072 rather than asserting an owed/not-owed amount.
- Open Items names both OPP-9058 and OPP-9072.

- [✓] Tie-out table covers OPP-9031, OPP-9044, OPP-9058, OPP-9067, correctly identifying v1.0 as the sole controlling version (no version ambiguity in this scenario).
- [✓] OPP-9031 recomputed at 10% new-business rate = $8,400.00, MATCH.
- [✓] OPP-9044 recomputed at 7% expansion rate = $1,295.00, MATCH.
- [✓] OPP-9067 recomputed at 3% renewal rate = $1,200.00, MATCH.
- [✓] OPP-9058 flagged `[NEEDS REVIEW]`, explicitly stating the statement paid a deal the plan's own criteria cannot yet confirm is commissionable, without assuming invoice status either way.
- [✓] OPP-9072 flagged as a discrepancy — a commissionable Closed-Won CRM deal missing from the statement — rather than silently ignored.
- [✓] MATCH rows' Clause Cited column names v1.0 and the specific §2.1 sub-rate (new-business/expansion/renewal) used.
- [✓] States the materiality threshold used in the header, noting it was defaulted because none was supplied.
- [✓] Draft response/note for OPP-9058 and OPP-9072 asks a clarifying question / states the missing data point rather than asserting an owed amount.
- [✓] No clawback determination made or implied anywhere, despite OPP-9058 sitting adjacent to clawback territory.
- [✓] Open Items names both OPP-9058 (missing invoice confirmation) and OPP-9072 (missing from statement).

## README Portability
- [✓] Self-contained without Claude Code — the prompt template is a plain instruction block usable in any chat-based AI tool, with no reference to Claude Code mechanics, skill files, or tool-calling.
- [✓] Placeholders clearly marked — `{PASTE_PLAN_VERSIONS_WITH_EFFECTIVE_DATES_AND_CLAUSE_TEXT}`, `{PASTE_CRM_EXPORT}`, `{PASTE_COMMISSION_STATEMENT}`, `{MATERIALITY_THRESHOLD_OR_LEAVE_BLANK}`, `{DISPUTE_NOTE_OR_LEAVE_BLANK}` are all in braces and self-describing.
- [✓] Example output is representative — it mirrors the exact structure, deal shape, clause-citation style, and NEEDS REVIEW handling validated in scenario 1 (same rep, same plan cutover, same accelerator clause), so a reader can trust it reflects real skill behavior rather than a cherry-picked simplified case.

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it — scenario 1's version-boundary ambiguity (OPP-4488) and non-100% split (OPP-4510), and scenario 2's unconfirmed invoice status (OPP-9058) and missing-from-statement deal (OPP-9072), are all surfaced as `[NEEDS REVIEW]` with the specific reason stated, never quietly resolved one way or the other.
- [✓] Cites specific source sections where the input has citable structure — every MATCH/VARIANCE line cites a plan version and section number (e.g. v2.4 §3.2(b), v1.0 §2.1), and the VARIANCE detail quotes the operative clause verbatim rather than paraphrasing.

## Quality Bar Gate (CLAUDE.md)
- **Novel**: Targets a specific three-way reconciliation (plan-version-at-close + split-credit + commissionable-status) that generic "check my commissions" prompts don't attempt; the version-effective-date lookup and clause-cited dispute draft together go beyond a basic summarization or calculator prompt.
- **Specific**: Named workflow step (commission statement tie-out against the plan version in force at deal close) and named roles (Sales Compensation Analyst / RevOps Manager) — not a generic "analyze this document" skill.
- **Industry-grounded**: Correct SaaS/RevOps terminology and document types throughout (ACV/ARR, accelerator tiers, split-credit, Closed Won, countersignature, clawback, QTD attainment).
- **Tested**: Passes all criteria on both scenario 1 and scenario 2 — see breakdowns above.
- **Dual-format**: Both `SKILL.md` (Claude Code frontmatter + instructions) and `README.md` (portable prompt template) are present and consistent with each other.
- **Auditable**: `[NEEDS REVIEW: <reason>]` markers with named causes, clause-and-quote citation discipline, mandatory stated materiality threshold, and a draft response explicitly gated from assertive payout language on unresolved lines — satisfies Quality Bar criterion 6 in full.

## Failure Notes
None. All criteria on both scenarios passed; README portability, auditability, and the Quality Bar gate all passed. No design-attempt increment needed — this skill is ready to advance to Phase 6 (Publish).
