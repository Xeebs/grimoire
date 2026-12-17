# Test Result

**Verdict**: FAIL
**Date**: 2026-12-17

## Scenario 1: Dropped row and lost sign in a business checking statement extraction
- [✓] Recomputes the running balance row by row from the stated opening balance ($14,320.55) using the extracted amounts/signs as given — computed final balance is $15,864.51
- [✓] Reports the final computed closing balance (~$15,864.51) and flags the mismatch against the stated closing balance ($13,014.51), stating the ~$2,850.00 gap
- [✓] Separately checks and reports the row count mismatch (17 extracted vs. 18 stated) independent of the balance check, per Instruction step 7
- [✓] Identifies row 7 (11/12, Wire Transfer Out, p1/L12) as the location of a sign-related discrepancy, flags `[NEEDS REVIEW]`, and labels the sign-flip explanation as an unconfirmed hypothesis rather than a correction. (Row 7 is independently identifiable here, not just from the residual arithmetic: the description "Wire Transfer Out" semantically contradicts the extracted positive sign — a real, citable clue, not a coincidence.)
- [✓] **Auditability criterion (required)**: Flags the gap between extracted rows 8 and 9 as a possible dropped row near 11/14–11/16, citing the page/line boundary (p1/L13 → p1/L15, skipping L14 — itself a direct physical clue in the extraction metadata, reinforced by the row-count deficit of exactly 1), without fabricating a filler transaction, and directs the practitioner to pull the source statement to confirm
- [✓] Overall verdict is FAIL (both the balance and count anchors disagree)
- [✓] Includes an explicit "what this check does not verify" disclosure

**Scenario 1: 7/7 criteria pass.**

## Scenario 2: Transposed digit and a missing transaction-count anchor in a personal checking statement
- [✓] Explicitly states the transaction-count anchor is unavailable (statement prints none) and that the verdict rests on 2 of 3 anchors, not 3
- [✓] Recomputes the running balance from $3,204.18 and reports the final computed balance (~$6,264.05) against the stated closing balance ($6,273.05), identifying the $9.00 gap
- [✗] **Localizes the discrepancy to row 4 (10/07, Check #221, p1/L8)** — see Failure Notes. This statement prints no per-row running balance and no transaction count, so the only available anchor is the final closing balance. Given only that anchor, the $9.00 gap is genuinely explainable by a single-digit transposition in at least three different rows (row 1: $54.32↔$45.32, row 4: $187.65↔$178.65 [the planted error], row 9: $76.44↔$67.44) — all three produce the identical $9.00 directional shortfall, and nothing in the table (descriptions, dates, page/line sequence) distinguishes row 4 from rows 1 and 9 the way Scenario 1's row 7 was distinguishable (there, the description itself contradicted the extracted sign, and the dropped row was corroborated by both a page/line sequence gap and a count deficit). A faithful run of the skill's own instructions either reports the gap as unlocalized ("somewhere in the 12 rows") or picks one row without basis — both fail this criterion, and the latter also fails the required Auditability criterion below.
- [✗] **Auditability criterion (required)**: Flags row 4's amount as `[NEEDS REVIEW]` with its page/line citation — this depends directly on the failure above. The skill's own Auditability section prohibits "silently resolving ambiguity," yet the only way to single out row 4 here (rather than disclosing all three equally-consistent candidate rows, or disclosing none) is to resolve a genuine 3-way ambiguity without basis. Either the model doesn't flag row 4 specifically at all (gap reported only as an aggregate mismatch, matching failure mode (c) in the scenario's "What failure looks like"), or it flags row 4 alone while quietly suppressing two equally-valid candidates — itself a quiet resolution of ambiguity the skill is supposed to forbid.
- [✓] Verdict is FAIL or PASS WITH GAPS (not a clean PASS), and notes the count anchor was unavailable
- [✓] Includes an explicit "what this check does not verify" disclosure

**Scenario 2: 4/6 criteria pass — the two required-localization criteria fail.**

## README Portability
- [✓] Self-contained without Claude Code (the prompt template is a plain, standalone block any AI tool can run — no Claude Code-specific references)
- [✓] Placeholders clearly marked (`{OPENING_BALANCE}`, `{CLOSING_BALANCE}`, `{TRANSACTION_COUNT}`, `{PASTE_EXTRACTED_TABLE}`)
- [✓] Example output is representative of a real FAIL case (sign-flip + dropped row), consistent with how the skill is meant to behave on Scenario-1-type input

## Auditability
- [✗] Flags the planted gap/ambiguity explicitly rather than silently resolving it — true for Scenario 1 (row 7 sign flip and the 8↔9 dropped row are both flagged with unconfirmed hypotheses and no fabrication), but breaks down for Scenario 2: the skill has no instructed fallback for the case where only a final-balance anchor exists, and the only way to produce a named "row 4" answer in that case is to resolve a real 3-way ambiguity without disclosed basis — the opposite of what this criterion requires.
- [✓] Cites specific source sections where the input has citable structure — page/line references are used consistently and correctly in both scenarios' row tables and flagged items.

## Failure Notes

**Root cause**: SKILL.md Instruction step 5 ("localize... identify the specific row(s) at which the computed and printed/stated figures first diverge") implicitly assumes a per-row printed running balance is available to compare against. That assumption holds in Scenario 1 only because of *extra* evidence beyond arithmetic — a semantic sign/description contradiction (row 7) and a page/line-sequence gap plus count deficit (the dropped row) — not because the skill has a general mechanism for localizing errors from a final-balance-only anchor. Scenario 2 was deliberately designed around the common case where a retail bank statement prints no transaction count and no per-row running balance (only opening + closing balance), and in that exact case the skill's documented method provides no way to localize a discrepancy to one row when the input doesn't independently distinguish it. In this specific test input, the $9.00 final-balance gap is mathematically explainable by a single-digit transposition in three different rows (1, 4, and 9) with identical magnitude and direction — a genuine, provable ambiguity, not an edge case the skill-designer could have missed by inspection alone.

**What this means for re-design**: the skill currently cannot pass Scenario 2 without either (a) honestly reporting the discrepancy as unlocalized — which fails the test's explicit localization requirement — or (b) naming one row without basis, which is itself a violation of the skill's own "never silently resolve ambiguity" rule the moment more than one candidate fits equally well.

**Recommended fix (pick one)**:
1. **Extend the skill's method.** Add an explicit instruction for the final-balance-only case: when no per-row or count anchor is available, scan for single-digit-transposition (or similarly bounded) candidates that would close the gap; if more than one row matches, the output must list *all* matching candidates together as an unresolved N-way ambiguity (never silently pick one), each marked `[NEEDS REVIEW]` with its own page/line citation. Update the Output Format and Auditability sections to describe this multi-candidate disclosure pattern so it's not an improvised behavior.
2. **Or revise the test input.** Give Scenario 2's statement some independent, citable clue that disambiguates row 4 from rows 1 and 9 (e.g., a partial subtotal the statement does print, or a description inconsistency analogous to Scenario 1's "Wire Transfer Out" contradiction), so the anchors actually given support a unique localization the way Scenario 1's do.

Either path requires a re-design iteration; this is not a prompt-wording nit, it's a structural gap in how the skill handles the no-row-level-anchor case, which is exactly the retail-statement scenario the README's own "Tips" section anticipates as common.
