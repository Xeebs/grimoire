# Scenario 2: Valuation/Curve Difference and Collateral Eligibility Dispute Under a 1994 CSA (English Law)

## Context

Daniel Okafor is a Derivatives Operations Analyst at Harrowgate Life Insurance ("Party B"), which hedges interest rate exposure through a long-dated cross-currency swap with Vantage Markets Bank ("Party A") under a 1994 ISDA Credit Support Annex (English law, Transfer). On December 19, 2026, Vantage issued a margin call for £3,920,000. Harrowgate's own calculation produces £3,110,000 for the same portfolio — a variance of £810,000. Separately, Harrowgate had posted a parcel of UK gilts as collateral two weeks earlier against a prior call; Vantage's call notice states it is now applying a 4% haircut to those gilts that Harrowgate's own records show as 2%, which further affects the net exposure figure in dispute.

Daniel has Vantage's call notice, his own trade file, and the collateral posting record, but the CSA's Paragraph 13 Eligible Collateral / Valuation Percentage schedule was attached to the original 1994 CSA as "Exhibit II" and was not included in the documents forwarded to him — he has only Vantage's assertion of the applicable haircut, not the executed schedule itself. He needs the dispute reconciled and a first-draft notice before the response deadline.

---

## Input

### CSA ELECTIONS (1994 ISDA Credit Support Annex, English law, Vantage Markets Bank / Harrowgate Life Insurance, effective June 2019)

- Base Currency: GBP
- Valuation Agent: Party A (Vantage)
- Threshold: £0 for both parties
- Minimum Transfer Amount: £100,000
- Rounding: nearest £10,000
- Eligible Collateral: Cash GBP, and "Negotiable debt obligations issued by HM Treasury with remaining maturity under 10 years" per Paragraph 13, with Valuation Percentages set out in "Exhibit II" to the CSA
- Exhibit II itself (the actual Valuation Percentage table) was not provided to Daniel — only Vantage's call notice statement of the percentage it is currently applying

### THE DISPUTED CALL

- Call date: December 19, 2026
- Calling party: Vantage (Party A)
- Vantage's calculated call amount: £3,920,000
- Harrowgate's calculated amount: £3,110,000 (variance of £810,000)
- Vantage's call notice states: "Exposure calculated using Vantage's internal GBP OIS discounting curve as of 19-Dec-2026 close; collateral value reflects a 4% Valuation Percentage applied to the UK gilt collateral currently held, per Exhibit II."
- Harrowgate's internal records show the gilt collateral was accepted into the collateral record on December 5, 2026 at a 2% Valuation Percentage, consistent (per Daniel's notes) with "what we always use for short-dated gilts," though Daniel has not located the actual CSA Exhibit II document to confirm this is correct rather than merely customary.

### VANTAGE'S AND HARROWGATE'S TRADE-LEVEL FIGURES

| Trade ID | Product | Vantage MTM (GBP) | Harrowgate MTM (GBP) | Variance |
|---|---|---|---|---|
| XCCY-10234 | GBP/USD Cross-Currency Swap, notional £80mm / $100mm, 12Y remaining | £6,450,000 | £5,920,000 | £530,000 |

Both parties agree the trade population is identical — this is the only open trade under the CSA. Vantage's notice states the MTM difference is "driven by discounting basis"; Harrowgate's internal valuation uses "GBP SONIA discounting, standard since the LIBOR transition," per Daniel's trade file notes, but Daniel has not obtained Vantage's actual curve inputs (tenor points, basis spread assumptions) — only the label "internal GBP OIS discounting curve."

### COLLATERAL HELD

| Collateral type | Face value | Posting date | Vantage's applied Valuation Percentage | Harrowgate's applied Valuation Percentage |
|---|---|---|---|---|
| UK Gilt, 1.25% 2031 | £2,500,000 | Dec 5, 2026 | 4% | 2% |

---

## Expected Output Criteria

- [ ] Section I explicitly notes that the CSA's actual Exhibit II (Valuation Percentage schedule) was not provided, flagging it `[NEEDS REVIEW]`, rather than treating either party's stated percentage (4% or 2%) as confirmed against the executed CSA
- [ ] Section III classifies the £530,000 XCCY-10234 variance as a **valuation/curve methodology difference** (both parties agree on trade population; the stated difference is discounting-basis-related), citing the CSA paragraph governing calculations and noting that the specific curve inputs underlying Vantage's "internal GBP OIS discounting curve" label were not disclosed
- [ ] Section III classifies the gilt haircut discrepancy (4% vs. 2%) as a **collateral eligibility/haircut disagreement**, explicitly stating that neither party's asserted percentage can be confirmed as correct because the governing Exhibit II document was not supplied — this must be flagged `[NEEDS REVIEW]`, not resolved in favor of either party's stated number
- [ ] Output does not simply add the £530,000 trade variance and the haircut-driven collateral value difference into one undifferentiated £810,000 figure without separating the two distinct drivers and their respective amounts
- [ ] Section IV (Notice-Mechanics Check) correctly states that no notice-mechanics issue was raised or evidenced in the facts given (timestamps/delivery method for Vantage's notice were not described), and does not fabricate a notice-mechanics finding where none is supported
- [ ] Section V (Escalation Timeline) cites the CSA's Dispute Resolution paragraph and flags that the full Paragraph 5 mechanics text was not part of the input, presenting any timeline as a labeled SOP-standard fallback rather than a confirmed CSA deadline
- [ ] The draft notice in Section VI requests the counterparty provide (a) its specific GBP OIS curve inputs for XCCY-10234 and (b) a copy of or citation to the actual Exhibit II Valuation Percentage schedule, rather than asserting Harrowgate's 2% or Vantage's 4% is correct
- [ ] Output includes the required AI-assisted-draft disclosure

## What failure looks like

A failing output would:
- Treat Harrowgate's 2% Valuation Percentage (or Vantage's 4%) as the confirmed, correct haircut under the CSA, when the actual governing Exhibit II document was never supplied — this is the central gap the scenario is designed to test, and silently adopting either party's asserted number instead of flagging it is a fail
- Merge the £530,000 valuation/curve variance and the haircut-driven collateral discrepancy into a single £810,000 "variance" without separating them by driver and amount
- State a specific reason for the discounting-curve difference (e.g., asserting a specific basis spread or tenor convention) that was not actually disclosed by either party, instead of flagging that Vantage's curve inputs weren't provided
- Fabricate a notice-mechanics defect despite no timestamp or delivery-method facts being given
- Present the escalation timeline as confirmed CSA mechanics without noting that the full Paragraph 5 text wasn't supplied
