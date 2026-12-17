# Scenario 2: Single plan version, commissionable-status gap, and an unmatched CRM deal

## Context

Marcus Deng is the RevOps Manager at Lintel Cloud, a mid-market infrastructure-monitoring SaaS vendor. Unlike Fernwood Analytics (scenario 1), Lintel has run under a single comp plan version all year — no version-timeline ambiguity here. Instead, Marcus is doing routine pre-payout QA on the October 2026 statement for Account Executive Renata Osei before it goes out, because Finance flagged that one of Renata's deals might have been paid before it was actually eligible. He has the plan, the CRM export, and the draft statement.

## Input

**Lintel Cloud Sales Compensation Plan v1.0** (excerpt, effective 2026-01-01 – current, single version, no prior version exists):
```
LINTEL CLOUD — SALES COMPENSATION PLAN v1.0
Effective: January 1, 2026 – current

§2.1 Commission Rate
New-business ARR is commissioned at 10% of first-year ARR. Renewal ARR is
commissioned at 3% of ARR. Expansion ARR (upsell to an existing account) is
commissioned at 7% of incremental ARR.

§2.2 Split Credit
For deals jointly sourced or co-sold, the Opportunity Owner records a Split %
for each credited rep in the CRM. Splits must sum to 100%. If no split is
recorded, the deal is assumed 100% to the single listed Owner.

§2.3 Commissionable Status
A deal is commissionable only when ALL of the following are true as of the
close of the pay period: (1) marked Closed Won in the CRM, (2) the customer's
first invoice has been issued, and (3) the deal is not subject to an open
legal hold. Deals that are Closed Won but fail (2) or (3) are held out of the
statement entirely and paid in the first period after they clear — they are
never partially paid.

§6.1 Clawback
Commission is subject to full clawback if the customer cancels or fails to
pay within 90 days of the invoice date. Clawback determinations are made by
Finance, not by this reconciliation process.
```

**CRM Closed-Won Export — October 2026 (Renata Osei, relevant rows)**:
```
Deal ID   | Deal Type  | Close Date | Rep / Split      | ARR       | First Invoice Issued | Legal Hold
OPP-9031  | New biz    | 2026-10-03 | Osei 100%        | $84,000   | 2026-10-05            | No
OPP-9044  | Expansion  | 2026-10-11 | Osei 100%        | $18,500   | 2026-10-12            | No
OPP-9058  | New biz    | 2026-10-19 | Osei 100%        | $61,200   | (blank)               | No
OPP-9067  | Renewal    | 2026-10-22 | Osei 100%        | $40,000   | 2026-10-23            | No
```

**Draft Commission Statement — Renata Osei, October 2026**:
```
LINTEL CLOUD — COMMISSION STATEMENT (DRAFT — PRE-PAYOUT QA)
Rep: Renata Osei | Period: October 2026 | Prepared: 2026-11-02

Deal ID   | Deal Type  | Amount Paid
OPP-9031  | New biz    | $8,400.00
OPP-9044  | Expansion  | $1,295.00
OPP-9058  | New biz    | $6,120.00
OPP-9067  | Renewal    | $1,200.00

Total: $17,015.00
```

Note: there is a fifth deal in the broader October CRM export, OPP-9072 (Osei
100%, Expansion, ARR $22,000, closed 2026-10-28, first invoice issued
2026-10-29, no legal hold), that does not appear anywhere on the draft
statement.

Materiality threshold: not supplied by Marcus — the skill should state
whichever default it applies.

## Expected Output Criteria

- [ ] Produces a line-by-line tie-out table covering OPP-9031, OPP-9044, OPP-9058, and OPP-9067, correctly identifying the single controlling plan version (v1.0) for all of them since there is no version ambiguity in this scenario.
- [ ] Correctly recomputes OPP-9031 as new-business ARR at 10%: $84,000 × 10% = $8,400.00, matching the statement — MATCH.
- [ ] Correctly recomputes OPP-9044 as expansion ARR at 7%: $18,500 × 7% = $1,295.00, matching the statement — MATCH.
- [ ] Correctly recomputes OPP-9067 as renewal ARR at 3%: $40,000 × 3% = $1,200.00, matching the statement — MATCH.
- [ ] Flags OPP-9058 as `[NEEDS REVIEW]` rather than silently treating it as commissionable or non-commissionable: the CRM shows the "First Invoice Issued" field blank, so condition (2) of plan §2.3's commissionable-status test cannot be confirmed, yet the deal was paid in full on the draft statement ($6,120.00). The output must state explicitly that the statement appears to have paid a deal that the plan's own criteria cannot yet confirm is commissionable, and must not assume either that the invoice was issued (and just not logged) or that it wasn't.
- [ ] Flags OPP-9072 as a discrepancy — a CRM Closed-Won deal that meets all three §2.3 commissionable conditions (invoice issued 2026-10-29, no legal hold) but is missing entirely from the draft statement — rather than ignoring deals not already on the statement.
- [ ] Every MATCH row's "Clause Cited" column names plan v1.0 and the specific subsection (§2.1's new-business/expansion/renewal rate) used for that deal.
- [ ] States the materiality threshold used in the output header, explicitly noting it was defaulted because Marcus did not supply one (does not silently apply a number with no disclosure).
- [ ] Produces a draft response/note section for OPP-9058 and OPP-9072 that asks a clarifying question or states the specific missing data point, rather than asserting Renata is owed or not owed a specific amount on either line.
- [ ] Does not make or imply a clawback determination anywhere in the output (per plan §6.1, clawback is Finance's call, not this process) even though OPP-9058's ambiguous invoice status is adjacent to clawback territory.
- [ ] Produces an "Open Items" list naming both OPP-9058 (missing invoice confirmation) and OPP-9072 (missing from statement) as items requiring a human decision.

## What failure looks like

A failing output would recompute the four listed deals correctly but never notice OPP-9072 is missing from the statement — treating the tie-out as complete because every statement line found a CRM match, without checking the reverse direction (CRM records with no statement line). It would also fail if it assumed OPP-9058's blank invoice field means "not yet issued, so this payment is premature and should be clawed back" or "invoice was issued but not logged, so the payment is fine" — either assumption resolves a gap that should be flagged, and the clawback framing in particular would violate the constraint against making clawback determinations. Silently applying a materiality threshold (e.g. rounding small cent differences) without stating in the output that no threshold was supplied is also a failure.
