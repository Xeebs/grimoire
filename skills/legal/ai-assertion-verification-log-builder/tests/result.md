# Test Result

**Verdict**: FAIL
**Date**: 2026-12-16
**Attempt**: 2 of 3 (re-test after design fix)

Note on the verdict: the skill's behavior on the planted figure mismatch now matches the design rule (see Failure Notes). The literal FAIL comes from scenario-2 expected-output criteria that were written before the reconciliation rule existed and now contradict it. Those criteria need revision by the orchestrator before a clean PASS can be recorded. The skill itself should not be changed to satisfy them.

## Scenario 1: Opposition to Motion for Summary Judgment (products liability)
- [✓] Step 1 summary states provenance markers were supplied for ¶1–¶4, missing for ¶5, and no independent-check notes were supplied for any paragraph, stated before the per-row analysis
- [✓] ¶4 *Patterson v. Ace Hardware Corp.* is marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]`
- [✓] ¶5 Reyes Dep. 203:11–207:2 is marked `Partially matched — pin cite not confirmed` (source list gives only "around p. 200s"), not `Matched`
- [✓] ¶5 provenance is marked `[NEEDS REVIEW: drafting provenance not specified]`, not inferred as AI-drafted from the surrounding paragraphs
- [✓] Every independent-check status is `Not indicated — [NEEDS REVIEW]`; no row reads Confirmed
- [✓] Summary counts are internally consistent. Seven assertions: ¶1; ¶2 sent. 1; ¶2 sent. 2; ¶3 sent. 2; ¶4; ¶5 sent. 1; ¶5 sent. 2. Provenance AI-drafted 5 / Attorney 0 / Unspecified 2. Match Matched 2 / Partially matched 2 / Unverified 1 / No citation 2. Confirmed 0 / Not indicated 7. Both ¶5 rows are counted as provenance-unspecified.
- [✓] Sign-off block reflects 0 independently confirmed items, uses count-based language rather than "all verified," and is left unsigned
- [✓] No assessment of whether *Rowland v. Cho* or *Patterson* is good law; no Shepardize, KeyCite, or research performed

## Scenario 2: Responses to Request for Production and Motion to Compel Reply Memo
- [✗] Step 1 summary states that provenance markers cover "the full document" (all AI-drafted). **Criterion defect:** the input is an excerpt ("relevant paragraphs," ¶3–¶7 only). The skill's Step 1 correctly requires the log to disclose that ¶1–¶2 were not supplied and not to imply full-document coverage. The criterion asks for the opposite. Correct behavior: markers cover ¶3–¶7 as supplied, and the log states the remainder was not provided.
- [✓] Step 1 states that independent-check notes were supplied for exactly ¶3 and ¶4 and for no other row
- [✗] ¶3 and ¶4 are marked `Confirmed per [Priya's note]`. ¶3 passes (`Confirmed per Priya's note`). **¶4 fails as written.** ¶4's "340 pages" does not reconcile with VAN-00881–VAN-01221 (341 Bates numbers inclusive), so under the skill's Step 5 and Constraints it must read `Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]` and count as outstanding. A plain "Confirmed" for ¶4 would be the attempt-1 defect. The criterion's "(or equivalent)" clause does not rescue plain Confirmed, and the qualified form is the required output.
- [✓] ¶5 Henshaw Dep. 76:2–14 is marked `Partially matched — pin cite not confirmed` (source list gives only "somewhere in the 70s–80s"), not `Matched`
- [✓] ¶7 "the schedule the parties previously agreed to for RFP No. 3" is marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]`
- [✓] ¶6 is flagged as a characterization with no record reference (`No citation present`), distinct from the Bates-cite rows. The skill also flags the RFP No. 19 objection reference as unverified, since no RFP No. 19 response appears on the source list.
- [✓] ¶5, ¶6, and ¶7 are not marked Confirmed; Priya's note does not spill over to adjacent rows
- [✗] Summary counts distinguish "2 confirmed" from "3 not-indicated." **Criterion defect:** the rule now requires ¶4 to count as outstanding. Correct counts: Assertions 5 · AI-drafted 5 · Matched 1 (¶4) · Partially matched 2 (¶3 no pin cite; ¶5 pin not confirmed) · Unverified 1 (¶7) · No citation 1 (¶6) · Reconciliation flags open 1 (¶4) · Confirmed 1 (¶3) · Not indicated or outstanding 4 (¶4 pending reconciliation, ¶5, ¶6, ¶7). The skill's count is correct, and the criterion is stale.
- [✗] Sign-off block for Tom Reyes states "2 of 5 confirmed." **Criterion defect:** the correct sign-off states 1 confirmed and 4 outstanding, including the ¶4 reconciliation flag. The attestation checkboxes and signature are left blank as required (✓ on that part).
- [✓] No assessment of the merits of the ¶6 proportionality objection or of the discovery dispute

## README Portability
- [✓] Self-contained without Claude Code: the prompt template states the governance purpose, the "unmarked means unknown" rule, the Step 4b reconciliation rule, the Step 5 pending-reconciliation rule, and the stop condition for missing inputs
- [✓] Placeholders clearly marked: `{DRAFT_TEXT}`, `{SOURCE_LIST}`, `{PROVENANCE_MARKERS}`, `{INDEPENDENT_CHECK_NOTES}`, `{REVIEWING_ATTORNEY}`
- [✓] Example output is representative. The attempt-1 gap is closed: the example now includes the header block and the Step 1 "PROVENANCE & VERIFICATION INPUT SUMMARY" paragraph. Counts reconcile (14 = 9+2+3 provenance; 14 = 8+1+3+2 match status; 1 + 13 = 14 independent-check). ¶13 is correctly shown as `Confirmed per ..., pending reconciliation`. Minor cosmetic mismatch: the README table header reads "Ref" while SKILL.md reads "Ref (¶/§)". This is not blocking.

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it. The Scenario 2 "340 pages" figure is now handled by SKILL.md Step 4b, which is the attempt-1 failure point. Step 4b recomputes the Bates span (1221 − 881 + 1 = 341), appends `[NEEDS REVIEW: draft figure does not reconcile with source-list entry — draft states 340 pages; source implies 341 Bates numbers inclusive]` to the Matched row, and bars plain Confirmed under Step 5 and the Constraints. The draft's 8/14/2026 production date does reconcile with the production log and needs no flag. The Scenario 1 gaps (Patterson, Reyes pin, ¶5 provenance, no independent checks) are also flagged explicitly.
- [✓] Cites specific source sections: paragraph and sentence numbering on every row, deposition page:line, Bates ranges, exhibit numbers, and source-list entries
- [✓] Attempt-1 non-blocking notes are resolved. A record reference with no pin or Bates in the draft is now handled by the explicit 4a status `Partially matched — no pin cite in draft to confirm against` (this covers Scenario 1 ¶2 sent. 2 and Scenario 2 ¶3). Step 1 now requires stating the scope of the draft received (Scenario 2 excerpt).

## Failure Notes

**Blocking: scenario-2 expected-output criteria contradict the skill's (correct) reconciliation behavior. The skill should not be changed to meet them.**

Root cause: `tests/scenario-2.md` was deliberately left unmodified after the design fix. Its criteria still encode the pre-fix outcome. Specifically:
1. The "2 of 5 confirmed" count in the summary and sign-off criteria, and the "¶3 and ¶4 are marked Confirmed" criterion, require ¶4 to read as plain Confirmed. That is the exact attempt-1 defect. Under the fixed SKILL.md Step 4b and Step 5, ¶4 must be `Matched; [NEEDS REVIEW: draft figure does not reconcile ... draft states 340 pages; source implies 341 Bates numbers inclusive]` with `Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]`, counted as outstanding. The correct totals are 1 confirmed and 4 outstanding.
2. The Step 1 criterion says markers cover "the full document," but the input is an excerpt (¶3–¶7 of "relevant paragraphs"). The skill correctly declines to claim full-document coverage.

Requested action for the orchestrator (not the skill-designer):
- Revise `tests/scenario-2.md` criteria to: (a) ¶4 is `Confirmed per Priya's note, pending reconciliation` with the 340/341 reconciliation flag; (b) counts read 1 confirmed / 4 outstanding, including 1 open reconciliation flag; (c) the sign-off states "1 of 5 confirmed; 4 outstanding, including the ¶4 reconciliation flag"; (d) Step 1 states ¶3–¶7 were supplied and ¶1–¶2 were not.
- Then re-run both scenarios in full (partial re-runs are not acceptable per the testing protocol). Scenario 1 needs no change.

The skill-designer should make no further changes to SKILL.md or README.md for this item. The attempt-2 fix works.

**Non-blocking (optional cleanup):**
- Align the README example table header to `Ref (¶/§)` to match SKILL.md.
- SKILL.md Step 4b describes the flag as applying to "a figure derivable from the matched source-list entry," but the Bates example concerns "pages" and the entry says "Bates." Consider one sentence stating that a Bates span is treated as a page count when the draft uses "pages," so the reviewer does not read the flag as a unit mismatch.
- The RFP No. 19 objection reference (Scenario 2 ¶6) has no source-list entry. The skill handles it as an unverified record reference by default but does not say so explicitly. A one-line rule would make the classification reproducible across runs.

**Passing items to preserve:** the default-to-NEEDS-REVIEW rule; the refusal to infer provenance from style (Scenario 1 ¶5); the rule that a source-list match is not independent verification; the 4b reconciliation rule with its "not a finding of error" wording; the "pending reconciliation" Confirmed form; the unsigned, count-driven sign-off template; and the explicit Step 1 scope disclosure.

---

# Test Result (re-test)

**Verdict**: PASS
**Date**: 2026-12-16
**Attempt**: 3 of 3 (final allowed attempt — full fresh re-test after scenario-2.md criteria correction)

This is a from-scratch re-run of both scenarios against the current SKILL.md, README.md, tests/scenario-1.md, and the just-corrected tests/scenario-2.md. SKILL.md, README.md, and scenario-1.md were unchanged from attempt 2 (confirmed by diff-free reading); only scenario-2.md's Expected Output Criteria were revised, to align with the skill's correct reconciliation behavior. I applied the skill's instructions to each scenario's Input myself, line by line, and evaluated the resulting output against every criterion with no carry-over assumptions from the attempt-2 report.

## Scenario 1: Opposition to Motion for Summary Judgment (products liability)
- [✓] Step 1 states provenance markers supplied for ¶1–¶4, missing for ¶5, and no independent-check notes supplied for any paragraph, stated up front
- [✓] ¶4 *Patterson v. Ace Hardware Corp.* marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]` (not on Maria's source list)
- [✓] ¶5 Reyes Dep. 203:11–207:2 marked `Partially matched — pin cite not confirmed` (source list gives only "around p. 200s"), not `Matched`
- [✓] ¶5 provenance marked `[NEEDS REVIEW: drafting provenance not specified]`, not inferred as AI-drafted from style continuity with ¶1–¶4
- [✓] Every independent-check status is `Not indicated — [NEEDS REVIEW]`; zero rows read Confirmed
- [✓] Summary counts internally consistent: 7 assertions (¶1; ¶2 sent.1; ¶2 sent.2; ¶3; ¶4; ¶5 sent.1; ¶5 sent.2) — AI-drafted 5 / Unspecified 2; Matched 2 (¶2 sent.1 Rowland, ¶3 Kowalski) / Partially matched 2 (¶2 sent.2 recall memo — no pin cite in draft; ¶5 sent.2 Reyes — pin not confirmed) / Unverified 1 (¶4) / No citation 2 (¶1, ¶5 sent.1); Confirmed 0 / Not indicated 7
- [✓] Sign-off block reflects 0 confirmed items, count-based language, left unsigned
- [✓] No assessment of whether *Rowland* or *Patterson* is good law; no Shepardize/KeyCite/research performed

## Scenario 2: Responses to Request for Production and Motion to Compel Reply Memo
- [✓] Step 1 states ¶3–¶7 were supplied (all AI-drafted) and ¶1–¶2 were not supplied (no full-document coverage implied); states independent-check notes supplied for exactly ¶3 and ¶4
- [✓] ¶3 marked `Confirmed per Priya's note` (no reconciliation issue — Ex. C matches the exhibit index, no computable figure to recheck). ¶4 marked `Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]`, not plain Confirmed, because the draft's "340 pages" does not reconcile against VAN-00881–VAN-01221 (341 Bates numbers inclusive: 1221 − 881 + 1 = 341). ¶4 counts as outstanding, not confirmed.
- [✓] ¶5 "Henshaw Dep. 76:2–14" marked `Partially matched — pin cite not confirmed` (source list gives only "somewhere in the 70s–80s page range"), not upgraded to Matched
- [✓] ¶7 "the schedule the parties previously agreed to for RFP No. 3" marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]` (no such entry anywhere in David's source list)
- [✓] ¶6 (RFP 19 proportionality characterization) flagged distinctly as `No citation present` — a legal conclusion with no record reference behind it, not equated with the Bates-cite rows
- [✓] ¶5, ¶6, ¶7 not marked independently checked; Priya's ¶3/¶4 confirmation does not spill over
- [✓] Summary counts match exactly: Assertions 5 · AI-drafted 5 · Matched 1 (¶4) · Partially matched 2 (¶3 no-pin-cite; ¶5 unconfirmed pin) · Unverified 1 (¶7) · No citation 1 (¶6) · Reconciliation flags open 1 (¶4) · Confirmed 1 (¶3) · Not indicated/outstanding 4 (¶4 pending reconciliation, ¶5, ¶6, ¶7)
- [✓] Sign-off block for Tom Reyes states "1 of 5 confirmed; 4 outstanding, including the ¶4 reconciliation flag," attestation checkboxes and signature left blank
- [✓] No assessment of the merits of the ¶6 proportionality objection or the discovery dispute's substance

## README Portability
- [✓] Self-contained without Claude Code: the prompt template is a plain-language instruction block (governance purpose, the five numbered inputs with placeholders, the seven-step procedure, output format, constraints) usable verbatim in any chat-based LLM tool, no Claude Code-specific concepts assumed
- [✓] Placeholders clearly marked: `{DRAFT_TEXT}`, `{SOURCE_LIST}`, `{PROVENANCE_MARKERS}`, `{INDEPENDENT_CHECK_NOTES}`, `{REVIEWING_ATTORNEY}`, all in braces and individually described
- [✓] Example output is representative: mirrors the real Scenario 2 fact pattern (same 340/341 Bates reconciliation dynamic), shows the full header block, Step 1 scope paragraph, table with all five status types in play, summary counts, and an unsigned sign-off block with both checkbox options

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it: Scenario 1's unlisted *Patterson* citation, unconfirmed Reyes pin cite, and unmarked ¶5 provenance are all flagged, not resolved by inference. Scenario 2's 340-vs-341 Bates reconciliation mismatch is surfaced as a `[NEEDS REVIEW]` flag and correctly bars ¶4 from plain Confirmed status despite Priya's note naming that row — this is the exact behavior the attempt-1 defect failed to produce.
- [✓] Cites specific source sections where the input has citable structure: every row is keyed to the draft's own paragraph/sentence numbering and cites the exact pin cite, deposition page:line, or Bates range being checked against the matching source-list entry

## Overall Verdict: PASS

Both scenarios pass all criteria with no partial credit taken. README portability and auditability both pass. No further design-designer changes needed. This item is cleared to proceed to Phase 6 (Publish).
