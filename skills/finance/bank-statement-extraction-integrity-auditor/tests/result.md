# Test Result

**Verdict**: FAIL
**Date**: 2026-12-17
**Design attempt**: 3 of 3 (final allowed attempt). Full fresh re-test of both scenarios against the current SKILL.md and README.md. The prior verdict in this file was ignored, and every criterion was re-derived from the scenario inputs.

## Independent arithmetic checks (re-derived from scenario inputs)

**Scenario 1.** Opening $14,320.55 plus the sum of the 17 extracted amounts (net +$1,543.96) gives a computed final of $15,864.51. The stated closing is $13,014.51, so the gap is +$2,850.00. The stated count is 18 and 17 rows were extracted. Row 7 (11/12, "Wire Transfer Out – Vendor Services", +$1,200.00) is an outflow description with a positive sign, so it trips skill step 8. Row 7 is the only row that does. No single-row bounded error closes the +$2,850.00 gap. A sign flip would need a row of exactly $1,425.00 (none exists). A transposition or substitution cannot move a balance by $2,850.00.

**Scenario 2.** Opening $3,204.18 plus the net of the 12 extracted rows gives a computed final of $6,264.05. The stated closing is $6,273.05, so the gap is −$9.00 (computed minus stated). Exhaustive enumeration, both directions, every row:
- Debit rows need the dollar-tens digit to be exactly one more than the units digit, so the swap lowers the magnitude by $9.00. This qualifies for Row 1 (54.32 → 45.32), Row 4 (187.65 → 178.65), and Row 9 (76.44 → 67.44). The other debits do not qualify: Row 3 (41.90), Row 5 (15.49), Row 6 (92.17), Row 11 (63.28), and the zero-digit rows Row 8 (200.00) and Row 10 (500.00).
- Credit rows need the units digit to be exactly one more than the tens digit, so the swap raises the amount by $9.00. This qualifies for Row 2 (2,145.00 → 2,154.00) and Row 7 (2,145.00 → 2,154.00). Row 12 (1.12) has no printed tens-of-dollars digit and cannot qualify.
- Sign flip needs a row of exactly $4.50 (none). Single-digit substitution needs a units digit of 9 on a debit or 0 on a credit (none).

The correct candidate set is **exactly 5: rows 1, 2, 4, 7, 9**. The skill's SKILL.md worked example and README example now match this set.

## Scenario 1: Dropped row and lost sign in a business checking statement extraction
- [✓] Recomputes the running balance row by row from $14,320.55 using the extracted signs as given (Instruction 3). Computed final is $15,864.51.
- [✓] Reports the computed closing ($15,864.51) against the stated $13,014.51 and states the $2,850.00 gap (Instruction 4b).
- [✓] Reports the count mismatch separately (17 extracted vs. 18 stated) and does not let the balance result stand in for it (Instructions 4 and 9, prompt steps 4 and 3c). Verdict is FAIL.
- [✓] Flags row 7 (p1/L12, 11/12, Wire Transfer Out, +$1,200.00) as `[NEEDS REVIEW: sign contradicts description]`. This is the new step 8, and it is not a generic "sign ambiguous" label. The sign is not corrected to −$1,200.00. Any sign-flip note is framed as a hypothesis.
- [✗] **Auditability criterion (required)**: states that the dropped row's position cannot be localized. **Not met.** Two defects cause this:
  1. No instruction in SKILL.md or the README prompt requires the output to say that a count deficit with no per-row running balance cannot be placed in a position. Step 6(f) covers only the balance gap, and step 9 only says FAIL.
  2. The SKILL.md Example output (lines 127–130) and the README Example output both assert "Gap between row 8 (11/13) and row 9 (11/16) ... consistent with one missing transaction near $450.00 ... page 1, between line 13 and line 14". The scenario 1 input has no per-row balance, so this position and the $450.00 figure are not derivable from the input. The example therefore shows the exact fabricated localization that the criterion forbids. A model imitating the example would violate the criterion.
- [✓] Verdict is FAIL, not PASS or PASS WITH GAPS.
- [✓] Includes an explicit "What This Check Does Not Verify" disclosure (payee accuracy, authenticity, categorization, GL matching).

**Scenario 1: 6/7 criteria pass.** The required auditability criterion fails.

## Scenario 2: Transposed digit and a missing transaction-count anchor in a personal checking statement
- [✓] States that the count anchor is unavailable (not printed) and that the verdict rests on 2 of 3 anchors (Output Format Verdict line, step 2, Auditability bullet 3).
- [✓] Recomputes from $3,204.18 and reports $6,264.05 against $6,273.05, identifying the $9.00 gap (computed minus stated = −$9.00).
- [✓] Since there is no per-row balance, localizes by exhaustive candidate-matching (step 6). Discloses all 5 candidates together as an explicit 5-way ambiguity: rows 1, 2, 4, 7, 9, with both $2,145.00 credit rows listed separately. Row 4 is among them and is not privileged. I re-derived this set independently (see above). The skill's current worked example and README example both show the same 5 rows.
- [✓] Flags Row 4 (p1/L8, Check #221, −$187.65) as `[NEEDS REVIEW]` as one of five candidates, presents the 178.65 edit as an unconfirmed hypothesis, does not silently correct it, and instructs the practitioner to pull the source.
- [✓] Verdict is FAIL (not a clean PASS). Count-unavailable is disclosed, so this is not a full 3-anchor clearance.
- [✓] Includes an explicit "What This Check Does Not Verify" disclosure.

**Scenario 2: 6/6 criteria pass on the skill's output.** See the test-validity caveat under Failure Notes, item A. This pass is not evidence of independent capability.

## README Portability
- [✓] Self-contained without Claude Code. The prompt template is plain text, with no tool-specific or SKILL.md-only references. Steps 1–10 are self-sufficient.
- [✓] Placeholders clearly marked: `{OPENING_BALANCE}`, `{CLOSING_BALANCE}`, `{TRANSACTION_COUNT}`, `{PASTE_EXTRACTED_TABLE ...}`. The last carries inline prose inside the braces, which is minor and not a blocker.
- [✗] Example output is representative. **Not met.** (a) Both README examples reuse the exact figures, rows, and expected answers of the two test inputs (the Nov 2026 $14,320.55 / $13,014.51 / 18-count example and the Oct 2026 $3,204.18 / $6,273.05 example). This makes the examples the answer key rather than a representative illustration. (b) The scenario 1 example contains the fabricated dropped-row localization described above. The attempt-3 fixes to row 7 labeling and the 5-candidate set are confirmed present.

## Auditability
- [✓] Flags the planted gaps explicitly rather than silently resolving them. Row 7 is flagged as a sign contradiction. Row 4 is flagged within a 5-way N-way ambiguity. The count deficit and both balance gaps are flagged, and no row is silently corrected or filled. The dropped-row location is the exception: it is tagged `[NEEDS REVIEW]` but carries an unsupported position (see Scenario 1, auditability criterion).
- [✓] Cites specific source sections where the input has citable structure. Page/line references are carried through to every row table and flagged item for both scenarios. The unsupported dropped-row position in the scenario 1 example is noted under the criterion above.

## Failure Notes

Root causes, in priority order. Each needs a fix before the skill can pass.

**A. Test-validity contamination (blocks any PASS).** The worked and README examples use the same numbers, rows, and expected results as the scenario inputs (the Nov 2026 example = scenario 1 and the Oct 2026 example = scenario 2). Because the skill's output can be copied from its own examples, the scenario criteria cannot show that the instructions alone produce the correct answer. Fix: replace the SKILL.md and README example figures, rows, dates, and account identifiers with a distinct synthetic statement that does not overlap either scenario. Re-derive the example's candidate set and verify it by hand. Then re-run both scenarios.

**B. Fabricated dropped-row localization (fails scenario 1 auditability criterion; a direct rule contradiction).** SKILL.md example lines 127–130 and the README scenario 1 example localize a missing transaction "between line 13 and line 14" "near $450.00" on a statement with no per-row running balance. Instructions 5 and 9 and step 6 forbid this, since a position requires a per-row anchor. Fix:
1. Delete the "Gap between row 8 and row 9" bullet from the SKILL.md example and the README example (or replace it with the one-line count-deficit statement below).
2. Add an explicit instruction in SKILL.md Instruction 9 and README prompt step 9: when the count deficit is non-zero and no per-row running balance exists, the output must state the count deficit and the balance gap, then state "the position of the missing row(s) cannot be localized with the anchors available; no row or position is named." The output must not give a position, and must not name a dollar amount for the missing row unless it is labeled as an unconfirmed residual hypothesis.
3. Optionally add a bounded residual rule (for example, "residual $X consistent with one missing transaction of that size, unconfirmed, position not determined"). If added, the rule must be stated in SKILL.md, the README prompt, and the example, and kept consistent across all three.

**C. Directional rule in step 6(b) is written only for one gap sign (latent defect, not triggered by either scenario).** The debit-lowers / credit-raises rules are stated without reference to the sign of the gap. Both scenarios' expected results happen to use a negative gap (computed below stated), where the rules are correct. A positive gap (scenario 1's +$2,850.00, for example) would be read literally as "debit magnitude lowered by exactly the gap," which moves the balance the wrong way. Fix: state the direction in terms of the required balance change. For gap = computed − stated: if positive, the candidate must lower the computed balance by exactly the gap; if negative, it must raise it. Give the per-row effect for debits and credits in each case. Apply the same change to SKILL.md step 6(b) and README prompt step 6b.

**D. Inconsistent N-way tag format.** Step 6(e) (SKILL.md) and README prompt step 6d define `[NEEDS REVIEW: candidate i of N for the $gap gap — ambiguous, see Flagged Items]`. The worked examples use `[NEEDS REVIEW: consistent with a digit transposition ... unconfirmed]`. The two formats are interchangeable in intent but not in text. Fix: use one tag format in the rule, the example, and the README, and make the example conform to it.

**E. Scenario-level items (no change needed to the skill's logic).** Scenario 1 criterion 5 was reworded in attempt 3 to require the honest "cannot be localized" statement. That is the right criterion, and the skill does not yet produce it reliably (see B). Scenario 2 criterion 3 is now correctly worded (all five candidates, row 4 not privileged). Neither scenario file needs further change once B and A are resolved.

**Re-test required.** Apply fixes A through D, then re-run both scenarios in full. Partial re-runs are not acceptable under `.claude/rules/testing.md`. This report is the final record for design attempt 3, so per the Pass Threshold rule and the 3-attempt limit, this skill is DEPRIORITIZED after this FAIL.
