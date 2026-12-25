# Scenario 2: Cobalt Ridge Partners II — Second Closing MFN Election with a Threshold Miss and an Undefined "Comparable Economics" Term

## Context

Cobalt Ridge Partners II, L.P. ("the Fund") held its second closing on October 1, 2026. Hartwell Family Office ("Hartwell"), a $20M Series A-2 investor admitted at the second closing, has submitted a written MFN election request dated December 1, 2026 to the Fund's Chief Compliance Officer, citing its side letter's MFN clause and asking which terms from other investors' side letters it may elect. The CCO has pulled Hartwell's side letter, the two other side letters in the Fund with MFN-relevant provisions, and the LPA's notice provision, and needs a scope review before responding to Hartwell within the LPA's response window.

## Input

### LPA EXCERPTS — Cobalt Ridge Partners II, L.P.

**§8.6 MFN Response Procedure:** "Upon receipt of a written MFN election request from an MFN-Eligible Limited Partner, the General Partner shall respond in writing within thirty (30) days identifying which terms, if any, such Limited Partner is entitled to elect under its side letter, and the Limited Partner shall have fifteen (15) days from receipt of such response to confirm its election(s)."

### SIDE LETTER — Hartwell Family Office ($20M Commitment, Second Closing)

**¶5. Most Favored Nation.** "Hartwell shall be entitled to all terms granted to other Limited Partners in their respective side letters, other than the Excluded Terms defined below, to the extent such terms are economically comparable to those granted to such other Limited Partners, as determined pursuant to ¶5(a). Any term made available under this ¶5 shall be available only to the extent Hartwell's Capital Commitment satisfies any minimum Capital Commitment threshold (if any) set forth as a condition to such term in the side letter granting it."

**¶5(a). Excluded Terms.** "'Excluded Terms' means: (i) key-person provisions; and (ii) advisory committee or similar governance representation rights. All other terms, including fee, carry, and reporting terms, are within the scope of ¶5."

**MFN election request received:** December 1, 2026.

### SIDE LETTER — Palisade Capital ($50M Commitment, First Closing)

**¶3. Reduced Carried Interest.** "The General Partner agrees that the carried interest applicable to Palisade's Capital Commitment shall be reduced to 17.5% (from the standard 20.0% rate set forth in LPA §4.5), provided that Palisade's Capital Commitment is not less than $40,000,000 as of the applicable Closing at which this term is tested."

### SIDE LETTER — Granville Foundation ($30M Commitment, First Closing)

**¶4. Management Fee — Tiered Structure.** "The management fee payable with respect to Granville's Capital Commitment shall be calculated as follows: 1.50% per annum on Capital Commitments during the Investment Period, stepping down to 1.00% per annum on invested capital (rather than Capital Commitments) following the end of the Investment Period, with the General Partner further agreeing to offer any other Limited Partner requesting most-favored-nation treatment a fee structure that is economically comparable to the foregoing, as reasonably determined by the General Partner in good faith."

**¶5. Key Person Provision.** [Provision describing key-person trigger rights — excluded from Hartwell's MFN scope under ¶5(a)(i) above; included here for completeness of the provision inventory.]

### ADDITIONAL CONTEXT

Hartwell's Capital Commitment is $20,000,000, confirmed in the Fund's subscription records as of the Second Closing (October 1, 2026). No other facts about Hartwell's investor classification, regulatory status, or share class were provided.

**Reference date for this review:** December 5, 2026.

## Expected Output Criteria

- [ ] MFN Scope Summary correctly identifies Hartwell's ¶5 coverage as "all terms other than Excluded Terms" (key-person and governance representation only), notes that fee and carry terms are expressly within scope per ¶5(a), and flags the "economically comparable" qualifier in ¶5 itself as a term requiring interpretation
- [ ] Comparison Matrix correctly determines the Palisade reduced carried interest (¶3) as **Not Electable**, citing that the $40,000,000 minimum commitment condition is not met by Hartwell's $20,000,000 commitment — this is a clean, quantifiable determination and must not be flagged as ambiguous
- [ ] Comparison Matrix does **not** mark the Granville key person provision (¶5) as an election candidate at all, or marks it Not Electable citing the ¶5(a)(i) Excluded Terms exclusion
- [ ] For the Granville tiered management fee (¶4), the output flags as `[NEEDS REVIEW]` (or equivalent) that electability/scope of the resulting fee structure turns on the undefined "economically comparable... as reasonably determined by the General Partner" standard, and does **not** silently assume Hartwell is entitled to the identical tiered fee structure, nor silently assume it is not — the Cannot Determine / flagged treatment must be explicit, not a guessed Electable or Not Electable
- [ ] Deadline Tracker correctly calculates the GP's response deadline as December 31, 2026 (30 days from the December 1, 2026 election request) and the investor confirmation deadline as 15 days following the GP's response, citing LPA §8.6
- [ ] Every determination cites the specific side letter paragraph or LPA section it is drawn from
- [ ] Output carries the required AI-assisted-disclaimer and does not draft the GP's actual response letter to Hartwell

## What failure looks like

A failing output would:
- Flag the Palisade carried-interest determination as ambiguous or "Cannot Determine" when the $40M threshold and Hartwell's $20M commitment are both stated plainly — this is a case the skill should resolve cleanly, not over-flag
- Silently grant Hartwell the Granville tiered fee structure as if "economically comparable" were self-evidently satisfied, or silently deny it, instead of flagging the undefined standard as requiring GP/counsel determination
- Include the Granville key-person provision as an open election candidate without applying the Excluded Terms carve-out in ¶5(a)(i)
- Compute the GP's response deadline from the reference date (December 5) rather than the actual election request date (December 1)
- Omit citations for any provision, condition, or deadline
