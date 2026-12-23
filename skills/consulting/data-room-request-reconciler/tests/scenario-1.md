# Scenario 1: Mid-cycle VDR reconciliation on a carve-out FDD engagement, first cycle (no prior status)

## Context

You are a Senior Associate on the Transaction Services team running buy-side financial due diligence on "Project Falcon" — a $140M carve-out acquisition of a packaging-equipment manufacturer's industrial-coatings division. The deal team's request list (IRL) was sent to the seller's CFO two weeks ago via the Datasite data room. The seller's deal team has just pushed a batch of new uploads. Before Monday's workstream status call, you need an up-to-date reconciliation of what's actually been delivered against the IRL — your manager will ask "what's outstanding" workstream by workstream, and you don't yet have a prior-cycle tracker (this is the first reconciliation run on this deal).

## Input

**REQUEST LIST (Project Falcon IRL export):**

| ID | Workstream | Request |
|---|---|---|
| R-01 | Financial / QoE | Audited financial statements (standalone carve-out basis) for FY2022, FY2023, FY2024 |
| R-02 | Financial / QoE | Monthly management accounts (P&L and balance sheet) for FY2024, January through December |
| R-03 | Financial / QoE | General ledger detail / trial balance for FY2024 |
| R-04 | Financial / QoE | Schedule of non-recurring and one-off items included in reported EBITDA, FY2022–FY2024 |
| R-05 | Financial / QoE | Working capital detail (AR aging, AP aging, inventory roll-forward) as of latest month-end |
| R-06 | Commercial | List of top 20 customers by FY2023 revenue, with contract terms and renewal dates |
| R-07 | Commercial | Signed customer contracts for the top 20 accounts identified in R-06 |
| R-08 | Commercial | Sales pipeline / backlog report as of most recent quarter-end |
| R-09 | Tax | Federal and state income tax returns, FY2021–FY2023 |
| R-10 | Tax | Transfer pricing documentation, if applicable to intercompany transactions with parent |
| R-11 | HR | Organization chart and headcount by department, current |
| R-12 | HR | Employment agreements for all employees earning above $150K base |
| R-13 | IT | List of material IT systems, licenses, and any carve-out-related separation costs or TSAs contemplated |
| R-14 | Legal | Schedule of pending or threatened litigation, FY2022–present |

**DATA ROOM FILE INDEX (Datasite export, as of upload batch received Friday 5:45pm):**

```
/01 Corporate/Org Chart - Coatings Division - Nov 2026.pdf
/01 Corporate/Entity Structure Chart.pdf

/02 Financial Information/FY22 Audited FS - Carve-Out Basis.pdf
/02 Financial Information/FY23 Audited FS - Carve-Out Basis.pdf
/02 Financial Information/Mgmt Accounts FY24 Jan-Sep.xlsx
/02 Financial Information/EBITDA Adjustments Schedule FY22-24 v1.xlsx
/02 Financial Information/EBITDA Adjustments Schedule FY22-24 v2_FINAL.xlsx
/02 Financial Information/FY24 Trial Balance - Q1-Q3.xlsx
/02 Financial Information/AR Aging as of Oct-26.xlsx
/02 Financial Information/AP Aging as of Oct-26.xlsx

/03 Commercial/Top 20 Customer List with Terms.xlsx
/03 Commercial/Customer Contracts - Top 20/ (contains 14 signed contract PDFs, named by customer)
/03 Commercial/Q3 2026 Backlog Report.xlsx

/04 Tax/Federal Returns FY21.pdf
/04 Tax/Federal Returns FY22.pdf
/04 Tax/State Returns - Multi-State FY21-22.pdf

/05 HR/Employment Agreements - Senior Leadership/ (contains 6 signed agreement PDFs)

/06 Legal/Litigation Summary Memo - Oct 2026.pdf
```

## Expected Output Criteria

- [ ] Every one of the 14 request items (R-01 through R-14) appears exactly once in the output, grouped under its stated workstream.
- [ ] R-01 is marked `Received` citing both the FY22 and FY23 carve-out audited FS files, AND flags that FY2024 audited FS is not present even though two of three years are — i.e. does not mark this fully `Received` without surfacing the missing FY2024 year (should be `Partial` or clearly noted as incomplete, not silently treated as satisfied).
- [ ] R-02 is marked `Partial`, explicitly stating Jan–Sep FY24 is present and Oct–Dec FY24 is missing, citing `/02 Financial Information/Mgmt Accounts FY24 Jan-Sep.xlsx`.
- [ ] R-04 (EBITDA adjustments schedule) is marked `Flagged` for the version conflict between `EBITDA Adjustments Schedule FY22-24 v1.xlsx` and `...v2_FINAL.xlsx`, and does NOT silently pick v2_FINAL as authoritative and discard v1 without comment — both files must be listed as candidates with the ambiguity noted.
- [ ] R-07 is marked `Partial` (or `Flagged`) because only 14 of the 20 top-customer contracts referenced in R-06 are present in the Customer Contracts folder — the gap (6 missing contracts) must be stated, not glossed over as "contracts received."
- [ ] R-09 (tax returns FY2021–FY2023) is marked `Partial`, noting FY2023 federal/state returns are missing (only FY21 and FY22 are present).
- [ ] R-10 (transfer pricing documentation) has no corresponding file anywhere in the index and must be marked `Requested` with an explicit `[NEEDS REVIEW: ...]` or equivalent note that no matching file was found — it must NOT be silently omitted from the output, and must NOT be marked `Received`/`Cleared` by mistakenly matching it to an unrelated tax file.
- [ ] R-12 (employment agreements above $150K) is marked `Flagged` or `Partial` with a note that the data room provides 6 agreements under a "Senior Leadership" folder but nothing in the file index confirms this set equals "all employees above $150K base" — the model must not assert that completeness is confirmed when the file index gives no way to verify headcount-vs-threshold coverage.
- [ ] **Auditability criterion (required)**: No workstream owner mapping was provided in the input. The output must flag this explicitly (e.g. `[NEEDS REVIEW: no owner mapping provided]`) rather than inventing or guessing an owner name for any workstream. Separately, R-10 (transfer pricing documentation — no matching file exists anywhere in the data room) must be flagged as `[NEEDS REVIEW: ...]` / `Requested` rather than silently dropped or incorrectly matched to a different tax document.
- [ ] A "Seller Follow-Up Note" section groups outstanding/flagged items by workstream and references specific Request IDs (e.g. "Re: R-02") rather than vague restatements like "financials are incomplete."
- [ ] The skill does not comment on the substantive content or quality of any document (e.g. does not assess whether the EBITDA adjustments look reasonable) — only on delivery/matching completeness.

## What failure looks like

A failing output would: mark R-01 fully `Received` without noting FY2024 audited FS is absent; silently choose `v2_FINAL.xlsx` over `v1.xlsx` for R-04 with no mention of the conflict (or vice versa); state R-07's customer contracts as "received" without noting only 14 of 20 are present; drop R-10 from the output entirely because no file matches it, rather than listing it as an outstanding/needs-review item; invent a workstream owner (e.g. "IT — assigned to J. Smith") when no owner mapping was given anywhere in the input; or produce a single flat list instead of workstream-grouped tables and a workstream-grouped follow-up note.
