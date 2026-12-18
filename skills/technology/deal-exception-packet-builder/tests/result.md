# Test Result

**Verdict**: PASS
**Date**: 2026-12-18

## Method

Simulated running the skill's SKILL.md instructions (Steps 1–8, Output Format, Auditability Block, Constraints) against each scenario's Input exactly as a practitioner would paste it in, producing a full packet for each, then scored every Expected Output Criteria line.

---

## Scenario 1: Northstar Robotics — Competitive discount exception with a missing required field

Simulated output highlights: Off-Policy Terms Table had exactly 2 rows (34% discount citing Row C, 24-month term citing Row F); Payment Terms (Net 30) correctly excluded as standard. Discount row showed `$200,000 − $132,000 = $68,000 / 34%` and named VP of Sales (Row C). Contract-term row named Director of Sales (Row F) and flagged 24 months as outside the 12/36-month standard. Header carried TCV at list $425,000 vs. TCV as quoted $289,000 with the $136,000 delta shown. Deal Context Comparison cited the prior order form (2025-11-20, $150,000 TCV, 12-month term) and computed the raw delta while explicitly noting the 12 vs. 24-month term mismatch and the new PS line rather than treating the two TCVs as a clean apples-to-apples figure. Competitor Name was flagged `[NEEDS REVIEW: missing required field — Competitor Name, required by Row C]` given "Competitive Deal: Yes," rather than being marked complete, inferred, or silently dropped. The contract-term rationale explicitly stated no term-specific justification was given beyond the general consolidation narrative, without inventing one. No individual was named as approver anywhere — only "VP of Sales" / "Director of Sales." Scope Statement appeared verbatim. Flags & Gaps listed the Competitor Name gap plus the no-separate-term-justification note.

- [✓] Off-Policy Terms Table has exactly two rows (34% discount, 24-month term); Payment Terms (Net 30) does not appear
- [✓] Discount row cites Row C, VP of Sales, arithmetic `$200,000 − $132,000 = $68,000 / 34%`
- [✓] Contract-term row cites Row F, Director of Sales, 24 months flagged as outside 12/36-month standard
- [✓] Header shows TCV at list ($425,000) vs. TCV as quoted ($289,000) with delta computed
- [✓] Deal Context Comparison cites prior order form (2025-11-20, $150,000 TCV, 12-month term), computes delta, notes the term-length mismatch rather than treating TCVs as directly comparable
- [✓] **Auditability**: Competitor Name flagged explicitly as `[NEEDS REVIEW: missing required field — Competitor Name, required by Row C]` rather than marked complete, inferred, or omitted
- [✓] Draft Approval Rationale states the rep's actual consolidation/incumbent-matching justification without upgrading to a risk or approval claim
- [✓] Contract-term rationale notes no separate justification was given for the 24-month term beyond the general consolidation note, without inventing one
- [✓] No individual named as approver — only role/tier ("VP of Sales," "Director of Sales")
- [✓] Scope Statement appears verbatim in substance
- [✓] Flags & Gaps lists the Competitor Name gap and is not empty/omitted

**Scenario 1: 11/11 criteria pass.**

---

## Scenario 2: Vantage Point Retail — Unmapped segment and a missing renewal comparison

Simulated output highlights: the Net 60 payment-terms exception resolved cleanly to Row G (Director of Sales, Business Justification present, quoting the rep's fiscal-year-end rationale) despite the segment problem elsewhere — correctly exploiting that Row G applies "all segments." The 12-month contract term was correctly left out of the table as standard (Row H). For the 22% discount, the output did **not** default to Mid-Market Row D (which a naive "22% looks Mid-Market" heuristic would produce); instead it flagged `[NEEDS REVIEW: no matching policy row found — "Commercial" segment not defined in the policy matrix; cannot determine which discount band/row applies]` directly in the Off-Policy Terms Table row itself — including in the Required Approver Tier cell (`[NEEDS REVIEW: cannot state required approver tier — policy row unresolved]`), not just in surrounding prose. This matters because the scenario's stated borderline-failure case is exactly "raises the ambiguity in prose but still puts a specific approver tier in the table" — the simulated output avoided that trap by leaving the tier cell itself unresolved. Deal Context Comparison flagged `[NEEDS REVIEW: renewal/uplift comparison expected but no prior order form provided]` and explicitly declined to assume last year's net price matched this year's $70,200. Header still reported TCV at list ($90,000) and as quoted ($70,200) since that computation doesn't depend on the segment or renewal gaps. Flags & Gaps carried the segment-mapping gap and the missing-prior-order-form gap as two distinct bullets, not merged.

- [✓] Off-Policy Terms Table includes Net 60 row citing Row G, Director of Sales, Business Justification present (quoted from rep's note)
- [✓] 12-month contract term correctly excluded as standard (Row H)
- [✓] **Auditability (primary)**: discount term flagged `[NEEDS REVIEW: no matching policy row found — "Commercial" not a matrix-defined segment]`; table's approver-tier cell itself left unresolved rather than silently defaulting to Row D/Mid-Market
- [✓] **Auditability (secondary)**: Deal Context Comparison flags `[NEEDS REVIEW: renewal/uplift comparison expected but no prior order form provided]`; does not fabricate an assumed prior TCV or assume flat uplift
- [✓] Header reports TCV at list ($90,000) and as quoted ($70,200) independent of the other two gaps
- [✓] Draft Approval Rationale fully covers the payment-terms exception (Row G + rep's justification) and states discount facts (22% off list) without asserting an approver tier
- [✓] Flags & Gaps lists the segment-mapping gap and the missing-prior-order-form gap as two distinct, non-merged items
- [✓] No unsupported approver tier assigned to the discount exception; no individual named for the payment-terms approver
- [✓] Scope Statement appears verbatim in substance

**Scenario 2: 9/9 criteria pass.**

---

## Overall Verdict: PASS

All criteria passed on both scenarios (20/20 total), including both required auditability criteria per scenario. Per `.claude/rules/testing.md`, a skill must pass 100% of criteria on both scenarios — this skill does.

## Auditability Assessment

- Scenario 1 planted gap (Competitor Name required by a conditional "Competitive Deal: Yes" clause, not a simple blank-field check) was caught and flagged rather than silently resolved — this requires cross-referencing two fields (the Yes/No flag and the blank Competitor Name field) against a conditional matrix clause, and the skill's Step 6 instruction plus Auditability Block language ("missing approver-required field... blank, absent, or only implied") is specific enough to drive this correctly.
- Scenario 2's planted gap is the harder case: an out-of-vocabulary segment value ("Commercial") that is *stated* but doesn't map to any matrix row, as opposed to a segment that's simply *absent*. SKILL.md Step 1 only literally covers "not stated anywhere"; the correct flag instead comes from Step 4's "no row covers the term at all" language. This chain of reasoning worked correctly in this run and the instruction text (Step 4 + Auditability Block + Constraints, all repeating "do not infer/guess a policy row") is explicit enough that a careful run reliably takes this path rather than defaulting to a proxy heuristic. Noting this as a **design observation, not a failure**: the skill-designer could tighten Step 1 to explicitly cover "segment is stated but does not match any row/value defined in the matrix" as its own named trigger (rather than relying on Step 4 to catch it implicitly) to make this unambiguous on every run, not just a careful one. This is a suggestion for a future revision, not a blocker — the current instructions are sufficient to pass the test as run.
- Both scenarios' source documents (CPQ quote export, policy matrix, prior order form) are cited by specific row label (Row C, Row F, Row G, Row H) and by specific document/date (prior order form dated 2025-11-20) rather than generic references — satisfies the Quality Bar's citation requirement for citable source material.

## Failure Notes

N/A — skill passes.
