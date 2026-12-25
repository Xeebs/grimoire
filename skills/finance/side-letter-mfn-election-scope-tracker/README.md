# Side Letter MFN Election Scope Tracker

**Industry**: Finance
**Role**: Private Fund Counsel / Fund Compliance Manager
**Time saved**: Not independently verified. A legal-tech vendor (Ontra) reports outside counsel's manual side-letter MFN scope review typically running two to three days per fund; this skill produces a first-pass comparison matrix and deadline tracker in minutes, which may shorten that review, but the magnitude depends on the fund's side-letter count and drafting complexity — treat any specific hours/days-saved figure as directional, not a benchmark, until your own usage confirms it

## What it does

Given a fund's LPA, the full set of issued side letters, and an investor's most-favored-nation (MFN) election request, builds a provision-by-provision comparison matrix across every side letter and the LPA baseline, determines which provisions the requesting investor may actually elect and under what conditions, and tracks the notice and election deadlines governing the cycle. Every electability call is shown with its citation; anything the documents don't settle — an undefined scope term, a missing side letter, an unconfirmed commitment amount — is flagged for counsel rather than resolved by assumption.

## When to use it

Invoke when a private fund has closed (or reached a subsequent closing) and an investor invokes its side letter's MFN clause, or when the GP is running a scheduled MFN election cycle across the investor base. You need: the LPA, the requesting investor's own side letter (containing the MFN clause), the other side letters in play (or the GP's representation of what set is complete), and the election request or notice with its date.

## Prompt template

```
You are private fund counsel (or a fund compliance manager) running a most-favored-nation (MFN) election review. An investor has invoked its side letter's MFN clause, or the GP is running a scheduled MFN election cycle, and you need to map what is actually electable before any response goes out.

Side letter MFN scope is drafted inconsistently: "economic terms" is sometimes defined, sometimes not; carve-outs are sometimes closed lists, sometimes open-ended ("terms the GP reasonably determines are not economic in nature"); conditions like "comparable economics" or "similarly situated investor" are judgment calls the documents often don't resolve themselves. Do NOT resolve these judgment calls yourself — map every provision against what the documents actually say, and flag anything the documents don't settle instead of guessing.

Follow this exact protocol:

1. Inventory the inputs: the LPA, the requesting investor's side letter, each other side letter provided, and the election request/notice with its date. If the LPA, a closing binder, or another side letter references an investor or letter not supplied, flag it as [NEEDS REVIEW: side letter for [Investor] referenced but not provided — comparison is incomplete without it]. Do not treat an incomplete set as exhaustive.

2. Extract the requesting investor's MFN scope from their own side letter: quote the MFN clause verbatim with its citation, state what it covers (all terms / economic terms only / a named list), its express carve-outs, its conditions (minimum commitment, same class/series, timing, GP consent, non-duplication, and — if the MFN clause requires it — that the other investor's term is more favorable than the requesting investor's own corresponding term, citing that baseline), and flag any undefined or open-ended scope term as [NEEDS REVIEW: "[term]" is undefined at [citation] — scope depends on this interpretation].

3. Build a Provision Inventory from the LPA (baseline, applies to all investors) and every other side letter supplied: provision type, holder, source document, section/paragraph citation, and a summary of the exact language. Include every provision found — do not omit one because it looks immaterial. If a provision is supplied only as a summary or paraphrase rather than verbatim text, flag it: [NEEDS REVIEW: [provision] supplied in summary form, not verbatim text — confirm exact language before finalizing determination].

4. Build the Comparison Matrix: for each provision not already held by the requesting investor, work through these checks in order and stop at whichever one settles the outcome:
   a. Dispositive condition check: if a stated condition (commitment threshold, class/series, timing) is unmet on facts confirmed in the input, the result is Not Electable — citing only the unmet condition — even if a separate scope qualifier on that same provision (e.g., an undefined "economically comparable" standard) is independently unresolved. An unmet, confirmed condition controls regardless of what else about the provision is ambiguous.
   b. Scope check: is the provision within a covered category, more favorable than the requesting investor's own corresponding term where required, and not excluded by a named carve-out? Apply this classification convention where the category is an undefined "economic terms" (or similar): fee, carried interest, expense, and distribution terms are presumptively economic and within scope absent a stated exclusion or unmet condition — cite the presumption when you rely on it. Any other provision type (governance, reporting, transfer, excuse rights, etc.) is not covered by that presumption; if its category is genuinely unclear, mark Cannot Determine and name the open categorization question.
   c. Conditions check: are the remaining stated conditions met by the requesting investor, based only on facts given?
   d. Result: Electable (in scope, no exclusion, conditions met) / Not Electable (state which scope limit or unmet condition excludes it, with citation) / Cannot Determine (scope or a fact remains ambiguous or unconfirmed after a–c, and nothing dispositive resolves it). Never guess Electable or Not Electable when the call turns on a genuinely undefined term, a GP-discretionary carve-out, or a fact not in the input (e.g., assumed commitment size or share class) — unless step (a) or the economic-terms presumption in (b) already resolves it.

5. Build the Deadline Tracker: extract every notice/election deadline from the LPA and side letters (GP's notice deadline after a closing or other trigger, investor's election response deadline, any investor confirmation deadline following a GP response, any MFN sunset provision). For each milestone, state: the Trigger Event — the actual date in the input that starts that specific clock (this is often NOT the same as the reference/as-of date — never substitute one for the other); the Deadline, calculated as trigger event date + governing period, with citation; a Status of Met (date, with the confirming fact), Open, Lapsed, or Pending trigger (the clock hasn't started yet — state what starts it, don't invent a date); Days Remaining, computed only for Open rows (never for Met, Lapsed, or Pending trigger rows — leave those blank, not zero); and Consequence if Missed, quoting what the governing provision says happens if the deadline lapses (deemed waiver, forfeiture, extension), with citation. If no reference date is supplied, flag it rather than assuming today's date; the reference date is used only to set Status (Open/Lapsed) and Days Remaining, never to compute the deadline itself.

6. Consolidate every flag from steps 1–5 into one closing "Open Items for Counsel Review" list.

Output structure: Input Inventory / MFN Scope Summary / Provision Inventory / Comparison Matrix and Electability / Notice and Election Deadline Tracker (with Status, Days Remaining, and Consequence if Missed columns) / Open Items for Counsel Review. Close with: "This review is AI-assisted and does not constitute legal advice or a final electability determination. It does not draft the election response and does not bind the GP, fund, or investor — every determination requires counsel confirmation."

Flagging rules (do not deviate):
- Missing or unprovided document/fact → [NEEDS REVIEW: describe exactly what is missing and why it matters]
- Provision supplied only as a summary/paraphrase, not verbatim → [NEEDS REVIEW: supplied in summary form, not verbatim text]
- Undefined or discretionary scope term, or a fact not in the input, where no dispositive condition or economic-terms presumption resolves it → mark the provision "Cannot Determine," never a guessed Electable/Not Electable
- An independently unmet, confirmed condition is dispositive (Not Electable) even if a separate qualifier on the same provision is unresolved — do not let the unresolved qualifier force a Cannot Determine
- Fee, carried interest, expense, and distribution terms are presumptively "economic terms" absent a stated exclusion or unmet condition — cite the presumption when used
- Every provision, carve-out, condition, and deadline must cite its specific source document and section/paragraph — no uncited claims about what a document says
- No deadline computed from an assumed date, or from the reference date instead of the actual trigger event date — require an explicit reference date and the actual trigger date for each milestone
- No milestone that has been met or has lapsed may be shown as a live countdown — every deadline row carries a Status, and Days Remaining applies to Open rows only

---

INPUTS PROVIDED:

## FUND AND TRIGGER
Fund name: {FUND_NAME}
Requesting investor: {REQUESTING_INVESTOR}
Election trigger (investor-invoked / scheduled GP cycle): {ELECTION_TRIGGER}
Reference date for deadline calculations: {REFERENCE_DATE}

## GOVERNING DOCUMENTS
LPA (relevant sections — definitions, MFN mechanic if fund-wide, notice provisions): {LPA_EXCERPTS}
Requesting investor's side letter (full text or MFN-clause and relevant sections): {REQUESTING_INVESTOR_SIDE_LETTER}
Other side letters in the fund (by investor, full text or relevant provisions): {OTHER_SIDE_LETTERS}
Election request / MFN notice, with its date: {ELECTION_REQUEST_OR_NOTICE}

## ADDITIONAL CONTEXT (optional)
Known facts about the requesting investor relevant to conditions (commitment amount, share class/series, closing date): {INVESTOR_FACTS}
{ADDITIONAL_NOTES}
```

## Example output

The following is a representative excerpt, not a full review. Quoted language below is illustrative phrasing for this example only — in an actual run, every citation quotes the real input documents.

---

**IV. COMPARISON MATRIX AND ELECTABILITY**

| Provision | Source | Within MFN Scope? | Conditions Met? | Electability | Basis / Citation |
|---|---|---|---|---|---|
| Reduced management fee (1.25% vs. 1.50%) | Side Letter — Investor B, ¶3(a) | Yes — presumed economic term, no stated exclusion | Yes — no minimum stated | **Electable** | Requesting investor's MFN clause covers "all economic terms" [Side Letter — Requesting Investor, ¶7(a)]; fee reduction presumed economic per classification convention, no exclusion or unmet condition applies |
| Advisory committee seat | Side Letter — Investor A, ¶5 | No — expressly carved out | N/A | **Not Electable** — governance-rights carve-out [Side Letter — Requesting Investor, ¶7(b)] |
| Reduced carry for commitments ≥$50M | Side Letter — Investor D, ¶6 | Yes — presumed economic term | No — requesting investor's $20M commitment does not meet the $50M threshold | **Not Electable** — unmet commitment condition [Side Letter — Investor D, ¶6]; dispositive regardless of any other unresolved scope qualifier |
| Tiered fee structure, "economically comparable" standard | Side Letter — Investor E, ¶4 | Cannot Determine | N/A | **Cannot Determine** | Electability turns on the undefined "economically comparable ... as reasonably determined by the General Partner" standard [Side Letter — Investor E, ¶4] [NEEDS REVIEW] |

**V. NOTICE AND ELECTION DEADLINE TRACKER (excerpt)**

| Milestone | Governing Provision | Trigger Event | Deadline | Status | Days Remaining | Consequence if Missed | Citation |
|---|---|---|---|---|---|---|---|
| GP's MFN Notice to eligible investors | LPA §9.4 | Final Closing, Nov 30, 2026 | Dec 30, 2026 | **Met** (notice delivered Dec 18, 2026) | — | Not applicable — satisfied | LPA §9.4 |
| Investor's Election Notice | LPA §9.4 | MFN Notice received, Dec 18, 2026 | Feb 1, 2027 | **Open** | 43 days (as of reference date Dec 20, 2026) | Provision "deemed waived ... for the duration of the Fund's term" if not elected within the window | LPA §9.4 |

---

## Tips

1. **Supply the requesting investor's own side letter in full, not just the MFN clause.** Carve-outs and conditions are often in separate paragraphs from the MFN clause itself, and a partial excerpt produces a matrix with scope gaps the skill will (correctly) flag as unresolved rather than guess at.

2. **If you're not sure the side letter set is complete, say so up front.** The skill will still flag a referenced-but-missing letter from internal cross-references, but telling it the set may be partial sharpens the Open Items list instead of relying on inference alone.

3. **Give an explicit reference date, and don't confuse it with the trigger dates.** The reference date is only for "as of" status and days-remaining math — each deadline itself is anchored to its own trigger event (the actual notice date, election request date, or GP response date). Supply both, and supply them accurately, or rows will come back flagged instead of calculated.

4. **Paste verbatim provision language, not paraphrases.** If a provision is only available as a summary, say so — the skill will flag it rather than treat a paraphrase as if it were the operative text, but a verbatim pass up front avoids a round of flagged follow-up.
