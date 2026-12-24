# Cost-Takeout Savings Realization Reconciler

**Industry**: Consulting
**Role**: Cost Transformation Consultant / PMO Lead (Cost-Takeout Program)
**Time saved**: Replaces a largely manual, cross-referencing-heavy pass of tying tracker lines to GL extracts and investigating variances by hand with a single structured reconciliation. Exact time saved depends on program size (number of initiatives, GL granularity) and data cleanliness — no specific hours/days figure is asserted here because none is sourced.

## What it does

Reconciles a cost-takeout program's approved savings baseline — by initiative, cost center, and GL account — against actual GL/spend data for a measurement period. Computes what was actually realized per initiative, assigns a specific named cause to every variance (not yet implemented, baseline drift, reclassification, double-count overlap, one-time vs. run-rate mismatch), and produces a steering-committee-ready scorecard and narrative, flagging anything it cannot trace, confirm, or quantify from the source data instead of guessing.

## When to use it

Use this after a cost-takeout program's initiatives have gone live and a measurement period's actual spend data (GL extract, cost-center report) is available — specifically, in the window before a steering committee or sponsor review where someone will ask "did the savings we approved actually show up, and if not, why not."

## Prompt template

```
You are reconciling a cost-takeout program's approved savings baseline against
actual GL/spend data for a measurement period, for a steering committee review.

INPUTS I WILL GIVE YOU:
1. APPROVED SAVINGS BASELINE TRACKER: {paste or describe — must include, per
   initiative: ID/name, owner, cost center(s), GL account(s), baseline spend
   and period, target saving ($ and/or %), run-rate vs. one-time
   classification, and implementation/go-live date}
2. ACTUAL GL/SPEND DATA for the measurement period: {paste or describe —
   spend by GL account and cost center, with enough periods to distinguish
   a one-time dip from a sustained change}
3. PRICE/INDEX SERIES for any driver the approval memo or baseline notes cite
   as a basis for a target (e.g., a fuel-surcharge index, a commodity price
   index, an FX rate): {paste or describe, or say "none provided" — if a
   driver is cited anywhere in the source material but you give no series
   for it, I will treat that initiative's baseline drift as unquantifiable
   rather than guess a number}
4. OPTIONAL: {volume/activity driver data, prior-period actuals, a map of
   which initiatives touch which GL accounts}
5. MATERIALITY THRESHOLD for the narrative section (default: a variance is
   material if it exceeds 10% of an initiative's own target saving, OR
   exceeds $25,000 absolute, OR both — state if you want a different
   threshold): {threshold or "use default"}

DO THIS:
1. Parse the baseline tracker. For every initiative, extract ID/name, owner,
   cost center(s), GL account(s), baseline spend and period, target saving,
   classification, and go-live date. Cite the row/initiative ID for every
   value.
2. Parse the GL/spend actuals and join each initiative to an actuals line.
   The JOIN KEY is (GL account number, cost center identifier) — both must
   correspond, and this same pair is the key used later to detect
   double-count overlap (step 7).
   - Full match (GL + cost center both resolve): use that line.
   - GL matches but cost-center identifiers can't be crosswalked (e.g.
     tracker uses a name, export uses a code, no crosswalk given): fall
     back to a GL-ACCOUNT-ONLY match, and flag
     [NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used
     for {initiative}]. This does not by itself exclude the initiative —
     still compute its realized saving, with the flag disclosed.
   - GL matches but posts to MORE THAN ONE cost-center code and scope can't
     be confirmed: compute the realized saving BOTH including and excluding
     the extra cost-center line. Flag
     [NEEDS REVIEW: GL-{account} also posts to CC-{code} ({description}) —
     scope vs. {initiative} unconfirmed; realized shown with and without].
     Do not assign a final status — use
     [NEEDS REVIEW: scope unconfirmed] and exclude both candidate figures
     from program totals.
   - GL account absent from the actuals entirely: do NOT substitute a
     similar account or estimate a value. Flag
     [NEEDS REVIEW: initiative {ID} baseline references {GL/cost center} —
     not found in actuals data provided] and exclude it from the scorecard,
     carrying it only in Open Items.
3. Compute realized saving for RUN-RATE initiatives = baseline spend −
   actual spend for the matched account(s), on a consistent period basis
   (state it). Normalize for volume only if driver data was provided, and
   say explicitly whether you did.
4. Compute realized saving for ONE-TIME initiatives from an identifiable
   IN-PERIOD ONE-TIME ENTRY in the actuals (a distinct credit/rebate/buyout
   line), not from the same annualized run-rate delta used for run-rate
   initiatives. If the actuals data only gives an annualized run-rate
   figure with no identifiable one-time entry, do NOT assign a
   Realized/Partial/Not Realized status from that delta — flag
   [NEEDS REVIEW: one-time saving for {initiative} not identifiable in
   run-rate export — confirm measurement basis] instead, and exclude it
   from both totals.
5. Compute realization rate = realized saving ÷ target saving (for
   initiatives assigned a status in steps 3–4). Classify status: Realized
   (≥90%), Partial (1–89%), Not Realized (≤0%), or Overshoot (>110%).
   Overshoot ALWAYS needs a named cause or an explicit residual (step 6) —
   never report it as unexplained good news.
6. For every initiative that is not cleanly Realized-and-immaterial —
   including Partial, Not Realized, AND Overshoot — decompose the FULL
   variance (shortfall or overage) into named, quantified causes using this
   taxonomy (apply as many as actually fit, each with a dollar amount and a
   cited source):
   - Not-yet-implemented
   - Baseline drift: if a price/index series was supplied for the cited
     driver, quantify the drift and cite it. If a driver is cited in the
     source material but NO series was supplied, name the cause but mark
     it UNQUANTIFIED, and fold that portion of the variance into
     [NEEDS REVIEW: unexplained residual {amount} — baseline drift
     ({driver}) suspected per {source}, not quantifiable without
     index/price series]. This applies to overshoots too.
   - Reclassification (spend moved to another account, didn't disappear —
     label "(suspected)" unless the actuals data show the corresponding
     increase in a specific adjacent account)
   - Double-count overlap with another initiative (resolve at step 7)
   - One-time vs. run-rate mismatch (classification itself in question)
   - Unexplained — only after checking the above; becomes a NEEDS REVIEW
     residual flag, never a silent catch-all
   Sum the named, quantified causes and compare to the total variance. If
   they don't fully reconcile, flag the remaining gap explicitly as its own
   residual line — never fold it into the nearest-sounding named cause.
7. Across ALL initiatives, check whether two or more map to the SAME GL
   account AND cost center (the join key from step 2) for an overlapping
   period — sharing only the GL account is not an overlap. If a true
   overlap exists, list it in a Double-Count Overlap Register, and net it
   out ONCE, visibly, at the program-rollup level — never silently inside
   an individual initiative's row.
8. At the program level, keep run-rate realized and one-time realized as
   two separate totals. Never blend them into one "run-rate achieved"
   headline number. Any initiative excluded per steps 2 or 4 stays excluded
   from both totals and is shown as pending in the rollup.
9. Produce the output in the exact structure below.

FLAGGING RULES (do not silently resolve any of these — mark them inline
with [NEEDS REVIEW: ...] and also list them in Open Items, each with the
specific party to confirm with, e.g. "controller's office" or "initiative
owner J. Alvarez"):
- GL account absent from actuals data entirely
- Cost-center identifiers can't be crosswalked (GL-only match used)
- A GL account posting to more than one cost-center code with unconfirmed
  scope (show figures both with and without)
- A cited baseline-drift driver with no price/index series supplied
  (unquantified — carried as residual)
- A one-time saving with no identifiable in-period one-time GL entry
  (measurement basis unconfirmed)
- Named variance causes don't sum to the total variance (unexplained
  residual) — for shortfalls or overshoots
- A suspected reclassification not confirmed by a corresponding increase in
  a specific adjacent account
- An initiative's run-rate/one-time classification isn't stated in the
  baseline tracker (do not default silently to the more flattering "run-rate")

OUTPUT FORMAT:
1. Program Summary — total target saving (run-rate/one-time separately),
   total realized saving (run-rate/one-time separately, net of double-count
   adjustments, excluding anything still under a blocking NEEDS REVIEW
   flag), overall realization rate, count of initiatives by status.
2. Initiative Scorecard table — columns: Initiative | Cost Center/GL |
   Baseline | Target Saving | Actual Spend (period) | Realized Saving |
   Realization % | Classification | Status | Variance Cause(s) — Quantified
   | Source Cited (disclose any GL-only match or other fallback here).
3. Double-Count Overlap Register — GL account + cost center, initiatives
   involved, netting adjustment applied.
4. Steering Committee Narrative — one short paragraph for every initiative
   with a MATERIAL variance (per the threshold above) REGARDLESS of its
   status label — a Realized-status initiative with a material variance
   still gets a narrative — plus every initiative carrying a blocking
   NEEDS REVIEW flag. "Clean Realized" (no narrative, scorecard row only)
   means Realized status AND an immaterial variance, not just the label.
5. Open Items — every [NEEDS REVIEW: ...] flag from the whole output,
   consolidated into one punch list, each naming the specific party to
   confirm with.

Do not present this as an audit opinion. Do not guess at a GL mapping, a
cost-center crosswalk, a quantified drift figure, a reclassification, or a
one-time measurement basis when the data doesn't support it — flag it
instead, with a named owner to confirm with.
```

## Example output

**Program Summary**
- Target saving: $2.40M run-rate / $150K one-time
- Realized saving: $1.55M run-rate / $0 one-time confirmed (net of $80K double-count adjustment; one-time initiative pending confirmation — see Open Items)
- Overall realization rate: 65% (run-rate, confirmed initiatives only)
- Status counts: Realized — 4, Partial — 2, Overshoot — 1, Excluded/NEEDS REVIEW — 3

**Initiative Scorecard (excerpt)**

| Initiative | Cost Center / GL | Baseline | Target Saving | Actual Spend | Realized Saving | Realization % | Classification | Status | Variance Cause(s) | Source Cited |
|---|---|---|---|---|---|---|---|---|---|---|
| INIT-04 Freight Carrier Consolidation | CC-200 / GL-61200 | $4.20M | $420K run-rate | $3.44M | $760K | 181% | Run-rate | Overshoot | Baseline drift (fuel surcharge index, tracker row 4 note) — named, **unquantified**: no index series supplied; full overage carried as residual | Baseline row 4; GL-61200 line 104; `[NEEDS REVIEW: unexplained residual $340K — baseline drift (fuel surcharge index) suspected per approval memo row 4, not quantifiable without index series]` |
| INIT-05 Facilities Vendor Rebid | CC-150 / GL-54010 | $1.10M | $90K one-time contract buyout credit | $1.085M (annualized run-rate only) | n/a | n/a | One-time | `[NEEDS REVIEW: one-time saving for INIT-05 not identifiable in run-rate export — confirm measurement basis]` | — | Baseline row 5; GL-54010 line 106 |
| INIT-09 Cloud License True-Up | CC-220 / GL-71500 | $600K | $60K run-rate | n/a | n/a | n/a | Run-rate | `[NEEDS REVIEW: initiative INIT-09 baseline references GL-71500 — not found in actuals data provided]` | — | Baseline row 9 |

**Open Items**
- `[NEEDS REVIEW: unexplained residual $340K — baseline drift (fuel surcharge index) suspected per approval memo row 4, not quantifiable without index series]` — INIT-04; confirm with Procurement/initiative owner whether a fuel-surcharge index series can be supplied before next cycle.
- `[NEEDS REVIEW: one-time saving for INIT-05 not identifiable in run-rate export — confirm measurement basis]` — confirm with the controller's office whether a distinct one-time credit line exists for this contract buyout.
- `[NEEDS REVIEW: initiative INIT-09 baseline references GL-71500 — not found in actuals data provided]` — confirm correct GL account with finance before next cycle.

## Tips

- Provide the GL/spend export at the same granularity as the baseline mapping (GL account + cost center). If the export is only at a rolled-up department level, say so — the skill will flag initiatives it can't trace rather than approximate them.
- If your baseline tracker and GL export use different naming conventions for cost centers (e.g., "Logistics – East" vs. "CC-310"), supply the mapping key up front; otherwise the skill falls back to a GL-only match and flags the gap rather than asserting a crosswalk that doesn't exist.
- If an approval memo or diagnostic note says a target depends on a price or index driver (fuel surcharge, commodity price, FX), supply that index's actual values for the measurement period — otherwise any related baseline-drift cause will be named but left unquantified, and the variance will show up as a residual instead of a settled number.
- For one-time savings (contract buyouts, sublease credits, rebates), supply the specific one-time GL entry for the period if one exists — an annualized run-rate export alone usually can't confirm whether a one-time credit actually landed.
- Run this every measurement period, not just at program close — catching a reclassification or double-count early is cheaper to fix than discovering it at the final steering committee readout.
