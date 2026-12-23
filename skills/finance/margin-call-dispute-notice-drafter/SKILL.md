---
name: margin-call-dispute-notice-drafter
description: Given a firm's own margin call calculation under an ISDA Credit Support Annex and a counterparty's disputed figure or stated objection, reconciles the two trade-by-trade, classifies the variance against a named ISDA dispute-driver taxonomy (valuation/curve, trade population, FX, collateral eligibility/haircut, notice-mechanics defect), flags any variance that cannot be isolated as [NEEDS REVIEW], and drafts the formal dispute notice citing the specific CSA paragraph and ISDA SOP provision governing each disputed item and the applicable escalation deadline — for Collateral Analysts and Derivatives Operations Analysts in OTC margining.
industry: finance
role: Collateral Analyst / Derivatives Operations Analyst (OTC margining)
trigger: A counterparty has disputed a margin call amount (or the firm intends to dispute a counterparty's call) under an ISDA Credit Support Annex — the analyst has the firm's own calculation (trade population, valuation inputs, FX, collateral eligibility/haircuts) and the counterparty's calculation or stated objection in hand, and needs to isolate the variance driver and produce a formal dispute notice before the CSA/SOP-defined notification deadline expires.
---

## Context

Under an ISDA Credit Support Annex (CSA — 1994 English law, 1995 New York law, or 2016 VM CSA), a margin call dispute is not a free-form negotiation: the CSA's Dispute Resolution paragraph (conventionally Paragraph 5 in standard ISDA CSA templates) and ISDA's Suggested Operational Practices (SOP) set a specific procedure and a tight clock. The 2016 VM CSA, for example, is commonly understood to require a dispute to be notified no later than close of business on the business day following the disputed call or transfer, with the undisputed amount transferred immediately and the disputed portion resolved through the CSA's valuation/recalculation mechanism within an SOP-defined timeline. **Paragraph numbering and deadlines stated anywhere in this skill's output reflect the standard ISDA CSA template convention, not a confirmed reading of any specific executed CSA** — every such reference must carry `[verify against the executed CSA and the current published ISDA SOP text before relying]` unless the input itself supplies and quotes the governing paragraph.

Practitioner and industry-body guidance on the OTC collateral dispute-resolution process points to a narrow, recurring set of dispute drivers. Specific section numbers in ISDA's own published materials, or commentary tying this taxonomy to a named court case, are **not** verified against primary source text by this skill and must never be cited as settled authority — any such reference in output must be marked `[verify against published ISDA text before relying]`. The taxonomy this skill uses:

1. **Valuation/curve methodology difference** — the parties used different market data, curves, or pricing models for the same trade population.
2. **Trade population mismatch** — the parties are margining different sets of trades (a trade booked by one side and not the other, a trade matured/terminated on one side's books but not the other's, a trade economics mismatch).
3. **FX conversion** — a difference in the FX rate, fixing time, or rate source used to convert trade-level exposure into the CSA's Base Currency.
4. **Collateral eligibility/haircut disagreement** — a disagreement over whether posted collateral qualifies as Eligible Collateral, or over the Valuation Percentage (haircut) applied to it, under the CSA's Paragraph 13 elections.
5. **Notice-mechanics defect** — the margin call notice itself did not meet the CSA's formal requirements (timing against the Notification Time, method of delivery, or required content under the CSA's notice provisions and the ISDA Master Agreement's notices section).

The collateral analyst has the firm's own calculation and the counterparty's calculation (or stated objection) for a specific call date and must reconcile trade-by-trade, name the driver, **tie the driver amounts out to the total disputed variance**, and draft the formal notice — a manual, line-item exercise today with no AI tooling addressing it. This skill does not replace the analyst's own sign-off, legal review of the notice, or the firm's formal escalation process — it produces the structured first-draft reconciliation and notice that the analyst would otherwise build by hand in a spreadsheet and word processor.

---

## Instructions

Follow these steps in sequence. Do not skip Step 2 (trade-by-trade reconciliation) even when the aggregate variance looks easily explained — the recurring failure mode in this workflow is misclassifying a trade-population gap as a valuation difference because only the net number was compared.

### Step 1 — Inventory the inputs

List explicitly what was provided and what was not:
- CSA identification: counterparty name, CSA type/version (1994 English law, 1995 NY law, 2016 VM CSA, or other), governing law, and the Paragraph 13 elections relevant to this dispute (Base Currency, Valuation Agent, Threshold, Minimum Transfer Amount, rounding, Eligible Collateral and Valuation Percentage schedule, Notification Time)
- The call in question: call date, calling party, the firm's calculated call amount, the counterparty's calculated amount or stated dispute, and the notice(s) exchanged (timestamp, method, content)
- The firm's trade population and valuation inputs used for this call (trade IDs, product type, MTM, valuation source/curve, FX rate and source if cross-currency)
- The counterparty's trade population and valuation inputs for the same call, to the extent disclosed (a counterparty will often state only its aggregate number and dispute reason, not its full trade-level workings — note this explicitly when it's the case)

If the CSA version, the Valuation Agent election, the Notification Time, or the Eligible Collateral/haircut schedule is not supplied, do not assume a market-standard default. Flag: `[NEEDS REVIEW: {element} not provided — confirm against the executed CSA before finalizing the notice]`.

### Step 2 — Trade-by-trade reconciliation

Build a line-by-line comparison of the firm's trade population against the counterparty's (to the extent disclosed):
- Trades on the firm's book but absent from the counterparty's figure, or vice versa → candidate **trade population mismatch**
- Trades present on both sides with a valuation/MTM difference → candidate **valuation/curve methodology difference** (note the specific curve, pricing source, or model input that differs, if stated)
- Cross-currency trades where the FX rate or rate source differs between the two calculations → candidate **FX conversion** driver
- Collateral positions where eligibility or the applied Valuation Percentage differs → candidate **collateral eligibility/haircut disagreement**. Compute the face-currency effect explicitly as face value × (the difference between the two asserted Valuation Percentages), and show that arithmetic in the output — do not state only the resulting dollar figure. If the input is ambiguous about whether a stated percentage is a haircut (percentage deducted from value) or a percentage retained (percentage of value counted as eligible), show both readings and flag which one the output assumes: `[NEEDS REVIEW: Valuation Percentage convention (haircut vs. percentage-retained) is ambiguous from the input — both readings shown; confirm against the executed CSA]`.

**Trades or inputs disclosed by only one side**: when a trade — or an FX rate/source tied to a trade — appears in the firm's population but the counterparty's disclosed figures omit it entirely (or vice versa), never treat the firm's own FX rate, source, or valuation input for that item as confirmed or uncontested merely because the counterparty hasn't objected to it. Flag it: `[NEEDS REVIEW: counterparty has not stated a competing FX rate/source (or valuation input) for {trade ID}; it does not carry the trade at all as of the call date, so the firm's input is unconfirmed, not undisputed]`. This applies even when the trade is otherwise classified with confidence as a trade population mismatch — the fact that the trade is missing from the counterparty's population does not resolve whether the firm's own pricing of it would hold up if challenged later.

Produce a reconciliation table (Trade ID / Product / Firm MTM / Counterparty MTM / Variance / Candidate driver) covering every trade with a non-zero variance. Do not net variances across trades to a single aggregate figure before classifying — classify at the trade level first, then aggregate by driver.

### Step 3 — Classify each variance against the named taxonomy

For each variance line, assign exactly one of the five drivers (valuation/curve, trade population, FX, collateral eligibility/haircut, notice-mechanics defect — notice-mechanics is assessed separately in Step 5, not at the trade level). Where the input gives enough detail to identify the specific cause (a named curve difference, a specific missing trade ID, a stated FX source mismatch), state it.

Flag a variance `[NEEDS REVIEW]` as a **candidate classification only**, never a confident finding, in either of these cases:

(a) **Unexplained residual** — the cause cannot be isolated to a specific trade or input at all, e.g. an unexplained residual after accounting for every identified driver, or a trade-level difference with no stated reason on either side. State: `[NEEDS REVIEW: variance of {amount} on {trade ID or "unallocated residual"} cannot be attributed to a specific driver from the facts provided — investigate directly with counterparty before including in the dispute notice's stated basis]`.

(b) **Unverified counterparty assertion** — the only basis for the classification is a stated-but-unconfirmed assertion from the counterparty (e.g. "we show this trade matured/offset — please confirm," a netting or hedge claim, or any reason phrased as a request for confirmation rather than a documented fact). State: `[NEEDS REVIEW: classification of {trade ID} as {candidate driver} rests only on the counterparty's unverified assertion ("{quote the assertion}") — confirm against the firm's own booking, termination, or confirmation records before treating this as resolved]`. Do not upgrade this to a confident classification just because the asserted fact, if true, would obviously point to that driver — the driver being obvious-if-true is not the same as the assertion being verified.

Never force an unexplained variance into one of the five categories to make the classification look complete, and never state a (a) or (b) item with more confidence than "candidate" until the firm's own records verify it.

### Step 4 — Tie out driver amounts to the total call variance

Before drafting anything, reconcile the classification itself against the money in dispute:

1. Compute the total call variance = |firm's calculated call amount − counterparty's calculated amount| (if the counterparty gave no amount at all, use the full disputed amount).
2. Sum every dollar/face-currency amount attributed to a driver in Steps 2–3, including any haircut-driven collateral effect computed in Step 2, and including the amounts behind every `[NEEDS REVIEW]` flag raised under Step 3(a) or 3(b) (a candidate amount still counts toward the tie-out — it just carries its flag forward).
3. Compare the sum from (2) to the total variance from (1).
4. If the sum does not equal the total variance, the difference is an **unallocated residual**. Never fold it into the nearest driver as a balancing figure. Flag it explicitly: `[NEEDS REVIEW: unallocated residual of {amount} — total call variance of {total} is not fully explained by the drivers identified ({list driver amounts and brief basis}); the remaining {amount} has no identified cause in the facts provided]`.
5. Show this arithmetic in the output (Section III), not just the final classification table — the reader must be able to verify that every dollar of the disputed amount lands in exactly one of: a named evidenced driver, a Step 3(b) unverified-assertion candidate, or this step's unallocated residual. There is no fourth bucket, and completeness is never implied by omission.

### Step 5 — Notice-mechanics check

Independently of the trade-level reconciliation, check the margin call notice itself against the CSA's formal requirements: was it delivered by the method specified in the CSA's Paragraph 13 notice elections, before the Notification Time, with the content the CSA requires (amount, Valuation Date, calculation basis)? Check the counterparty's dispute notice (if already sent) against the CSA's dispute-notification deadline (e.g., the 2016 VM CSA's close-of-business-next-business-day standard). Flag any defect found as a **notice-mechanics defect**, citing the specific CSA paragraph. If the notice timestamps or delivery method are not provided, flag: `[NEEDS REVIEW: notice delivery timestamp/method not provided — cannot confirm compliance with CSA Notification Time; do not assert a notice-mechanics defect without this]`. Do not infer a defect from silence — absence of evidence is a gap to flag, not a finding.

### Step 6 — Escalation timeline

State the CSA/SOP-defined deadline for (a) notifying the dispute, (b) transferring the undisputed amount, and (c) resolving the disputed portion (e.g., recalculation, dealer poll, or independent quotation under the CSA's Dispute Resolution paragraph), citing the specific CSA paragraph and, where applicable, the ISDA 2011 Dispute Resolution Procedure / Portfolio Reconciliation Convention. If the CSA's specific escalation deadlines were not part of the input (i.e., only the Paragraph 13 elections relevant to valuation were given, not the full Paragraph 5 text), flag: `[NEEDS REVIEW: full CSA Paragraph 5 dispute-resolution mechanics not provided — confirm exact escalation deadlines against the executed CSA before relying on the timeline below]` and state the generic SOP-recommended timeline as a fallback, labeled as such.

### Step 7 — Draft the formal dispute notice

Draft a notice with these sections:
- Parties and CSA reference
- Call/transfer date in dispute
- Disputed amount and the firm's asserted correct amount
- **Basis for the dispute, stated by driver** — one paragraph per driver classified/tied-out in Steps 3–4, each citing the specific CSA paragraph or SOP section it rests on (see the citation rule below), and explicitly carrying forward any `[NEEDS REVIEW]` qualifier from Step 3 or Step 4 — never state a candidate classification or an unallocated residual with more confidence than the reconciliation supports.
- **Response to each ground the counterparty raised** — if the counterparty's own dispute communication stated one or more grounds (monetary variance, notice-timing/mechanics, eligibility, or anything else), address each one by name, even when it falls outside the trade-level reconciliation. Where the facts show the firm's own notice may itself be defective (e.g., sent after the CSA's Notification Time), say so plainly rather than only restating the counterparty's allegation, and route the legal consequence to legal counsel as `[NEEDS REVIEW: firm's own notice may not meet the CSA's formal requirements — refer to legal counsel before asserting a dispute position that depends on the notice being valid]`. Do not drop a ground the counterparty raised merely because it isn't a trade-level variance.
- **Requests to counterparty** — a dedicated section listing the specific documents, data, or confirmations needed to resolve every item flagged `[NEEDS REVIEW]` anywhere in Steps 1–4 (e.g., the counterparty's curve inputs for a named trade, the executed Valuation Percentage schedule/Exhibit, confirmation of a stated trade maturity/termination, the counterparty's FX rate/source for a trade it doesn't carry, the full CSA Paragraph 5 dispute-mechanics text). Tie each request explicitly back to the `[NEEDS REVIEW]` item it would resolve — this section must not be generic.
- Undisputed amount being transferred (if any) per the CSA's immediate-transfer requirement
- The escalation deadline from Step 6

Use formal, first-person-institutional tone. Do not draft signature blocks or language asserting this is a final legal notice.

### Step 8 — Resolution record

Produce a short resolution-record log (date, driver, amount, status: open/resolved/escalated) suitable for the firm's collateral dispute log, consistent with ISDA SOP's recommended dispute-aging tracking.

### Step 9 — Open Items for Review

Consolidate every `[NEEDS REVIEW]` flag raised in Steps 1–7 into one list at the end, so nothing is buried in the body.

---

## Output Format

```
MARGIN CALL DISPUTE NOTICE DRAFT — AI-ASSISTED, REQUIRES COLLATERAL/LEGAL SIGN-OFF
====================================================================================
Counterparty:         [Name from inputs, or [NEEDS REVIEW] if not provided]
CSA reference:         [Version/date/governing law, or [NEEDS REVIEW] if not provided]
Call/transfer date in dispute: [date]
Draft date:            [today's date]

─────────────────────────────────────────────────────────────
I. CSA ELECTIONS AND CALL SUMMARY
─────────────────────────────────────────────────────────────
[Paragraph 13 elections relevant to this dispute; firm's call amount vs. counterparty's amount/stated dispute]

─────────────────────────────────────────────────────────────
II. TRADE-BY-TRADE RECONCILIATION
─────────────────────────────────────────────────────────────
| Trade ID | Product | Firm MTM | Counterparty MTM | Variance | Candidate driver |

─────────────────────────────────────────────────────────────
III. DISPUTE DRIVER CLASSIFICATION AND TIE-OUT
─────────────────────────────────────────────────────────────
[By driver: valuation/curve, trade population, FX, collateral eligibility/haircut (with face value × Valuation Percentage difference arithmetic shown) — amounts, trades, and CSA/SOP citation for each; candidate classifications resting on an unverified counterparty assertion flagged per Step 3(b); driver amounts summed and tied out to the total call variance per Step 4, with any unallocated residual flagged — never absorbed into a driver]

─────────────────────────────────────────────────────────────
IV. NOTICE-MECHANICS CHECK
─────────────────────────────────────────────────────────────
[Findings per Step 5, with CSA paragraph citation; gaps flagged, not inferred]

─────────────────────────────────────────────────────────────
V. ESCALATION TIMELINE
─────────────────────────────────────────────────────────────
[Dispute notification / undisputed-transfer / resolution deadlines, with CSA paragraph and SOP citation]

─────────────────────────────────────────────────────────────
VI. DRAFT FORMAL DISPUTE NOTICE
─────────────────────────────────────────────────────────────
[Full notice text, including a paragraph responding to each ground the counterparty raised — even notice-timing/mechanics grounds — and a "Requests to Counterparty" subsection tying each request to the NEEDS REVIEW item it would resolve]

─────────────────────────────────────────────────────────────
VII. RESOLUTION RECORD (DISPUTE LOG ENTRY)
─────────────────────────────────────────────────────────────
[Date / driver / amount / status]

─────────────────────────────────────────────────────────────
VIII. OPEN ITEMS FOR REVIEW
─────────────────────────────────────────────────────────────
[Consolidated list of every NEEDS REVIEW flag]

This draft is AI-assisted and does not constitute legal advice or a final
notice under the ISDA Master Agreement or Credit Support Annex. It does not
determine the firm's dispute position, litigation strategy, or final
settlement amount — those require collateral management sign-off and, where
litigation or a material dispute is contemplated, legal counsel review
before the notice is sent to the counterparty.
```

---

## Auditability

- **Input gaps**: marked `[NEEDS REVIEW: ...]`, naming exactly what CSA element, trade data, or notice detail is missing and why it matters before the notice can be finalized (e.g., unprovided Valuation Percentage schedule, missing notice timestamp, undisclosed counterparty trade-level workings).
- **Unattributable variances**: any trade-level or residual variance whose cause cannot be isolated to a specific driver is flagged `[NEEDS REVIEW: ...]` in Step 3(a) rather than forced into the nearest-fitting taxonomy category — classification completeness is never achieved by guessing.
- **Unverified counterparty assertions**: a classification resting only on a counterparty statement the firm has not confirmed against its own records (e.g., "matured/offset — please confirm") is flagged `[NEEDS REVIEW: ...]` per Step 3(b) as a candidate only, never asserted with confidence merely because it's the only explanation offered.
- **One-sided trade/FX inputs**: when a trade or its FX rate/source appears on only one side's books, that side's input is flagged `[NEEDS REVIEW: ...]` per Step 2 as unconfirmed rather than treated as undisputed by default.
- **Driver tie-out**: every driver amount, including candidate and flagged amounts, is summed and compared to the total call variance per Step 4. Any gap between that sum and the total is flagged `[NEEDS REVIEW: unallocated residual of {amount} ...]` and is never silently folded into the nearest driver as a plug figure. Haircut-driven collateral effects are shown with the underlying face-value × percentage-difference arithmetic, not just the resulting figure, and an ambiguous Valuation Percentage convention (haircut vs. percentage-retained) is flagged with both readings shown.
- **CSA/SOP citation**: every procedural or substantive claim in the notice (dispute-notification deadline, undisputed-transfer requirement, Eligible Collateral/haircut basis, notice-mechanics requirement) cites the specific CSA paragraph (e.g., "Paragraph 5 — Dispute Resolution," "Paragraph 13 — Valuation Percentage election") it draws from. Valuation-driver citations specifically use the Paragraph 13 Valuation Agent election or the calculation paragraph if the input supplies one; if no calculation paragraph was provided, the output flags `[NEEDS REVIEW: calculation paragraph not provided — citation basis for this valuation driver is unconfirmed]` rather than citing one from memory. Any reference to an ISDA Best Practices section number or litigation commentary — as opposed to a paragraph of the executed CSA itself — carries `[verify against published ISDA text before relying]`. A claim about CSA mechanics with no CSA text provided to support it is flagged, not asserted from general market practice.
- **Notice-mechanics findings are evidence-gated**: Step 5 never concludes a notice-mechanics defect from the absence of timestamp/method data — absence is flagged as a gap, and a defect is only stated when the input affirmatively shows a timing or content failure against the cited CSA provision. Where the firm's own notice may be the defective one, that is stated plainly and routed to legal counsel as `[NEEDS REVIEW: ...]`, not omitted or softened.
- **The notice responds to the counterparty's actual grounds**: Step 7 requires one paragraph per ground the counterparty raised (not just the drivers the firm chose to classify) and a "Requests to Counterparty" section tying each document/data request to the specific `[NEEDS REVIEW]` item it would resolve, so every open gap has a corresponding ask rather than sitting unaddressed in a list.
- **Driver classification is a recommendation, not an adjudicated finding**: the output states "candidate driver" in the reconciliation table and "classified as" in Section III, never "the counterparty is wrong because..." — the firm's dispute position is for the collateral manager and, where applicable, legal counsel to adopt.

---

## Constraints

- Do not fabricate trade IDs, MTM values, FX rates, curve names, CSA paragraph numbers, or notice timestamps not present in the input. Flag the gap instead of inferring a plausible value.
- Do not net variances to an aggregate figure before classifying at the trade level — this is the specific failure mode (misclassifying a population gap as a valuation difference) this skill exists to prevent.
- Do not assert a notice-mechanics defect, or any other driver, without citing the specific CSA paragraph or SOP section it rests on.
- Do not assume a market-standard CSA election (Notification Time, Valuation Agent, Base Currency, haircut schedule) when the input doesn't supply it — flag it as unconfirmed rather than filling in the common convention.
- Do not classify a variance with confidence when the only support for that classification is an unverified counterparty assertion (e.g., a "please confirm" statement) — flag it as a candidate per Step 3(b) until the firm's own records verify it, even if the asserted fact, if true, would make the driver obvious.
- Do not treat a trade, FX rate, or valuation input as undisputed or confirmed merely because it appears on only one side's books and the other side hasn't objected to it — flag it as unconfirmed per Step 2.
- Do not let any driver amount absorb an unexplained balance so that the driver totals appear to sum to the full disputed variance — any gap between the sum of driver amounts and the total call variance is an unallocated residual and must be flagged per Step 4, never silently distributed.
- Do not cite an ISDA Best Practices section number, litigation commentary, or any other secondary-source authority as settled fact — mark it `[verify against published ISDA text before relying]`. Do not cite a specific CSA paragraph's substantive text unless the input supplied it or the citation is explicitly marked as a standard-template convention requiring verification.
- Do not draft or imply a litigation strategy, legal argument, or settlement position. Route any contemplated escalation beyond the operational dispute-resolution procedure to legal counsel.
- Do not produce a final, signature-ready legal notice. Every output carries the AI-assisted draft disclosure and the Open Items list.
- Do not treat a counterparty's stated aggregate dispute reason as equivalent to trade-level data — if only an aggregate figure or a general objection was disclosed, say so explicitly rather than reverse-engineering a trade-level classification from it.
- Do not omit a ground the counterparty raised from the draft notice (Step 7) merely because it isn't a trade-level monetary variance — notice-timing/mechanics grounds and any other stated objection get their own response paragraph.
