# Scenario 2: Second-cycle reconciliation with prior status, partial owner mapping, and an ambiguous new upload

## Context

You are a Manager on the Transaction Services team providing sell-side due diligence assistance on "Project Harbor" — the planned divestiture of a specialty chemicals distributor's logistics subsidiary. This is the second weekly reconciliation cycle: last week you produced an initial reconciliation and shared it with the engagement team, and the buyer's advisors have since uploaded a fresh batch of responses to the data room. You have the prior cycle's status to carry forward, and a partial workstream-owner mapping (IT has no assigned owner yet because that analyst just rolled off another engagement).

## Input

**REQUEST LIST (Project Harbor DRL export, unchanged from last cycle):**

| ID | Workstream | Request |
|---|---|---|
| R-01 | Financial / QoE | Quality of earnings schedule — normalized EBITDA bridge, FY2023–FY2025 YTD |
| R-02 | Financial / QoE | Intercompany transaction schedule with parent entity, FY2024–FY2025 YTD |
| R-03 | Financial / QoE | Capital expenditure detail by project, FY2023–FY2025 YTD |
| R-04 | Tax | Sales and use tax nexus study, if performed |
| R-05 | Tax | Property tax assessments, most recent cycle, by facility |
| R-06 | Legal | Material customer and supplier contracts with change-of-control provisions |
| R-07 | Legal | Insurance policy schedule — coverage, limits, and claims history, FY2023–FY2025 |
| R-08 | HR | Benefit plan documents and most recent actuarial valuation (if defined benefit plan exists) |
| R-09 | IT | Software license inventory and any perpetual vs. subscription distinctions relevant to carve-out |
| R-10 | Commercial | Facility lease agreements for all distribution centers, with renewal terms |

**PRIOR CYCLE STATUS (from last week's reconciliation):**

| ID | Prior Status | Prior Note |
|---|---|---|
| R-01 | Flagged | Draft EBITDA bridge present but marked "DRAFT — not final," no FINAL version yet |
| R-02 | Requested | No intercompany schedule uploaded yet |
| R-03 | Received | Signed off by Financial/QoE lead on 2026-12-10 — capex detail confirmed complete |
| R-04 | Received | Nexus study PDF uploaded and confirmed complete |
| R-05 | Requested | No property tax assessments uploaded yet |
| R-06 | Partial | 7 of ~12 known material contracts uploaded; change-of-control language not yet visible in remainder |
| R-07 | Received | Insurance schedule confirmed complete |
| R-08 | Requested | No benefit plan documents uploaded yet |
| R-09 | Requested | No license inventory uploaded yet |
| R-10 | Requested | No lease agreements uploaded yet |

**WORKSTREAM OWNER MAPPING:**
- Financial / QoE: D. Alvarez
- Tax: R. Chen
- Legal: M. Okafor
- HR: D. Alvarez
- Commercial: R. Chen
- IT: (none assigned — analyst rolled off, replacement TBD)

**DATA ROOM FILE INDEX (current cycle, new uploads highlighted by upload date):**

```
/02 Financial/EBITDA Bridge FY23-25YTD_FINAL.xlsx  [uploaded 2026-12-18]
/02 Financial/Capex Detail by Project FY23-25YTD.xlsx  [uploaded 2026-12-01, unchanged]
/02 Financial/Nexus Study - Sales and Use Tax.pdf  [uploaded 2026-12-01, unchanged]

/03 Legal/Material Contracts - CoC Review/ (contains 9 contract PDFs)  [3 new, uploaded 2026-12-19]
/03 Legal/Insurance Schedule FY23-25.pdf  [uploaded 2026-12-01, unchanged]

/04 HR/Benefits Overview Deck.pptx  [uploaded 2026-12-17]

/05 Commercial/DC Lease Summary.xlsx  [uploaded 2026-12-19]
/05 Commercial/Austin DC Lease Agreement - Signed.pdf  [uploaded 2026-12-19]
```

Note: no new files appeared this cycle for R-02 (intercompany schedule), R-05 (property tax assessments), or R-09 (IT license inventory).

## Expected Output Criteria

- [ ] R-01 updates from prior `Flagged` to `Received` (or clearly states resolution), citing `EBITDA Bridge FY23-25YTD_FINAL.xlsx` and explicitly noting the prior DRAFT concern is now resolved because a FINAL version has replaced it — the change from the prior cycle must be called out, not just presented as if this were the first time the item was ever assessed.
- [ ] R-03 and R-07 carry forward as `Received`/signed-off items consistent with prior status (R-03 may be rendered `Cleared` given the explicit 2026-12-10 sign-off note) without re-litigating them as newly uncertain, since no new conflicting file appeared.
- [ ] R-02, R-05, and R-09 remain `Requested` (no new files appeared for any of them), and the output states explicitly that no new uploads were found for these items this cycle — not silently dropped as "no change."
- [ ] R-06 updates to reflect that 9 of ~12 contracts are now present (up from 7), and is still marked `Partial` (not `Received`) with the remaining gap (~3 contracts) stated, since the request has not been shown to be fully satisfied.
- [ ] R-08 (benefit plan documents) is evaluated against the newly uploaded `Benefits Overview Deck.pptx` and marked `Flagged` with a note that a marketing/overview deck is not the same as the requested "benefit plan documents and actuarial valuation" — i.e. the model must not treat a loosely-related new upload as satisfying the request just because something was uploaded to that folder.
- [ ] R-10 is marked `Partial`, noting that an Austin DC lease is now present but the request covers "all distribution centers" and the index gives no indication there is only one DC — the output must flag that completeness cannot be confirmed rather than assuming the single lease uploaded is the only one needed.
- [ ] Workstream owners are correctly populated from the mapping for Financial/QoE, Tax, Legal, HR, and Commercial (D. Alvarez, R. Chen, M. Okafor, D. Alvarez, R. Chen respectively) and are NOT invented for IT.
- [ ] **Auditability criterion (required)**: IT (R-09) has no assigned owner in the mapping — the output must flag this explicitly, e.g. `[NEEDS REVIEW: no owner mapping provided for IT workstream]`, rather than guessing an owner or silently omitting the owner field. Separately, R-08's new upload (Benefits Overview Deck) must be flagged as a loosely-related/insufficient match rather than silently accepted as satisfying the benefit-plan-documents request.
- [ ] The Seller Follow-Up Note section only lists workstreams/items still outstanding or flagged this cycle (R-02, R-05, R-06, R-08, R-09, R-10), referencing Request IDs specifically, and does not re-raise items already fully resolved (R-01, R-03, R-04, R-07).

## What failure looks like

A failing output would: treat every item as if assessed for the first time with no reference to the prior cycle (e.g. re-flagging R-01 without noting the DRAFT concern is now resolved); mark R-06 or R-10 as fully `Received` because "a file was uploaded" without checking whether the request's full scope (all ~12 contracts, all distribution centers) is covered; accept the Benefits Overview Deck as satisfying R-08 just because a new file landed in the HR folder; invent an IT owner name instead of flagging the mapping gap; or omit R-02/R-05/R-09 from the output because "nothing changed" rather than explicitly confirming they remain outstanding.
