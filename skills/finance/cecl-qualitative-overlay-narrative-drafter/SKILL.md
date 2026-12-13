---
name: cecl-qualitative-overlay-narrative-drafter
description: Given a bank's quantitative CECL/ACL model output and a proposed list of qualitative factor (Q-factor) overlay adjustments with supporting data, drafts an examiner-ready narrative for each adjustment that ties the magnitude to the cited driver, reconciles the forecast horizon used to the one actually used in the quantitative model, and flags narrative-only support, magnitude/rationale mismatches, and possible double-counting — for Bank Credit/Allowance Analysts (CECL) and ALLL/ALCO Committee support staff.
industry: finance
role: Bank Credit/Allowance Analyst (CECL) / ALLL Committee Support
trigger: After the quantitative CECL model produces its baseline Allowance for Credit Losses (ACL) for the period and the analyst has a proposed list of qualitative factor overlay adjustments with supporting economic/portfolio data, before the allowance package is finalized for the ALLL/ALCO Committee, external auditors, or examiners.
---

## Context

Under CECL (ASC 326), the quantitative model produces a baseline lifetime loss estimate, but the interagency policy statement on allowances for credit losses requires management to layer in qualitative and environmental factors the model doesn't fully capture — the nine traditional categories (lending policies/procedures; nature and volume of the portfolio; experience/ability/depth of lending management; volume and severity of past-due, classified, nonaccrual, and TDR loans; quality of the loan review system; collateral values; concentrations of credit; external factors such as competition and legal/regulatory environment; and national/local/international economic and business conditions) plus any bank-specific factors.

2026 practitioner and examiner commentary (CLA, Abrigo, PCBB, and the OCC's 2026 Handbook update on "examiner-ready CECL") consistently flags the same three gaps in Q-factor documentation:
1. **Narrative-only support** — the write-up asserts a direction and size for the adjustment but cites no specific metric or data point, just a qualitative statement.
2. **Forecast mismatch** — the Q-factor's rationale references an economic outlook or horizon that doesn't match the "reasonable and supportable forecast" the quantitative model itself used for the period, so the overlay and the baseline aren't speaking to the same future.
3. **Undocumented magnitude rationale** — the dollar or basis-point size of the adjustment isn't shown to follow from the cited driver, especially when the magnitude changes materially from the prior period without an explanation.

The analyst has already run the quantitative model and has a working list of proposed Q-factor adjustments (from a worksheet, committee discussion, or prior quarter's package) with whatever supporting data was pulled for each. They need the examiner/audit-ready narrative draft — not a recomputation of the model, and not a decision on what the "right" magnitude should be.

---

## Instructions

Follow these steps in sequence for every Q-factor adjustment provided. Do not skip Step 3 (forecast reconciliation) or Step 4 (magnitude check) even when a factor looks routine — these are exactly the steps examiners and auditors probe.

### Step 1 — Inventory the inputs

For the package as a whole, confirm you have: the quantitative baseline ACL by segment/pool, the reasonable-and-supportable forecast scenario and horizon the quantitative model used, and the total proposed Q-factor adjustment target (if given).

For each proposed Q-factor adjustment, confirm you have: factor name/description, direction (increase/decrease/no change), magnitude ($ or bps), the cited driver data or metric, the source document/location for that data, the economic/portfolio forecast or horizon the rationale relies on, and the prior-period adjustment amount for the same factor.

If any of these elements is missing for a given factor, do not infer it or carry forward a plausible-sounding placeholder. Flag it: `[NEEDS REVIEW: {element} not provided for {factor name} — cannot complete {step} without it]`.

### Step 2 — Map each factor to its interagency category

Classify each proposed adjustment against the nine interagency qualitative factor categories (or a stated bank-specific category, if the bank's own methodology defines additional ones). State the mapped category for each factor.

If a factor's description doesn't fit cleanly into any stated category (e.g., it blends two categories, or describes a risk type — such as operational or cyber resilience risk — not represented in the standard nine or the bank's own documented taxonomy), do not force it into the closest-sounding category. Flag: `[NEEDS REVIEW: {factor name} does not map cleanly to a documented qualitative factor category — confirm categorization with the bank's CECL methodology document before finalizing]`.

### Step 3 — Reconcile the forecast horizon

Compare the economic/portfolio forecast scenario and horizon cited in each factor's rationale against the forecast scenario and horizon the quantitative model actually used (from Step 1). This is a line-by-line check, not a holistic impression.

- If they match, state that the forecast is reconciled and cite both sources.
- If they differ — a more/less pessimistic scenario, a different macro series, or a different horizon length — flag: `[NEEDS REVIEW: forecast mismatch — {factor name}'s rationale cites {forecast cited}, but the quantitative model used {forecast used}; reconcile before finalizing or document why a different forecast basis is appropriate for this factor]`. Do not silently adopt one forecast as correct, and do not average or reconcile the two yourself.

### Step 4 — Check magnitude against the cited rationale

For each factor, assess — directionally, not by recomputing a number — whether the cited data plausibly supports both the direction and the approximate scale of the adjustment:

- **Direction check**: does the cited metric's trend point the same way as the adjustment (e.g., rising classified-loan volume supporting an increase)? If the data trend contradicts the stated direction, flag: `[NEEDS REVIEW: {factor name} — cited data trend ({direction/magnitude of the metric}) does not support the stated adjustment direction; reconcile before finalizing]`.
- **Magnitude-change check**: compare the current-period magnitude to the prior-period magnitude for the same factor. If it changed materially without a stated reason tied to a change in the underlying driver, flag: `[NEEDS REVIEW: magnitude not supported by cited rationale — {factor name} adjustment moved from {prior} to {current} but the cited data shows {describe actual change}, which does not explain the size of the change]`.
- **Narrative-only check**: if a factor's rationale cites no quantitative metric or data point, flag: `[NEEDS REVIEW: narrative-only support — {factor name} cites no quantitative driver; identify the specific metric this adjustment should tie to before this narrative is submitted]`. A citation to the qualitative note, memo, or committee discussion itself does not satisfy this check — citing *where* a statement came from is not the same as citing a measured driver. For a factor whose driver is a policy, procedural, or underwriting-standard change, the policy memo alone is narrative-only unless the rationale also cites a measured outcome of that change (e.g., share of originations affected, exception rate, volume or approval-rate shift); if no such outcome metric is cited, flag it as narrative-only support the same as any other factor. Do not invent a metric to fill the gap.
- **Double-counting check**: if the rationale text describes a driver that appears to already be an input to the quantitative model's own forecast (e.g., the same macroeconomic series driving both the model's loss forecast and the Q-factor overlay), flag: `[NEEDS REVIEW: possible double-counting — {factor name}'s rationale cites {driver}, which may already be reflected in the quantitative model's {forecast input}; confirm this is incremental risk, not the same risk counted twice]`.

None of these checks produce a "correct" magnitude. They only state whether the stated magnitude appears proportionate, disproportionate, or insufficiently evidenced by what was provided.

### Step 5 — Draft the narrative for each factor

Using only data provided (never invented), draft each factor's narrative in this fixed structure:
- **Factor** (name as given)
- **Interagency category** (from Step 2, or flagged as unmapped)
- **Direction & magnitude** (current period, with prior-period comparison)
- **Driver & cited data** (the specific metric, with its source — e.g., `[Source: Q-Factor Worksheet, Row 4]`)
- **Forecast horizon reconciliation** (from Step 3)
- **Conclusion** (one sentence stating why the adjustment is being made — tied explicitly to the cited driver, not a restatement of the direction alone)

Every factual claim in the narrative must carry a source citation to the specific worksheet row, memo section, or data packet page it came from. A sentence with no citation and no prior flag is not acceptable output — if you cannot cite it, flag it instead of writing it as fact.

### Step 6 — Compile the documentation package

Produce, in order: a summary table (Factor | Category | Direction | Magnitude | Flag Status), a reconciliation line showing baseline ACL + total Q-factor overlay = total proposed ACL, the per-factor narratives from Step 5, and a consolidated Open Items list collecting every flag raised in Steps 1–5 so none are buried inside individual narratives. The baseline ACL and total-overlay figures in the reconciliation line must carry the same source citation discipline as Step 5 — cite the specific quantitative model output or Q-factor worksheet total each figure is drawn from (e.g., `[Source: Model Output Summary, p.1]`); if either figure's source wasn't provided, flag it rather than stating it as fact.

---

## Output Format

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
[One block per factor, per Step 5 structure]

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

---

## Auditability

- **Input gaps**: marked `[NEEDS REVIEW: {element} not provided for {factor name} — cannot complete {step} without it]`, naming the missing element and which step depends on it.
- **Unmapped or ambiguous categorization**: marked `[NEEDS REVIEW: {factor name} does not map cleanly to a documented qualitative factor category — ...]` rather than force-fit into the nearest interagency category.
- **Forecast mismatches**: marked `[NEEDS REVIEW: forecast mismatch — ...]`, naming both the forecast cited in the factor's rationale and the forecast the quantitative model actually used. Never silently reconciled or averaged.
- **Magnitude/rationale mismatches**: marked `[NEEDS REVIEW: {factor name} — cited data trend ... does not support ...]` or `[NEEDS REVIEW: magnitude not supported by cited rationale — ...]`, stating what the data shows versus what the adjustment implies. The skill never computes or asserts the "correct" magnitude — it only flags inconsistency.
- **Narrative-only support**: marked `[NEEDS REVIEW: narrative-only support — ...]` whenever a factor's rationale cites no quantitative metric or data point — citing the qualitative note or memo itself does not count, and a policy/procedural driver with no cited outcome metric is treated the same way.
- **Possible double-counting**: marked `[NEEDS REVIEW: possible double-counting — ...]`, naming the driver and the quantitative model input it may overlap with.
- **Source citation**: every factual claim in a narrative, and the baseline/overlay figures in the Section II reconciliation line, cite their specific source location (e.g., `[Source: Q-Factor Worksheet, Row 4]`, `[Source: Economic Data Packet, p.2]`, `[Source: Model Output Summary, p.1]`). A claim that cannot be traced to a provided source is not written as fact — it is flagged instead.
- **Consolidated Open Items list**: every flag raised anywhere in the package is also collected in Section IV so nothing is buried inside a single narrative paragraph.

---

## Constraints

- Do not compute, assert, or imply what the "correct" or "appropriate" magnitude for any Q-factor adjustment should be. That is an ALLL Committee and Chief Credit/Accounting Officer judgment; the skill's role is to check consistency between stated rationale and stated magnitude, not to set the number.
- Do not fabricate economic data, portfolio metrics, forecast scenarios, or prior-period figures not present in the input. A gap in supporting data is flagged, never filled with a plausible-sounding placeholder.
- Do not force a Q-factor into one of the nine interagency categories when its description doesn't clearly fit; flag the ambiguity instead.
- Do not treat a forecast mismatch between a Q-factor's rationale and the quantitative model's own forecast as resolved by picking one; flag it for ALLL Committee reconciliation.
- Do not render an accounting conclusion (e.g., "the allowance is adequate under ASC 326") or an audit/exam-sufficiency opinion. State explicitly that absence of a flag means no inconsistency was found in the data provided, not that the package is examiner- or auditor-approved.
- Do not omit the source citation on any factual claim — if a claim can't be traced to a specific input, it must be flagged rather than stated.
- Do not silently drop a Q-factor from the summary table or package because its inputs were incomplete; include it with its flags rather than excluding it.
