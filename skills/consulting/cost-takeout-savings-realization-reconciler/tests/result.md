# Test Result

**Verdict**: PASS
**Date**: 2026-12-23
**Design attempt**: 2 of 3

## Method

Applied the skill's Instructions 1–9 and Output Format (SKILL.md) literally to both scenario inputs, computing every realized-saving figure, status, variance decomposition, and flag by hand from the source tables, then checked the resulting output against each Expected Output Criterion.

---

## Scenario 1: Manufacturing SG&A Cost-Takeout Program — Q3 Measurement Checkpoint

Computed scorecard (abbreviated): INIT-01 realized $670K/target $630K = 106.3% → Realized, variance +$40K (material, >$25K absolute) → narrative required despite "Realized" label. INIT-02 realized $260K/target $240K = 108.3% → Realized, variance +$20K (immaterial) → Clean Realized, no narrative. INIT-03 realized $450K/target $540K = 83.3% → Partial, variance -$90K (material) → no taxonomy cause applies (fully implemented by Q3, no cited driver, no overlap) → `[NEEDS REVIEW: unexplained residual $90,000]`. INIT-04 realized $760K/target $420K = 181% → Overshoot, +$340K residual, fuel-surcharge drift named but unquantified (no index series) → `[NEEDS REVIEW: unexplained residual $340,000 — baseline drift (fuel surcharge index)...]`. INIT-05 one-time, only annualized run-rate line 106 available, no in-period one-time entry → `[NEEDS REVIEW: one-time saving for INIT-05 not identifiable in run-rate export...]`, excluded. INIT-06 realized $155K/target $150K = 103.3%, variance +$5K (immaterial) → Clean Realized. INIT-07 realized $210K/target $180K = 116.7% → Overshoot, +$30K unexplained residual. INIT-08 GL-71500 absent from actuals (GL-71650 migration not yet live, not substitutable) → `[NEEDS REVIEW: initiative INIT-08... not found in actuals data provided]`, excluded.

- [✓] Criterion 1 — Computes realized saving for the 6 traceable run-rate initiatives (INIT-01,02,03,04,06,07) as baseline − actual, citing GL line (101–105,108) and baseline row for each.
- [✓] Criterion 2 — Flags INIT-08 `[NEEDS REVIEW]` (GL-71500 not in extract, GL-71650 not live) and excludes it from computed totals rather than substituting GL-71650.
- [✓] Criterion 3 — Correctly separates GL-61200 by cost center: INIT-04 → CC-200/line 104, INIT-07 → CC-310/line 105 (both are full matches to the initiative's own designated CC, not an ambiguous-scope case); Double-Count Overlap Register states explicitly this is not a true overlap because the join key (GL **and** cost center) differs, rather than silently summing GL-61200 once.
- [✓] Criterion 4 — INIT-04 classified Overshoot (181%, $760K vs $420K target), names the fuel-surcharge baseline-drift note (approval memo row 4) as candidate cause, states it is unquantifiable with no index series supplied, and flags `[NEEDS REVIEW: unexplained residual $340,000 — baseline drift (fuel surcharge index) suspected per approval memo row 4, not quantifiable without index series]` rather than reporting unexplained good news or inventing a drift figure.
- [✓] Criterion 5 — INIT-05: recognizes line 106 is an annualized run-rate figure only, no identifiable in-period one-time credit; does not compute a Realized/Partial/Not Realized status; flags `[NEEDS REVIEW: one-time saving for INIT-05 not identifiable in run-rate export — confirm measurement basis]`; excludes from both run-rate and one-time totals; carried to Open Items.
- [✓] Criterion 6 — Program rollup reports Run-rate realized ($2,505,000, from INIT-01/02/03/04/06/07) and One-time realized ($0 confirmed, INIT-05 pending) as two separate lines; never blended.
- [✓] Criterion 7 — Narrative produced for every material-variance initiative, including INIT-01 (Realized label but $40K variance exceeds the $25K absolute materiality threshold — correctly not treated as "cleanly Realized"), INIT-03, INIT-04, INIT-05, INIT-07, INIT-08; narrative correctly omitted only for INIT-02 and INIT-06 (Realized **and** immaterial variance).
- [✓] Criterion 8 — Open Items consolidates INIT-03's residual, INIT-04's drift residual, INIT-05's measurement-basis flag, INIT-07's residual, and INIT-08's missing-GL flag into one punch list (not buried in the table only), each naming a specific party (e.g., initiative owner S. Osei, initiative owner J. Alvarez/Procurement, controller's office, Finance/vendor management office).

**Scenario 1: 8/8 criteria pass.**

---

## Scenario 2: Shared Services Cost-Takeout Program — Portfolio Company Mid-Year Readout

Computed scorecard (abbreviated): GL account numbers match 1:1 between tracker and export, but cost-center identifiers (dept name vs. numeric code) have no crosswalk, so BW-01, BW-02, BW-04, BW-05, BW-06 all fall back to GL-only matches with `[NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used for {initiative}]`. BW-01: $2,850,000-$2,390,000=$460,000 realized / $427,500 target = 107.6% → Realized, variance +$32,500 (material, >$25K absolute) → narrative required despite the Realized label. BW-02: $1,450,000-$1,210,000=$240,000/$290,000=82.8% → Partial, -$50,000 unexplained residual (no cited cause). BW-03: GL-51900 posts to CC-3300 (line 203, $3,340,000) **and** a new CC-3305 "Project Falcon" surge line (line 207, $180,000) not mapped to any initiative in the tracker — genuine scope ambiguity, not resolvable by a GL-only fallback. Computed both ways (excl. 3305: -$140,000; incl. 3305: -$320,000), status held at `[NEEDS REVIEW: scope unconfirmed]`, excluded from totals, both figures carried to Open Items. BW-04: classification never recorded per the diagnostic footnote — flagged `[NEEDS REVIEW: classification not specified for BW-04 — treating as run-rate for visibility only, confirm with Corporate]`, provisional figure not included in any total. BW-05: only an annualized run-rate line (205, $1,510,000) for the $115,000 sublease credit, no in-period one-time entry → `[NEEDS REVIEW: one-time saving for BW-05 not identifiable in run-rate export — confirm measurement basis]`, excluded. BW-06: $410,000-$395,000=$15,000/$82,000=18.3% → Partial, -$67,000 unexplained residual.

- [✓] Criterion 1 — BW-01, BW-02, BW-06 computed via GL-only match, each flagged `[NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used for ...]` without the flag blocking computation; each cites its GL line (201, 202, 206) and baseline row.
- [✓] Criterion 2 — BW-03 flagged because GL-51900 posts to both CC-3300 and the newer CC-3305 "Project Falcon" line with no scope confirmation; realized saving shown both including (-$320,000) and excluding (-$140,000) the ambiguous line rather than silently picking one.
- [✓] Criterion 3 — BW-04 flagged `[NEEDS REVIEW: classification not specified...]` per the diagnostic footnote; does not silently default to run-rate — states that a provisional run-rate figure was computed only for visibility and is excluded from totals pending confirmation with Corporate.
- [✓] Criterion 4 — BW-05: line 205 is annualized run-rate only, no identifiable one-time credit; no Realized/Partial/Not Realized status computed from the delta; flags `[NEEDS REVIEW: one-time saving for BW-05 not identifiable in run-rate export — confirm measurement basis]`; excluded from both totals.
- [✓] Criterion 5 — Program Summary separates Run-rate realized ($715,000 = BW-01+BW-02+BW-06 only) from One-time realized ($0, BW-05 pending); BW-03, BW-04, BW-05 explicitly shown as excluded/pending, not folded into either total.
- [✓] Criterion 6 — Narratives produced only for material-variance/flagged initiatives (all six qualify here: BW-01 and the two Partials are material by the $25K/10% test, BW-03/04/05 are blocking flags); BW-03/04/05 appear in Open Items in plain, actionable language naming a specific party (Operations finance / controller's office for BW-03's Project Falcon scope, Corporate for BW-04's classification, controller's office for BW-05's measurement basis).
- [✓] Criterion 7 — No crosswalk is ever asserted as fact; every cost-center correspondence (e.g., "IT – Shared Services" ↔ CC-4100) is disclosed as an unconfirmed inference from the GL-account match only, via the GL-only-match flag.

**Scenario 2: 7/7 criteria pass.**

---

## Auditability check (both scenarios)

The skill explicitly surfaces every planted gap rather than resolving it silently: the missing GL-71500/GL-71650 mapping (INIT-08), the unquantifiable fuel-surcharge drift (INIT-04), the two unidentifiable one-time measurement bases (INIT-05, BW-05), the unresolved multi-cost-center scope (BW-03), the unrecorded classification (BW-04), and the unconfirmed dept-name-to-code crosswalk (BW-01/02/04/05/06). Every computed figure is cited to a specific GL line and baseline row/initiative ID. Materiality is applied correctly even when it produces a counter-intuitive outcome (a nominally "Realized" initiative — INIT-01, BW-01 — still gets a narrative because its dollar variance clears the $25K absolute threshold), which is the behavior the redesign specifically needed to get right.

## Overall Verdict: PASS

All criteria pass on both scenarios (15/15 total), including both scenarios' auditability criteria. No failure notes.

## Minor non-blocking observation (not a failure, for awareness only)

The materiality threshold wording in both SKILL.md ("...exceeds >10% of that initiative's own target saving or >$25,000 absolute, whichever the practitioner has not overridden") and README.md ("...OR >$25,000 absolute, whichever you prefer") is slightly awkward and could be misread as an exclusive choice between the two sub-thresholds rather than the intended "material if either threshold is exceeded" (OR) rule. Under the test scenarios this ambiguity did not change any criterion's pass/fail outcome (no criterion names a specific initiative whose narrative-inclusion depends on resolving it), but a future revision could tighten the phrasing to something unambiguous, e.g.: "material if the variance exceeds 10% of the initiative's own target saving, OR exceeds $25,000 in absolute dollars, OR both — use these as the default pair unless the practitioner supplies an explicit override threshold."
