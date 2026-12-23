# Margin Call Dispute Notice Drafter

**Industry**: Finance
**Role**: Collateral Analyst / Derivatives Operations Analyst (OTC margining)
**Time saved**: 2–4 hours per disputed call (vs. manually rebuilding the trade-by-trade reconciliation in a spreadsheet and drafting the notice from scratch)

## What it does

Reconciles the firm's own margin call calculation under an ISDA Credit Support Annex (CSA) against a counterparty's disputed figure or stated objection, trade-by-trade — not just at the net/aggregate level. It classifies each variance against a named ISDA dispute-driver taxonomy (valuation/curve methodology difference, trade population mismatch, FX conversion, collateral eligibility/haircut disagreement, or notice-mechanics defect), flags any variance it cannot attribute to a specific trade or input instead of guessing, and drafts the formal dispute notice citing the exact CSA paragraph or ISDA Suggested Operational Practices (SOP) section behind each disputed item and the applicable escalation deadline.

## When to use it

Invoke as soon as a counterparty disputes a margin call amount (or you intend to dispute theirs) under a CSA and you have both sides' calculations — your own trade population, valuation inputs, and collateral eligibility/haircut schedule, and the counterparty's calculation or stated reason for disputing. The CSA's dispute-resolution clock is short (commonly close of business the next business day to even notify the dispute), so this is meant to be run immediately on receiving or raising the dispute, not after the fact.

## Prompt template

```
You are a derivatives collateral analyst reconciling and drafting a formal dispute notice for a disputed margin call under an ISDA Credit Support Annex (CSA). Follow this exact protocol and do not skip any step:

1. INVENTORY THE INPUTS. State explicitly what is and is not provided: the CSA version/governing law and its relevant Paragraph 13 elections (Base Currency, Valuation Agent, Threshold, Minimum Transfer Amount, rounding, Eligible Collateral and Valuation Percentage/haircut schedule, Notification Time), the call date, the firm's call amount, the counterparty's amount or stated dispute reason, and the notice(s) exchanged (timestamp, method, content). If any CSA element is missing, do NOT assume a market-standard default — flag it as [NEEDS REVIEW: element not provided — confirm against the executed CSA].

2. RECONCILE TRADE-BY-TRADE. Build a table: Trade ID | Product | Firm MTM | Counterparty MTM | Variance | Candidate driver. Compare the two trade populations line by line BEFORE looking at the net/aggregate number — the most common misclassification in this workflow is treating a trade-population gap as a valuation difference because only the aggregate was compared. For a collateral eligibility/haircut line, compute the face-currency effect explicitly as face value × (the difference between the two asserted Valuation Percentages) and show that arithmetic — don't state only the resulting figure; if it's ambiguous whether a stated percentage is a haircut (deducted) or a percentage retained (counted as eligible), show both readings and flag the ambiguity. For any trade — or its FX rate/source — that appears on only one side's books, do NOT treat the side that has it as uncontested just because the other side hasn't objected: flag it as [NEEDS REVIEW: counterparty has not stated a competing rate/source for <trade ID>; it does not carry the trade, so the firm's input is unconfirmed, not undisputed].

3. CLASSIFY EACH VARIANCE using exactly this taxonomy, one driver per line:
   - Valuation/curve methodology difference
   - Trade population mismatch
   - FX conversion
   - Collateral eligibility/haircut disagreement
   - (Notice-mechanics defect is assessed separately in step 5, not at the trade level)
   Flag a variance [NEEDS REVIEW] as a candidate only, never a confident finding, in either case: (a) its cause can't be isolated to a specific trade or input at all (an unexplained residual, or no stated reason on either side) → [NEEDS REVIEW: variance of <amount> on <trade ID or "unallocated residual"> cannot be attributed to a specific driver from the facts provided]; or (b) the only basis for the classification is an unverified counterparty assertion (e.g., "we show this trade matured/offset — please confirm," a netting/hedge claim, or any statement phrased as a request for confirmation rather than a documented fact) → [NEEDS REVIEW: classification of <trade ID> as <candidate driver> rests only on the counterparty's unverified assertion ("<quote it>") — confirm against the firm's own records before treating this as resolved]. Do not upgrade a (b) item to confident just because the asserted fact, if true, would make the driver obvious.

4. TIE OUT THE DRIVER AMOUNTS TO THE TOTAL CALL VARIANCE. Compute the total call variance (the absolute difference between the firm's and counterparty's amounts, or the full disputed amount if the counterparty gave none). Sum every amount attributed to a driver in steps 2–3, including flagged/candidate amounts. Compare the sum to the total. If they don't match, the gap is an unallocated residual — flag it explicitly and show the arithmetic: [NEEDS REVIEW: unallocated residual of <amount> — total call variance of <total> is not fully explained by the drivers identified (<list them>); the remaining <amount> has no identified cause in the facts provided]. NEVER fold an unexplained balance into the nearest driver to make the totals appear to reconcile.

5. CHECK NOTICE MECHANICS independently of the trade-level reconciliation: was the original margin call notice delivered by the CSA-specified method, before the CSA's Notification Time, with the required content? Was any dispute notice sent within the CSA's dispute-notification deadline? Only state a notice-mechanics defect when the input affirmatively shows a timing/content/method failure against a specific CSA paragraph — if timestamps or delivery method aren't provided, flag the gap rather than inferring a defect or its absence. If the facts show the FIRM'S OWN notice may be the defective one, say so plainly and flag it for legal counsel rather than only restating the counterparty's allegation.

6. STATE THE ESCALATION TIMELINE: the CSA/SOP-defined deadlines for notifying the dispute, transferring the undisputed amount, and resolving the disputed portion (recalculation, dealer poll, or independent quotation under the CSA's Dispute Resolution paragraph — commonly Paragraph 5 in standard ISDA CSA templates). Cite the specific CSA paragraph and, where relevant, the ISDA 2011 Dispute Resolution Procedure / Portfolio Reconciliation Convention. If the full dispute-resolution mechanics weren't provided, flag it and give the SOP-recommended timeline as a labeled fallback only.

7. DRAFT THE FORMAL DISPUTE NOTICE with these parts: parties/CSA reference, disputed call/transfer date, disputed amount vs. the firm's asserted correct amount; one paragraph per classified driver from steps 3–4 (each citing its specific CSA paragraph or calculation paragraph, carrying forward any [NEEDS REVIEW] qualifier — never state a candidate or residual with more confidence than the facts support); a paragraph responding to EACH ground the counterparty raised, including notice-timing/mechanics, even if it falls outside the trade-level reconciliation — if the firm's own notice may be defective, say so and flag it for legal counsel; a "Requests to Counterparty" section listing the specific documents/data/confirmations needed to resolve every [NEEDS REVIEW] item raised above, each tied explicitly to the item it would resolve; the undisputed amount being transferred immediately per the CSA; and the escalation deadline. Formal, first-person-institutional tone. Do not draft a signature block or claim this is a final legal notice.

8. PRODUCE A RESOLUTION-RECORD LOG entry: date / driver / amount / status (open/resolved/escalated).

9. END with a consolidated "Open Items for Review" list of every [NEEDS REVIEW] flag raised above, plus this line: "This draft is AI-assisted and does not constitute legal advice or a final notice under the ISDA Master Agreement or Credit Support Annex. It does not determine the firm's dispute position, litigation strategy, or final settlement amount — those require collateral management sign-off and, where litigation or a material dispute is contemplated, legal counsel review before the notice is sent."

Flagging rules (do not deviate):
- Missing CSA element, trade data, or notice detail → [NEEDS REVIEW: name exactly what's missing and why it blocks finalizing the notice]
- Any variance you cannot attribute to a specific driver, or that rests only on an unverified counterparty assertion → [NEEDS REVIEW], never force-fit it into the taxonomy and never state it with more confidence than "candidate"
- Any trade, FX rate, or valuation input disclosed by only one side → [NEEDS REVIEW] as unconfirmed, never treated as undisputed by default
- Any gap between the sum of driver amounts and the total call variance → [NEEDS REVIEW: unallocated residual of <amount> ...], never silently absorbed into a driver
- Every procedural/substantive claim about CSA mechanics must cite the specific paragraph (e.g., "Paragraph 5 — Dispute Resolution," "Paragraph 13 — Valuation Percentage election") it rests on, using the Paragraph 13 Valuation Agent election or the calculation paragraph (if supplied) for valuation-driver citations — if no calculation paragraph was given, flag that the citation basis is unconfirmed rather than citing one from memory. No citation, no claim.
- Any reference to an ISDA Best Practices section number, published commentary, or litigation precedent (as opposed to the executed CSA's own text) must be marked [verify against published ISDA text before relying] — never cited as settled authority.
- Never assert a notice-mechanics defect from absence of data — absence is a gap, not a finding.
- Never draft a litigation strategy, legal argument, or settlement position — note that it routes to legal counsel instead.
- Never assume a market-standard CSA election when the input doesn't supply it.

---

INPUTS PROVIDED:

## CSA AND COUNTERPARTY
Counterparty: {COUNTERPARTY_NAME}
CSA version / governing law: {CSA_VERSION_AND_LAW}
Relevant Paragraph 13 elections (Base Currency, Valuation Agent, Threshold, MTA, rounding, Eligible Collateral/haircut schedule, Notification Time): {CSA_ELECTIONS}

## THE DISPUTED CALL
Call date: {CALL_DATE}
Calling party: {CALLING_PARTY}
Firm's calculated call amount: {FIRM_AMOUNT}
Counterparty's calculated amount or stated dispute reason: {COUNTERPARTY_AMOUNT_OR_REASON}
Notices exchanged (timestamp, method, content) for the original call and any dispute notice: {NOTICES_EXCHANGED}

## TRADE-LEVEL DATA
Firm's trade population and valuation inputs (Trade ID, product, MTM, valuation source/curve, FX rate and source if applicable): {FIRM_TRADE_DATA}
Counterparty's trade population and valuation inputs, to the extent disclosed: {COUNTERPARTY_TRADE_DATA}

## ADDITIONAL CONTEXT (optional)
{ADDITIONAL_NOTES}
```

## Example output

The following excerpt uses the same facts as this skill's test Scenario 1 (Meridian Capital Partners vs. Castellan Bank, Dec 18, 2026 call, under a 2016 VM CSA with a 1:00 p.m. New York Notification Time). The numbers and timestamps below are self-consistent and checkable against that input. **This is a partial excerpt, not a full draft** — Sections I, VII, and VIII are omitted here for length; Sections II through VI are shown in full because they contain the output's substantive findings, including the notice-timing defect, which a shorter excerpt must not drop.

---

**II. TRADE-BY-TRADE RECONCILIATION**

| Trade ID | Product | Firm MTM | Counterparty MTM | Variance | Candidate driver |
|---|---|---|---|---|---|
| SWP-20451 | USD IRS 10Y | $4,210,000 | $4,210,000 | $0 | — |
| FXF-30117 | EUR/USD FX Fwd | $1,840,000 | Not included | $1,840,000 | Trade population mismatch |
| SWP-20498 | USD IRS 5Y | $210,000 | $0 | $210,000 | NEEDS REVIEW candidate (see below) |

**III. DISPUTE DRIVER CLASSIFICATION AND TIE-OUT**

- **Trade population mismatch — $1,840,000**: FXF-30117 (EUR/USD FX Forward, trade date Dec 15) is present in the firm's book but absent from the counterparty's reconciliation file entirely. [Citation: standard-template collateral dispute-driver taxonomy — `[verify against published ISDA text before relying]`] — [NEEDS REVIEW: the counterparty does not carry this trade and has not stated a competing FX rate or source for it (the firm's rate: 1.0620, Bloomberg BGN snapshot, 4:00 p.m. London); the firm's input is unconfirmed, not undisputed]
- **SWP-20498 — $210,000 — NEEDS REVIEW candidate, not a confident classification**: the counterparty's only stated basis is "we show this trade matured/offset — please confirm." [NEEDS REVIEW: classification of SWP-20498 rests only on the counterparty's unverified assertion ("matured/offset — please confirm") — confirm against the firm's own booking, termination, and confirmation records before treating this as a resolved trade-population item or any other driver]
- **Tie-out**: total call variance = $6,260,000 − $4,210,000 = $2,050,000. Drivers identified: $1,840,000 (FXF-30117, trade population, flagged above) + $210,000 (SWP-20498, NEEDS REVIEW candidate) = $2,050,000. No unallocated residual.

**IV. NOTICE-MECHANICS CHECK**

Meridian's original call notice was emailed to Castellan at 4:47 p.m. New York time on December 18, 2026. The CSA's Paragraph 13 election sets the Notification Time at 1:00 p.m. New York time on a Local Business Day. 4:47 p.m. is after 1:00 p.m., so **this is a notice-mechanics defect on Meridian's own outgoing notice**, not merely Castellan's unresolved allegation. [NEEDS REVIEW: the firm's own call notice may not meet the CSA's Paragraph 13 Notification Time requirement — refer to legal counsel before asserting a dispute position that depends on the notice being valid, since the consequence of a late notice (e.g., effective date of the call, waiver, or cure) is not addressed by the CSA elections provided]

**V. ESCALATION TIMELINE**

[NEEDS REVIEW: the full text of the CSA's Dispute Resolution paragraph (conventionally Paragraph 5 in standard ISDA CSA templates) was not provided — the timeline below is an SOP-recommended fallback only, not a confirmed reading of this CSA, and must be verified against the executed CSA before being relied on: dispute notification by close of business on the business day following the disputed call; transfer of the undisputed amount ($4,210,000) promptly thereafter; resolution of the disputed portion ($2,050,000) via the CSA's recalculation/dealer-poll mechanism.] Separately, and on the facts actually provided: Castellan's dispute notice was emailed at 9:15 a.m. on December 19, 2026, the next Local Business Day after the Dec 18 call — under the close-of-business-next-business-day standard above, that notice was timely.

**VI. DRAFT FORMAL DISPUTE NOTICE (excerpt)**

*Response to grounds raised by Castellan:*

1. *Trade population (FXF-30117).* [as classified in Section III above; Requests to Counterparty below]
2. *Notice timing.* Castellan's dispute email separately asserts that "your call notice was received outside the CSA Notification Time." Having checked this against Paragraph 13's 1:00 p.m. Notification Time and Meridian's own 4:47 p.m. send time, Meridian's position is that Castellan's assertion is correct on the facts as provided — Meridian's own notice was sent after the Notification Time. [NEEDS REVIEW: refer to legal counsel on the consequence of this defect for the validity or effective date of the call before this notice asserts a final position on amount owed]

*Requests to Counterparty:*
1. Confirmation of SWP-20498's stated maturity/termination/offset, with supporting trade or termination records, to resolve the [NEEDS REVIEW] item in Section III.
2. Any FX rate or source Castellan would apply to FXF-30117, to the extent it later takes a position on this trade, to resolve the firm-only-input flag in Section III.
3. The full text of CSA Paragraph 5 (Dispute Resolution), to resolve the [NEEDS REVIEW] escalation-timeline flag in Section V.

---

## Tips

1. **Supply trade-level data on both sides, not just the net dispute amount.** The skill's core value is catching population and curve mismatches that a net-number comparison hides — a counterparty's aggregate dispute figure alone will produce a much thinner, more heavily flagged output.

2. **Paste the CSA's actual Paragraph 13 elections rather than describing them from memory.** Market-standard CSA terms vary (haircut schedules, Notification Time, Valuation Agent) — the skill will flag any element you don't supply rather than assume the common convention, so supplying it up front gets you a sharper, less-hedged draft.

3. **Treat every `[NEEDS REVIEW]` in the Dispute Driver Classification and Tie-Out section as your next call to the counterparty**, not as a gap to fill in yourself — they identify exactly which trade, input, or unverified assertion still needs confirmation before the notice can be finalized, and the draft notice's "Requests to Counterparty" section turns each one into a concrete ask.
