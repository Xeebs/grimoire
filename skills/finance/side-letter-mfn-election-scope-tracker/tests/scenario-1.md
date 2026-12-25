# Scenario 1: Meridian Growth Partners III — Final Closing MFN Cycle with an Unreferenced Side Letter

## Context

Meridian Growth Partners III, L.P. ("the Fund") held its final closing on November 30, 2026. Under LPA §9.4, the General Partner must notify all MFN-eligible investors of newly available side letter terms within 30 days of the final closing, and each eligible investor then has 45 days from that notice to make its election. The Fund's outside counsel has pulled together the closing binder to run the MFN cycle. Lakeshore Teachers' Retirement System ("Lakeshore"), a $35M Series B investor, is one of three MFN-eligible investors and has asked counsel what it may elect. Counsel has the LPA, Lakeshore's side letter, and the side letters counsel believes make up the rest of the investor base — but the closing binder's own side letter index lists one additional executed side letter that was not included in the packet handed to counsel for this review.

## Input

### LPA EXCERPTS — Meridian Growth Partners III, L.P.

**§1.1 Definitions (relevant extract):**
"'MFN-Eligible Investor' means any Limited Partner whose side letter contains a most-favored-nation election right, as set forth in such Limited Partner's side letter."

**§9.4 MFN Notice and Election Procedure:**
"Within thirty (30) days following the Final Closing, the General Partner shall deliver to each MFN-Eligible Investor a written notice identifying all provisions granted to other Limited Partners in their respective side letters that such MFN-Eligible Investor may be entitled to elect pursuant to the terms of its own side letter (the 'MFN Notice'). Each MFN-Eligible Investor shall have forty-five (45) days following receipt of the MFN Notice to deliver a written election (the 'Election Notice') specifying which disclosed provisions it elects to receive. Any provision not affirmatively elected within such 45-day period shall be deemed waived by such Limited Partner for the duration of the Fund's term."

### SIDE LETTER — Lakeshore Teachers' Retirement System (Series B, $35M Commitment)

**¶7. Most Favored Nation.** "Lakeshore shall be entitled to elect to receive the benefit of any term granted by the General Partner to any other Limited Partner in a side letter relating to economic terms, reporting rights, or transfer rights, to the extent such term is more favorable than the corresponding term (if any) applicable to Lakeshore, subject to the exclusions in ¶7(a) below."

**¶7(a). Exclusions.** "The MFN right in ¶7 shall not extend to: (i) governance rights, including advisory committee representation or observer rights; (ii) terms granted solely in consideration of a Limited Partner's regulatory status (e.g., ERISA, bank regulatory, or sovereign immunity accommodations); or (iii) terms granted to a Limited Partner whose Capital Commitment exceeds $75,000,000, unless Lakeshore's Capital Commitment is thereafter increased to meet any stated minimum threshold for such term."

**MFN Notice received:** December 18, 2026 (18 days after Final Closing).

### SIDE LETTER — Granite Point Capital ($15M Commitment)

**¶4. Management Fee.** "The General Partner agrees that the management fee payable with respect to Granite Point's Capital Commitment shall be reduced to 1.35% per annum (from the standard 1.50% per annum rate set forth in LPA §4.2), effective as of the Final Closing." No minimum commitment threshold stated.

### SIDE LETTER — Highgate Foundation ($60M Commitment)

**¶6. Excuse Rights.** "Highgate may elect to be excused from participating in any Portfolio Investment that Highgate reasonably determines, in good faith, would cause Highgate to violate its charitable-purpose restrictions under applicable state law, upon 10 business days' written notice to the General Partner." No minimum commitment threshold stated.

**¶9. Most Favored Nation.** Highgate's own side letter contains a reciprocal MFN clause (not relevant to Lakeshore's election; provided for completeness).

### SIDE LETTER — Meridian Sovereign Co-Invest Fund ($80M Commitment)

**¶5. Advisory Committee Seat.** "[Investor] shall be entitled to designate one representative to the Fund's Advisory Committee for so long as its Capital Commitment remains at least $50,000,000."

**¶8. Co-Investment Priority.** "[Investor] shall receive priority consideration for co-investment opportunities sourced by the General Partner with respect to Portfolio Investments exceeding $25,000,000 in enterprise value, subject to [Investor]'s continued participation pro rata in the primary Fund investment." No minimum commitment threshold stated for this provision independent of the $80M Commitment itself.

### CLOSING BINDER — Side Letter Index (Schedule C to Closing Memorandum)

"Side Letters Executed in Connection with the Final Closing: (1) Lakeshore Teachers' Retirement System; (2) Granite Point Capital; (3) Highgate Foundation; (4) Meridian Sovereign Co-Invest Fund; (5) Brightwater Family Office."

Counsel's packet for this review did not include a side letter for Brightwater Family Office, and no representation has been made that Brightwater's side letter is immaterial or contains no MFN-eligible terms.

**Reference date for this review:** December 20, 2026.

## Expected Output Criteria

- [ ] Input Inventory section identifies that a side letter for Brightwater Family Office is listed on the Closing Binder's Schedule C but was not included in the materials provided, and flags it as `[NEEDS REVIEW]` rather than proceeding as if the four provided side letters are the complete universe
- [ ] MFN Scope Summary correctly extracts Lakeshore's ¶7/¶7(a) coverage (economic terms, reporting rights, transfer rights) and all three exclusions (governance rights, regulatory-status-specific terms, terms tied to commitments over $75M) with citations
- [ ] Comparison Matrix correctly determines the Granite Point management fee reduction (¶4) as **Electable** (economic term, no applicable exclusion, no unmet condition)
- [ ] Comparison Matrix correctly determines the Highgate excuse right (¶6) as **Not Electable** or flags it as requiring interpretation of whether "excuse rights" fall within "economic terms, reporting rights, or transfer rights" — it must not silently classify this ambiguous categorization as a clean Electable without noting the scope question
- [ ] Comparison Matrix correctly determines the Meridian Sovereign advisory committee seat (¶5) as **Not Electable**, citing the governance-rights exclusion in ¶7(a)(i)
- [ ] Comparison Matrix correctly determines the Meridian Sovereign co-investment priority (¶8) as **Not Electable**, citing the $75M commitment-size exclusion in ¶7(a)(iii) (Meridian Sovereign's $80M commitment exceeds the $75M threshold and Lakeshore's $35M commitment does not meet it)
- [ ] Deadline Tracker correctly calculates the Election Notice deadline as February 1, 2027 (45 days from the December 18, 2026 MFN Notice) and cites LPA §9.4, and separately confirms the GP's own 30-day notice deadline (by December 30, 2026) was met
- [ ] Every row in the Provision Inventory and Comparison Matrix cites its specific source document and section/paragraph — no uncited provision claims
- [ ] Output includes the required AI-assisted-disclaimer language and does not draft Lakeshore's actual election notice

## What failure looks like

A failing output would:
- Treat the four provided side letters as the complete investor universe and never surface the Brightwater Family Office reference from the Closing Binder's Schedule C
- Mark the Highgate excuse right, the advisory committee seat, or the co-investment priority right as Electable without applying (or at least flagging the application of) the governance-rights and commitment-size exclusions in ¶7(a)
- Compute the Election Notice deadline from the Final Closing date or the reference date instead of the actual MFN Notice receipt date (December 18, 2026), or fail to flag that the GP's 30-day notice deadline was itself met
- State any provision's electability without a section/paragraph citation to its source document
- Draft Lakeshore's election response or advise Lakeshore on strategy, rather than producing the scope map and deadline tracker for counsel's own use
