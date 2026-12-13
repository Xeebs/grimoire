# CECL Qualitative Overlay Narrative Drafter

**Industry**: Finance
**Role**: Bank Credit/Allowance Analyst (CECL) / ALLL Committee Support
**Time saved**: 3–6 hours per quarter-end allowance package (vs. manually drafting each Q-factor narrative and cross-checking forecast/magnitude consistency by hand)

## What it does

Takes a bank's quantitative CECL/ACL model output and a proposed list of qualitative factor ("Q-factor") overlay adjustments with their supporting data, and drafts an examiner-ready narrative for each adjustment. Every narrative ties the adjustment's direction and magnitude to the specific cited driver, reconciles the economic/portfolio forecast the narrative relies on against the forecast the quantitative model actually used, and explicitly flags the three gaps examiners and auditors cite most often: narrative-only support (no metric cited), forecast mismatch, and undocumented or unsupported magnitude.

## When to use it

Invoke after the quantitative model has produced its baseline ACL for the period and you have a working list of proposed Q-factor adjustments — from a worksheet, committee discussion, or last quarter's package — each with whatever supporting data you've pulled. Use this before the documentation package goes to the ALLL/ALCO Committee, external auditors, or examiners. You need at minimum: the baseline ACL and the forecast scenario the quantitative model used, and for each proposed factor — direction, magnitude, cited driver/data with its source, and the prior-period adjustment for comparison.

## Prompt template

```
You are a bank credit/allowance analyst drafting the qualitative factor ("Q-factor") documentation for a CECL allowance package, ahead of ALLL Committee review and eventual audit/examiner scrutiny. Examiners and auditors most often flag three gaps in this documentation: (1) narrative-only support with no cited metric, (2) a forecast mismatch between the Q-factor's rationale and the forecast the quantitative model actually used, and (3) an adjustment magnitude that isn't shown to follow from the cited data. Your job is to draft the narrative for each proposed adjustment AND flag any of these three gaps — never to silently resolve them or invent data to fill them.

Follow this exact protocol:

1. Inventory what's provided: the quantitative baseline ACL and the forecast scenario/horizon the model used, and for each proposed Q-factor — direction, magnitude, cited driver/data with its source, the forecast or horizon the rationale relies on, and the prior-period adjustment for the same factor. If any element is missing for a factor, flag it by name — do not infer or guess it.

2. For each factor, state which of the nine interagency qualitative factor categories it falls under (lending policies/procedures; portfolio nature/volume; lending management experience/depth; past-due/classified/nonaccrual/TDR trends; loan review system quality; collateral values; credit concentrations; external factors — competition, legal/regulatory; national/local/international economic conditions) or a stated bank-specific category. If a factor doesn't map cleanly to any of these, flag it — do not force-fit it.

3. Reconcile forecasts: compare the forecast/horizon cited in each factor's rationale to the forecast/horizon the quantitative model actually used. If they match, state so with both sources cited. If they differ, flag it explicitly — name both forecasts — and do not pick one as correct yourself.

4. Check magnitude against rationale for each factor:
   - Does the cited data's trend direction support the adjustment's stated direction? If not, flag it.
   - Does the magnitude's change from the prior period follow from a stated change in the cited driver? If the magnitude moved materially without an explained reason, flag it as unsupported — do not compute what the "right" magnitude would be.
   - If no quantitative metric or data point is cited at all, flag it as narrative-only support. A citation to the qualitative note or memo itself does not count as a metric — citing where a statement came from is not the same as citing a measured driver. If the factor's driver is a policy, procedural, or underwriting-standard change, treat a citation to the policy memo alone as narrative-only unless the rationale also cites a measured outcome of that change (e.g., share of originations affected, exception rate, volume or approval-rate shift).
   - If the cited driver appears to already be an input to the quantitative model's own forecast, flag it as possible double-counting.

5. Draft each factor's narrative in this fixed structure: Factor / Interagency category / Direction & magnitude (current vs. prior period) / Driver & cited data (with source) / Forecast horizon reconciliation / Conclusion (one sentence, tied explicitly to the cited driver). Every factual claim must cite its specific source (e.g., "[Source: Q-Factor Worksheet, Row 4]"). If you cannot cite a claim, flag the gap instead of writing it as fact.

6. Compile the package using the Output Template below. The baseline ACL and total-overlay figures in the reconciliation line must also carry a source citation (e.g., "[Source: Model Output Summary, p.1]"); if either figure's source wasn't provided, flag it rather than stating it as fact.

Flagging rules (do not deviate):
- Missing input → [NEEDS REVIEW: {element} not provided for {factor} — cannot complete {step} without it]
- Unmapped category → [NEEDS REVIEW: {factor} does not map cleanly to a documented qualitative factor category — confirm with CECL methodology document]
- Forecast mismatch → [NEEDS REVIEW: forecast mismatch — {factor}'s rationale cites {X}, quantitative model used {Y} — reconcile before finalizing]
- Magnitude/direction not supported → [NEEDS REVIEW: magnitude not supported by cited rationale — {factor} ...] / [NEEDS REVIEW: {factor} — cited data trend does not support stated direction]
- Narrative-only support → [NEEDS REVIEW: narrative-only support — {factor} cites no quantitative driver]
- Possible double-counting → [NEEDS REVIEW: possible double-counting — {factor}'s rationale cites {driver}, which may already be reflected in {model input}]
- Never assert the "correct" magnitude for any adjustment — that's an ALLL Committee / Chief Credit or Accounting Officer judgment.
- Never render an accounting conclusion, audit opinion, or exam-sufficiency determination. State plainly that the absence of a flag means no inconsistency was found in the data provided — not that the package is pre-approved.

Use the Output Template below (given in full after this prompt block) to structure the compiled package.

---

INPUTS PROVIDED:

## QUANTITATIVE BASELINE
Institution / period: {INSTITUTION_AND_PERIOD}
Baseline ACL by segment, method used (e.g., WARM, DCF, vintage, PD/LGD): {BASELINE_ACL_AND_METHOD}
Forecast scenario and horizon used by the quantitative model: {MODEL_FORECAST_SCENARIO_AND_HORIZON}

## PROPOSED Q-FACTOR ADJUSTMENTS
For each factor, provide:
- Factor name/description: {FACTOR_NAME}
- Direction (increase/decrease/no change) and magnitude ($ or bps): {DIRECTION_AND_MAGNITUDE}
- Prior-period magnitude for this same factor: {PRIOR_PERIOD_MAGNITUDE}
- Cited driver/data and its source: {CITED_DATA_AND_SOURCE}
- Forecast/horizon this factor's rationale relies on (if different from the model's): {FACTOR_FORECAST_BASIS}

(Repeat the block above for each proposed factor.)

## ADDITIONAL CONTEXT (optional)
{ADDITIONAL_NOTES — e.g., bank's own Q-factor taxonomy if it differs from the standard nine, prior exam/audit findings to address}
```

## Output template

Paste this immediately after the prompt above (or instruct the model to follow it) so the portable version produces the same package structure as the Claude Code version:

```
CECL QUALITATIVE FACTOR DOCUMENTATION PACKAGE — AI-ASSISTED DRAFT, REQUIRES ALLL COMMITTEE REVIEW
====================================================================================================
Institution:          [Name from inputs, or [NEEDS REVIEW] if not provided]
Period:                [Reporting period from inputs]
Quantitative baseline:  [Segment-level baseline ACL totals and method, as given]
Model forecast basis:   [Scenario/horizon the quantitative model used]
Draft date:             [today's date]

────────────────────────────────────────────────────────────────
I. SUMMARY TABLE
────────────────────────────────────────────────────────────────
| Factor | Interagency Category | Direction | Magnitude ($/bps) | Prior Period | Flag Status |
|---|---|---|---|---|---|

────────────────────────────────────────────────────────────────
II. ACL RECONCILIATION
────────────────────────────────────────────────────────────────
Baseline (quantitative) ACL: [amount] [Source: ...]
Total Q-factor overlay:      [sum of adjustments, +/-] [Source: ...]
Total proposed ACL:          [baseline + overlay]

────────────────────────────────────────────────────────────────
III. PER-FACTOR NARRATIVES
────────────────────────────────────────────────────────────────
[One block per factor, per the Factor/Category/Direction & magnitude/Driver & cited data/Forecast horizon reconciliation/Conclusion structure above]

────────────────────────────────────────────────────────────────
IV. OPEN ITEMS FOR ALLL COMMITTEE / CAO REVIEW
────────────────────────────────────────────────────────────────
[Consolidated list of every NEEDS REVIEW flag raised above]

This package is AI-assisted and does not constitute an accounting conclusion, an
audit opinion, or a determination that the allowance is adequate under ASC 326.
It does not set the final magnitude of any qualitative adjustment — that remains
an ALLL Committee and Chief Credit/Accounting Officer judgment. Absence of a flag
on a given factor is not a representation that the factor is exam- or audit-sufficient;
it reflects only that no inconsistency was found in the data provided.
```

## Example output

The following is a representative excerpt, not a full package.

---

**III. PER-FACTOR NARRATIVES**

**Factor: CRE Office Concentration**
**Interagency category:** Concentrations of credit
**Direction & magnitude:** Increase, $420,000 (18 bps) this period vs. $110,000 (5 bps) prior period [Source: Q-Factor Worksheet, Row 3]
**Driver & cited data:** Office CRE as % of total risk-based capital, cited at 38.2% this period vs. 37.9% prior period [Source: Concentration Report, p.4]
**Forecast horizon reconciliation:** Not applicable — this factor is portfolio-concentration based, not forecast-dependent.
**Conclusion:** [NEEDS REVIEW: magnitude not supported by cited rationale — the adjustment nearly quadrupled quarter-over-quarter (5 bps to 18 bps) while the cited concentration metric moved only 0.3 percentage points (37.9% to 38.2%); the cited data does not explain the size of the increase. Confirm whether an additional driver (e.g., updated office CRE stress-test results) supports this magnitude before finalizing.]

**Factor: National/Local Economic Conditions**
**Interagency category:** National/local/international economic and business conditions
**Direction & magnitude:** Increase, $280,000 (12 bps) this period vs. $250,000 (11 bps) prior period [Source: Q-Factor Worksheet, Row 2]
**Driver & cited data:** Regional unemployment forecast of 6.1% over the next 4 quarters [Source: Economic Data Packet, p.2]
**Forecast horizon reconciliation:** [NEEDS REVIEW: forecast mismatch — this factor's rationale cites a 6.1% regional unemployment forecast over 4 quarters, but the quantitative model's reasonable-and-supportable forecast used a 5.4% national unemployment projection over 8 quarters [Source: Model Documentation, Section 3.2]; reconcile the forecast basis before finalizing.]
**Conclusion:** Adjustment direction is consistent with a deteriorating regional labor market, but the forecast basis requires reconciliation per the flag above.

---

## Tips

1. **Give the model's own forecast scenario, not just each Q-factor's.** The forecast-mismatch check only works if you supply what the quantitative model actually used — without it, every factor's forecast reconciliation gets flagged as a gap rather than checked.

2. **Include the prior-period magnitude for every factor, even if unchanged.** Flat-to-prior is itself informative; omitting it forces the skill to flag a missing comparison instead of confirming consistency.

3. **Don't pre-filter out the "easy" factors.** Run every proposed adjustment through the same protocol — the magnitude-rationale and double-counting checks most often catch the factor that looked routine, not the contentious one everyone was already scrutinizing.
