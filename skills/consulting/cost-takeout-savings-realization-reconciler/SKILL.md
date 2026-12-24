---
name: cost-takeout-savings-realization-reconciler
description: Reconciles a cost-takeout program's approved savings baseline, by initiative and cost center, against actual GL/spend data for the measurement period, classifies every variance by a named cause, and produces a steering-committee-ready savings-realization scorecard with narrative. For Cost Transformation Consultants and PMO Leads closing out a measurement period on a cost-reduction program.
industry: consulting
role: Cost Transformation Consultant / PMO Lead (Cost-Takeout Program)
trigger: After a cost-takeout program's savings initiatives have been implemented and a measurement period's GL/spend data is available, before the steering committee reviews realized savings against the approved baseline.
---

## Context

The practitioner is a cost transformation consultant or PMO lead running the post-implementation checkpoint on a cost-takeout program. Initiatives were approved against a baseline (a target dollar or percent saving per initiative, mapped to specific cost centers and GL accounts), implemented over some months, and now a measurement period's actual spend data has landed. The steering committee wants to know: did the savings actually show up in run-rate cost, and if not, why.

Cost-transformation research — including published work from firms such as BCG and Roland Berger — repeatedly flags this reconciliation step as a weak point in cost-takeout programs: approved savings regularly fail to show up in run-rate cost by the time of the measurement checkpoint. This skill does not assert a specific failure-rate figure here, since the number varies by study and no single source is cited; the underlying point holds regardless of the exact rate — finance and procurement teams typically reconcile spend data, validate against baselines, and investigate variances manually, long after the spending decisions that created the gap were made. A saving can look "achieved" on a tracker and still not show up in the ledger because it was never implemented, the baseline itself moved, the spend got reclassified to a different account rather than eliminated, two initiatives are claiming the same dollars, or a one-time saving was booked as if it were run-rate.

This skill performs that reconciliation: it ties each initiative's claimed saving back to the GL, computes what was actually realized, and assigns a specific, cited cause to every variance — rather than letting the PMO accept "on track" status at face value or guess at why a number didn't move.

## Required Inputs

The practitioner must supply:

1. **Approved savings baseline tracker** — per initiative: initiative ID/name, owner, cost center(s) (name or code — either form is fine, see Instruction 2 on joining), mapped GL account(s), baseline (pre-program) spend amount and period, approved target saving ($ and/or %), classification (run-rate vs. one-time), and implementation/go-live date. Must have identifiable row references (row number or initiative ID).
2. **Actual GL/spend data for the measurement period** — spend by GL account and cost center, with enough periods to distinguish a one-time dip from a sustained run-rate change. Must have identifiable line references (GL account number, cost center code, line/row).
3. **Price/index series for any driver the approval memo or baseline notes cites as a basis for a target** (e.g., a fuel-surcharge index, a commodity price index, an FX rate, a headcount or volume index). This is required to *quantify* a baseline-drift cause. If a driver is cited in the source material but no series is supplied for it, treat that initiative's drift as unquantifiable — see Instruction 6.

**Optional but recommended**: volume/activity driver data (if savings should be normalized for volume change, e.g., per-unit procurement savings), prior-period actuals (to detect baseline drift independently of an index series), and a program-level map of which initiatives touch which GL accounts (to anticipate overlap before computing).

If the baseline tracker and GL export use inconsistent cost-center identifiers (e.g., department names vs. numeric codes) and no crosswalk is provided, do not guess the correspondence — the join-key fallback in Instruction 2 governs how far the reconciliation can still proceed, and what must be flagged instead.

## Instructions

1. **Parse the baseline tracker.** For every initiative, extract: ID/name, owner, cost center(s), GL account(s), baseline spend and its period, target saving ($ and %), run-rate/one-time classification, and implementation date. Cite the row/initiative ID for every value you use later.

2. **Parse the GL/spend actuals and join each initiative to an actuals line.** The join key is the pair **(GL account number, cost center identifier)** — an actuals line matches an initiative only when both the GL account and the cost center correspond to that initiative's baseline mapping. This same GL+cost-center pair is the key used later to detect double-count overlap (Instruction 7): two initiatives collide only if they share *both* elements of the pair, not merely the same GL account.
   - **Full match available**: if both the GL account and cost center can be matched directly (same codes, or a provided crosswalk resolves name-to-code), use that line. Cite the GL account number, cost center code, and line/row.
   - **GL matches, cost center cannot be crosswalked**: if the GL account matches exactly but the cost-center identifiers are in incompatible forms (e.g., tracker uses a department name, actuals uses a numeric code) and no crosswalk document was provided, fall back to a **GL-account-only match**: use the actuals line(s) for that GL account regardless of the cost-center label, and flag `[NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used for {initiative}]`. This disclosure flag does not by itself exclude the initiative from computed totals — proceed to compute its realized saving on the GL-only basis, and carry the flag through to Source Cited and Open Items.
   - **GL matches but posts to more than one cost center, and scope can't be confirmed**: if, under a GL-only match, the GL account posts to *more than one* cost-center code in the actuals and nothing in the provided materials confirms which code(s) are in scope for the initiative, do not silently include or exclude the extra line. Compute and present the realized saving **both including and excluding** the additional cost-center line. Flag `[NEEDS REVIEW: GL-{account} also posts to CC-{code} ({description}) — scope vs. {initiative} unconfirmed; realized shown with and without]`. Do not assign a final `Realized` / `Partial` / `Not Realized` / `Overshoot` status in this case — label the status `[NEEDS REVIEW: scope unconfirmed]`, exclude both candidate figures from program totals, and carry the initiative (with both figures) in Open Items instead.
   - **GL account absent from actuals entirely**: do not substitute a proxy or related account and do not estimate a value. Flag `[NEEDS REVIEW: initiative {ID} baseline references {GL account/cost center} — not found in actuals data provided]` and exclude that initiative from the computed scorecard rows, carrying it only in Open Items.

3. **Compute realized saving for run-rate-classified initiatives**: realized saving = baseline spend − actual spend, for the matched GL account(s)/cost center(s) from Instruction 2, using the same comparison period convention (e.g., annualized run-rate vs. annualized run-rate). State the exact formula and period basis used for each initiative. If volume/activity driver data was provided and the baseline was volume-normalized, normalize the actual the same way before subtracting — note explicitly when you do this and when you don't (no driver data provided).

4. **Compute realized saving for one-time-classified initiatives from in-period one-time entries, not from the run-rate delta.** A one-time saving (contract buyout credit, sublease credit, rebate, asset sale) should be measured against an identifiable in-period one-time entry in the actuals data (a distinct credit/rebate/buyout line, or a clearly one-off change isolated to the measurement period) — not against the same annualized run-rate delta used for run-rate initiatives, which may bear no relationship to a one-time credit at all. If the actuals data provided contains only an annualized run-rate figure for that GL/cost-center and no identifiable in-period one-time entry, do **not** compute or assign a `Realized` / `Partial` / `Not Realized` status from the run-rate delta. Instead emit `[NEEDS REVIEW: one-time saving for {initiative} not identifiable in run-rate export — confirm measurement basis]`, exclude the initiative from both the run-rate and one-time realized totals, and carry it in Open Items with the party who should confirm (typically the controller's office or the initiative owner).

5. **Compute realization rate** = realized saving ÷ target saving, per initiative (run-rate and one-time initiatives that were assigned a status per Instructions 3–4), and classify status: `Realized` (≥90% of target), `Partial` (1–89% of target), `Not Realized` (≤0% — spend flat or increased), or `Overshoot` (>110% of target). An `Overshoot` status always requires a named cause or an explicit residual per Instruction 6 — it is never reported as self-evidently good news with no explanation.

6. **For every initiative that is not cleanly `Realized`-and-immaterial — including `Partial`, `Not Realized`, and `Overshoot` — decompose the full variance (shortfall *or* overage) into named, quantified causes.** Do not stop at the first plausible cause. Use this taxonomy, applying as many as actually apply:
   - **Not-yet-implemented** — go-live date is after or near the end of the measurement period; quantify the partial-period effect.
   - **Baseline drift** — the comparison baseline itself moved for reasons unrelated to the initiative (price index change, volume change, M&A/divestiture, new approved baseline) since the baseline was set.
     - If a price/index series was supplied for the cited driver (Required Input 3), quantify the drift's dollar contribution from that series and cite it.
     - If a driver is cited in the source material (e.g., an approval-memo note) but **no series was supplied**, do not estimate a dollar figure for it. State the cause as a named but **unquantified** candidate, and fold the portion of the variance it would explain into an explicit residual: `[NEEDS REVIEW: unexplained residual {amount} — baseline drift ({driver}) suspected per {source citation}, not quantifiable without index/price series]`. This applies to shortfalls and to overshoots alike — an unexplained overage gets the same residual treatment as an unexplained shortfall.
   - **Reclassification** — spend did not shrink, it moved to a different GL account/cost center (check adjacent accounts if the data permits; otherwise flag as suspected and request confirmation).
   - **Double-count overlap** — another initiative also claims savings against the same GL+cost-center pair for an overlapping period (resolved in Instruction 7).
   - **One-time vs. run-rate mismatch** — relevant only if an initiative was assigned a status under Instruction 3 or 4 but its classification itself is in question (see also the classification-not-specified flag in Auditability).
   - **Unexplained** — use only after the above are checked and ruled out or only partially explain the gap; this becomes a `[NEEDS REVIEW: unexplained residual {amount}]` line, never a silent catch-all.
   Quantify each applicable cause's dollar contribution and cite its source. Sum the named, quantified causes and compare to the total variance — if they don't fully reconcile, the remaining gap must be stated as its own `[NEEDS REVIEW: unexplained residual {amount}]` line, never absorbed into the nearest-sounding named cause.

7. **Run a program-level double-count pass.** Across all initiatives, check whether two or more initiatives map to the same GL account **and** cost center (the join key defined in Instruction 2) for an overlapping period — sharing only the GL account, with different cost centers, is not an overlap. If a true overlap exists, flag it explicitly, state which initiatives collide, and do not allow the program-level savings rollup to simply sum each initiative's realized saving without netting the overlap — net it out once at the rollup level and show the netting adjustment as its own line.

8. **Check one-time vs. run-rate consistency** at the program-rollup level too: a program rollup that includes one-time savings as if they contribute to sustained run-rate reduction is a known reason savings "don't stick." Separate the rollup into "Run-rate realized" and "One-time realized" totals; do not blend them into a single run-rate figure. Any initiative excluded per Instructions 2 or 4 (missing GL, unconfirmed scope, unconfirmed one-time basis, unconfirmed classification) is excluded from both totals and shown as pending in the rollup.

9. **Assemble the scorecard and narrative** per the Output Format below, for the steering committee.

## Output Format

**1. Program Summary** (top of output):
- Total approved target saving (run-rate / one-time, separately)
- Total realized saving (run-rate / one-time, separately), net of double-count adjustments, excluding any initiative still carrying a blocking `[NEEDS REVIEW]` flag (missing GL, unconfirmed scope, unconfirmed one-time basis, unconfirmed classification)
- Overall realization rate (%), computed only from the included initiatives
- Count of initiatives by status (Realized / Partial / Not Realized / Overshoot / Excluded−NEEDS REVIEW)

**2. Initiative Scorecard** — one row per initiative:

| Initiative | Cost Center / GL | Baseline | Target Saving | Actual Spend (period) | Realized Saving | Realization % | Classification | Status | Variance Cause(s) — Quantified | Source Cited |
|---|---|---|---|---|---|---|---|---|---|---|

- **Variance Cause(s)** lists every applicable named cause with its dollar amount where quantifiable (e.g., "Not-yet-implemented: -$40K; Baseline drift (unquantified, see residual)"), and any residual per Instruction 6.
- **Status** is one of: `Realized`, `Partial`, `Not Realized`, `Overshoot`, or `[NEEDS REVIEW: ...]` (used for any initiative excluded from totals per Instructions 2 or 4).
- **Source Cited** must disclose a GL-only match or any other fallback used (e.g., "GL-61200 line 104; GL-only match, CC mapping unconfirmed").

**3. Double-Count Overlap Register** — every GL account + cost-center pair claimed by 2+ initiatives, the initiatives involved, and the netting adjustment applied at rollup.

**4. Steering Committee Narrative** — a short narrative paragraph (what was approved, what actually happened, the cited cause(s)/residual, and the decision the steering committee needs to make — approve revised baseline, escalate to initiative owner, close out, etc.) for:
   - every initiative with a material variance, where **materiality** = the variance (realized minus target saving, either direction) exceeds 10% of that initiative's own target saving, OR exceeds $25,000 absolute, OR both — use this default pair unless the practitioner supplies an explicit override threshold (state the threshold used); and
   - every initiative carrying a blocking `[NEEDS REVIEW]` status.
   A narrative is required for a material variance **regardless of the initiative's status label** — a `Realized`-status initiative whose variance still clears the materiality threshold still gets a narrative. **"Clean Realized"** (no narrative required, scorecard row only) means status = `Realized` **and** the variance is within materiality (i.e., not material) — not merely "status says Realized."

**5. Open Items** — a consolidated punch list of every `[NEEDS REVIEW: ...]` flag across the whole output, so nothing is buried inside a table row. Each line must name **the specific party to confirm with** (e.g., "controller's office," "Corporate finance," "initiative owner J. Alvarez") — a flag with no named owner is incomplete.

## Auditability

- Every realized-saving figure must cite the specific GL account number, cost center code, and line/row of the actuals data it was computed from, alongside the baseline tracker row it was compared to. A computed number without both citations is not permitted.
- If a GL account or cost center named in the baseline tracker is absent from the actuals data provided, do not estimate, interpolate, or substitute a "similar" account. Emit `[NEEDS REVIEW: initiative {ID} baseline references {GL account/cost center} — not found in actuals data provided]` and exclude that initiative's row from the scorecard, carrying it only in Open Items.
- If the baseline tracker and GL export identify cost centers inconsistently (e.g., name vs. code) and no mapping key is provided, do not guess the correspondence. Fall back to the GL-only match defined in Instruction 2 and emit `[NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used for {initiative}]`. Never assert that a name-to-code correspondence is confirmed when it was only inferred from a GL-account match.
- If a GL account resolves to more than one cost-center code and scope cannot be confirmed, show the realized-saving figure both with and without the ambiguous line, flag `[NEEDS REVIEW: GL-{account} also posts to CC-{code} ({description}) — scope vs. {initiative} unconfirmed; realized shown with and without]`, and do not assign a final status until scope is confirmed.
- If an initiative's approval notes cite a driver (price index, volume index, etc.) as the basis for its target but no price/index series was supplied as input, do not invent or estimate a drift dollar figure. Name baseline drift as a candidate cause, mark it unquantified, and carry the corresponding portion of the variance as `[NEEDS REVIEW: unexplained residual {amount} — baseline drift ({driver}) suspected per {source}, not quantifiable without index/price series]`.
- If a one-time-classified initiative's realized saving cannot be measured from an identifiable in-period one-time GL entry (only an annualized run-rate figure is available), do not compute a Realized/Partial/Not Realized status from that run-rate delta. Emit `[NEEDS REVIEW: one-time saving for {initiative} not identifiable in run-rate export — confirm measurement basis]` and exclude it from both realized totals.
- When decomposing a variance, if the named, quantified causes do not sum to the total variance, the gap must be surfaced as its own `[NEEDS REVIEW: unexplained residual {amount}]` line — never folded into the nearest plausible named cause and never silently dropped. This applies to overshoots as well as shortfalls.
- A "Reclassification" cause may only be stated as confirmed if the actuals data show a corresponding increase in a specific adjacent account; otherwise label it `Reclassification (suspected)` and flag `[NEEDS REVIEW: confirm whether spend moved to {account} — adjacent-account data not conclusive]`.
- Double-count overlaps must never be netted silently inside an individual initiative's row — they are surfaced in the Double-Count Overlap Register and netted only once, visibly, at the program rollup. An overlap requires a match on both GL account and cost center; a shared GL account alone is not an overlap.
- One-time and run-rate savings must never be combined into a single "run-rate achieved" figure. If an initiative's classification (run-rate vs. one-time) is not stated in the baseline tracker, flag `[NEEDS REVIEW: classification not specified for {initiative} — treating as {assumption}, confirm before reporting]` rather than silently assuming run-rate (the more favorable-looking default).
- A variance that meets the materiality threshold gets a steering-committee narrative regardless of its status label; "clean Realized" (narrative omitted) requires both `Realized` status and an immaterial variance.
- Every `[NEEDS REVIEW: ...]` flag in Open Items must name the specific party to confirm with — a flag with no named owner is incomplete.
- Every citation to the baseline tracker or GL export must reference the specific row, initiative ID, GL account number, or cost center code — never a general "per the tracker."

## Constraints

- Do not estimate or infer a realized-saving figure for an initiative whose GL account cannot be matched at all in the provided data, or whose cost-center scope under a GL-only match is ambiguous and unconfirmed. Flag it and exclude it from the scorecard total instead.
- Do not measure a one-time-classified saving against an annualized run-rate delta when no in-period one-time entry is identifiable — flag it instead of assigning a status.
- Do not net double-counted savings across initiatives silently — always surface the overlap (same GL account *and* cost center) and the netting adjustment separately before it hits the program rollup.
- Do not blend one-time and run-rate savings into a single headline number.
- Do not invent or estimate a dollar amount for baseline drift when no price/index series was supplied for the cited driver — name it as an unquantified candidate cause and carry the variance as a residual instead.
- Do not reclassify a variance as "Reclassification" or any other specific cause without a cited basis in the actuals data; use "(suspected)" and flag for confirmation when the data only partially supports the inference.
- Do not assert that a cost-center name-to-code correspondence is confirmed when it was only inferred from a GL-account match — disclose the GL-only fallback explicitly.
- Do not treat this output as an audit opinion or a substitute for the program's internal controls or external audit — it is a pre-steering-committee reconciliation check.
- Do not omit an initiative from the output because its data was incomplete — include it in Open Items, with a named owner to confirm with, so nothing silently falls out of the steering committee package.
- Do not write a narrative paragraph for every initiative indiscriminately — reserve narrative for material variances and blocking NEEDS REVIEW items only, to keep the steering committee package scannable. But do not skip a narrative for an initiative solely because its status label is Realized — materiality governs, not the label.
