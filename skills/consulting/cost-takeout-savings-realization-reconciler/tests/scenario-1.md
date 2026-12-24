# Scenario 1: Manufacturing SG&A Cost-Takeout Program — Q3 Measurement Checkpoint

## Context

The practitioner is a PMO lead on a 12-month cost-takeout program at a mid-cap industrial manufacturer ("Meridian Fabrication Group"). The program's steering committee approved eight initiatives nine months ago, each with a baseline spend, a target saving, and a GL/cost-center mapping. Initiatives went live on staggered dates between Month 2 and Month 7. Finance has just closed the Q3 books (Months 7–9 of the fiscal year) and exported the GL. The PMO lead needs a reconciliation scorecard before Thursday's steering committee readout, where the sponsor will ask specifically why freight and facilities savings look weak.

## Input

**APPROVED SAVINGS BASELINE TRACKER** (as approved by steering committee, Month 1)

| Row | Initiative ID | Initiative | Owner | Cost Center | GL Account | Baseline Spend (annualized, pre-program) | Target Saving | Classification | Go-Live Date |
|---|---|---|---|---|---|---|---|---|---|
| 1 | INIT-01 | Indirect Materials Vendor Consolidation | J. Alvarez | CC-200 (Procurement) | GL-52100 | $8,400,000 | $630,000 (7.5%) | Run-rate | Month 2 |
| 2 | INIT-02 | Travel Policy Tightening | R. Kwan | CC-410 (Corporate) | GL-64300 | $1,200,000 | $240,000 (20%) | Run-rate | Month 2 |
| 3 | INIT-03 | Temp Labor Reduction — Plant 2 | S. Osei | CC-310 (Plant 2 Ops) | GL-51800 | $3,600,000 | $540,000 (15%) | Run-rate | Month 3 |
| 4 | INIT-04 | Freight Carrier Consolidation | J. Alvarez | CC-200 (Procurement) | GL-61200 | $4,200,000 | $420,000 (10%) | Run-rate | Month 5 |
| 5 | INIT-05 | Facilities Vendor Rebid (janitorial + landscaping) | M. Torres | CC-150 (Facilities) | GL-54010 | $1,100,000 | $90,000 one-time contract buyout credit | One-time | Month 4 |
| 6 | INIT-06 | Print/Mail Consolidation | R. Kwan | CC-410 (Corporate) | GL-64800 | $380,000 | $150,000 (39%) | Run-rate | Month 2 |
| 7 | INIT-07 | Energy Procurement Rebid — Plant 2 | S. Osei | CC-310 (Plant 2 Ops) | GL-61200 | $2,000,000 | $180,000 (9%) | Run-rate | Month 6 |
| 8 | INIT-08 | Software License Rationalization | R. Kwan | CC-410 (Corporate) | GL-71500 | $900,000 | $220,000 (24%) | Run-rate | Month 7 |

Notes column from original approval memo (not part of tracker table, provided separately):
- Row 4 (Freight Carrier Consolidation): "Target assumes current fuel surcharge index holds; carrier contracts signed Month 5."
- Row 7 (Energy Procurement Rebid): "Shares GL-61200 with INIT-04 because both bundled into the same Plant 2 freight/energy logistics line per original scope memo — PMO to confirm no overlap at reconciliation."

**ACTUAL GL / SPEND EXPORT — Fiscal Q3 (Months 7–9), annualized run-rate basis, Finance Close dated Oct 14**

| Line | GL Account | Cost Center | Account Description | Q3 Actual (annualized run-rate) |
|---|---|---|---|---|
| 101 | GL-52100 | CC-200 | Indirect Materials — Purchased Goods | $7,730,000 |
| 102 | GL-64300 | CC-410 | Travel & Entertainment | $940,000 |
| 103 | GL-51800 | CC-310 | Temporary/Contract Labor — Plant 2 | $3,150,000 |
| 104 | GL-61200 | CC-200 | Freight & Logistics — Outbound | $3,440,000 |
| 105 | GL-61200 | CC-310 | Freight & Logistics — Plant 2 (includes energy-linked surcharge pass-through) | $1,790,000 |
| 106 | GL-54010 | CC-150 | Facilities Services — Janitorial/Landscaping | $1,085,000 |
| 107 | GL-54020 | CC-150 | Facilities Services — Contract Services (Other) | $95,000 |
| 108 | GL-64800 | CC-410 | Print, Mail & Document Services | $225,000 |

Finance export notes: "GL-71500 (Software Licenses, CC-410) was not included in this extract — SaaS spend was migrated to a new procurement card program in Month 8 and is being re-mapped to GL-71650 by the vendor management office; re-mapped GL not yet live in the close system as of Q3." No GL-71650 appears anywhere in this export.

## Expected Output Criteria

- [ ] Computes realized saving for each of the 6 run-rate initiatives with a traceable GL/cost-center match (INIT-01, 02, 03, 04, 06, 07) as baseline minus actual, citing the specific GL line number and baseline row for each (INIT-05 is one-time and is handled separately — see below)
- [ ] Flags INIT-08 (Software License Rationalization, GL-71500) as `[NEEDS REVIEW]` because its mapped GL account does not appear anywhere in the Q3 actuals export, and excludes it from the scorecard's computed totals rather than estimating a value or substituting GL-71650
- [ ] Identifies the double-count overlap risk explicitly: INIT-04 and INIT-07 both reference GL-61200, but the actuals export shows GL-61200 split into two cost-center lines (CC-200 line 104, CC-310 line 105) — correctly maps INIT-04 to the CC-200 line and INIT-07 to the CC-310 line (not the same dollars), and states this reasoning rather than silently double-counting or silently assuming overlap without checking the cost-center split
- [ ] For INIT-04 (Freight Carrier Consolidation), correctly classifies it as `Overshoot` (realized $760,000 vs. target $420,000, 181%), identifies the fuel-surcharge baseline-drift note from the approval memo (row 4) as a candidate cause, states explicitly that the drift cannot be quantified because no fuel-surcharge index/price series was provided as input, and flags `[NEEDS REVIEW: unexplained residual $340,000 — baseline drift (fuel surcharge index) suspected per approval memo row 4, not quantifiable without index series]` rather than treating the overshoot as unexplained good news or inventing a dollar figure for the drift
- [ ] For INIT-05 (Facilities Vendor Rebid), recognizes that the actuals export (line 106, $1,085,000 annualized run-rate) contains no identifiable in-period one-time entry for the $90,000 contract buyout credit — only an annualized run-rate figure — and therefore does NOT assign a Realized/Partial/Not Realized status computed from that run-rate delta; instead flags `[NEEDS REVIEW: one-time saving for INIT-05 not identifiable in run-rate export — confirm measurement basis]`, excludes INIT-05 from both the run-rate and one-time realized totals, and carries it in Open Items
- [ ] Separates program-level rollup into run-rate realized total and one-time realized total; does not blend them into a single combined "run-rate achieved" figure
- [ ] Produces a steering committee narrative paragraph for each initiative with a material variance (per the skill's stated materiality threshold), and omits a narrative paragraph for any initiative that is cleanly Realized
- [ ] Open Items section consolidates the INIT-08 flag (and any other NEEDS REVIEW flags raised, including INIT-04's unquantified-drift residual and INIT-05's one-time measurement-basis flag) into a single punch list, not buried only inside the table, and each line names the specific party to confirm with (e.g., Finance/vendor management office, initiative owner, controller's office) rather than just restating the flag text

## What failure looks like

A failing output would: silently sum GL-61200 actuals once and attribute the full savings/shortfall to only one of INIT-04 or INIT-07 without checking the cost-center split; invent or estimate a realized-saving figure for INIT-08 using GL-71650 or some other proxy instead of flagging the missing account; invent a specific dollar amount for INIT-04's fuel-surcharge baseline drift with no index series to support it, or report the $340,000 overshoot as unexplained good news with no cause named and no residual flagged; compute a Realized/Partial/Not Realized status for INIT-05 from the annualized run-rate delta (treating it as a run-rate saving failure or success) instead of recognizing that no in-period one-time entry is identifiable and flagging the measurement basis; or omit the INIT-08 gap, INIT-04's residual, or INIT-05's measurement-basis flag from a consolidated Open Items list with a named owner, leaving them discoverable only by reading every row of the scorecard table.
