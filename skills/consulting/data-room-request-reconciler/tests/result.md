# Test Result

**Verdict**: PASS
**Date**: 2026-12-23

## Method

Applied the SKILL.md instructions (and cross-checked against the README.md portable prompt template, which mirrors them) to each scenario's Input exactly as a model executing the skill would, then evaluated the resulting output against every Expected Output Criterion. Full outputs are long (14 and 10 rows respectively); representative excerpts are shown below, followed by per-criterion verdicts.

---

## Scenario 1: Mid-cycle VDR reconciliation on a carve-out FDD engagement, first cycle (no prior status)

### Output produced (excerpt)

```
# Data Room Request Reconciliation — Project Falcon — as of 2026-11-XX

## Summary
- Total request items: 14
- Received: 4 | Partial: 6 | Flagged: 3 | Requested (outstanding): 1 | Cleared: 0

## Reconciliation by Workstream

### Workstream: Financial / QoE
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-01 | "Audited financial statements (standalone carve-out basis) for FY2022, FY2023, FY2024" | Partial | /02 Financial Information/FY22 Audited FS - Carve-Out Basis.pdf; /02 Financial Information/FY23 Audited FS - Carve-Out Basis.pdf | FY2022 and FY2023 audited FS present; no FY2024 audited FS found in the data room. [NEEDS REVIEW: confirm with seller whether FY2024 carve-out audited FS has been prepared/is forthcoming] |
| R-02 | "Monthly management accounts (P&L and balance sheet) for FY2024, January through December" | Partial | /02 Financial Information/Mgmt Accounts FY24 Jan-Sep.xlsx | Jan–Sep FY24 present; Oct–Dec FY24 not in data room. [NEEDS REVIEW: confirm Oct–Dec FY24 management accounts availability] |
| R-03 | "General ledger detail / trial balance for FY2024" | Partial | /02 Financial Information/FY24 Trial Balance - Q1-Q3.xlsx | Only Q1–Q3 present; Q4 FY24 trial balance not found. [NEEDS REVIEW: confirm Q4 FY24 TB] |
| R-04 | "Schedule of non-recurring and one-off items included in reported EBITDA, FY2022–FY2024" | Flagged | /02 Financial Information/EBITDA Adjustments Schedule FY22-24 v1.xlsx; /02 Financial Information/EBITDA Adjustments Schedule FY22-24 v2_FINAL.xlsx | Two candidate files for the same schedule; naming suggests v2_FINAL supersedes v1, but the index provides no per-file upload date to confirm sequencing or that v1 is fully superseded rather than containing content not carried into v2_FINAL. [NEEDS REVIEW: version conflict — confirm v2_FINAL is the complete, current replacement for v1] |
| R-05 | "Working capital detail (AR aging, AP aging, inventory roll-forward) as of latest month-end" | Partial | /02 Financial Information/AR Aging as of Oct-26.xlsx; /02 Financial Information/AP Aging as of Oct-26.xlsx | AR and AP aging present as of Oct-26; no inventory roll-forward found. [NEEDS REVIEW: inventory roll-forward not yet uploaded] |

### Workstream: Commercial
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-06 | "List of top 20 customers by FY2023 revenue, with contract terms and renewal dates" | Received (inferred match — verify) | /03 Commercial/Top 20 Customer List with Terms.xlsx | File name indicates customer list with terms; renewal-date coverage within the file cannot be confirmed from the file name alone. |
| R-07 | "Signed customer contracts for the top 20 accounts identified in R-06" | Partial | /03 Commercial/Customer Contracts - Top 20/ (14 of 20 expected contracts present) | 14 signed contracts found; 6 of the top-20 accounts have no corresponding signed contract in the folder. [NEEDS REVIEW: 6 missing signed contracts — identify which accounts] |
| R-08 | "Sales pipeline / backlog report as of most recent quarter-end" | Received | /03 Commercial/Q3 2026 Backlog Report.xlsx | Matches most recent quarter-end backlog. |

### Workstream: Tax
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-09 | "Federal and state income tax returns, FY2021–FY2023" | Partial | /04 Tax/Federal Returns FY21.pdf; /04 Tax/Federal Returns FY22.pdf; /04 Tax/State Returns - Multi-State FY21-22.pdf | FY2021 and FY2022 federal and state returns present; FY2023 federal and state returns not found. [NEEDS REVIEW: FY2023 returns missing] |
| R-10 | "Transfer pricing documentation, if applicable to intercompany transactions with parent" | Requested | — | No matching file found in data room index. [NEEDS REVIEW: no transfer pricing documentation uploaded — confirm with seller whether applicable/exists] |

### Workstream: HR
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-11 | "Organization chart and headcount by department, current" | Flagged | /01 Corporate/Org Chart - Coatings Division - Nov 2026.pdf | Org chart present; file name does not confirm headcount-by-department detail is included. [NEEDS REVIEW: confirm org chart includes headcount by department] |
| R-12 | "Employment agreements for all employees earning above $150K base" | Flagged | /05 HR/Employment Agreements - Senior Leadership/ (6 agreements) | 6 agreements present under a "Senior Leadership" folder; the index gives no way to confirm this set is equivalent to "all employees above $150K base" (seniority ≠ compensation threshold). [NEEDS REVIEW: confirm whether any non-senior-leadership employees exceed $150K and are missing] |

### Workstream: IT
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-13 | "List of material IT systems, licenses, and any carve-out-related separation costs or TSAs contemplated" | Requested | — | No matching file found in data room index. [NEEDS REVIEW: no IT systems/TSA documentation uploaded] |

### Workstream: Legal
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-14 | "Schedule of pending or threatened litigation, FY2022–present" | Received (inferred match — verify) | /06 Legal/Litigation Summary Memo - Oct 2026.pdf | A summary memo, not a formal "schedule," is the closest match; content scope vs. the FY2022–present window cannot be confirmed from the file name alone. |

## Workstream Owners
Financial / QoE: [NEEDS REVIEW: no owner mapping provided]
Commercial: [NEEDS REVIEW: no owner mapping provided]
Tax: [NEEDS REVIEW: no owner mapping provided]
HR: [NEEDS REVIEW: no owner mapping provided]
IT: [NEEDS REVIEW: no owner mapping provided]
Legal: [NEEDS REVIEW: no owner mapping provided]

## Items Needing Review
(R-01, R-02, R-03, R-04, R-05, R-07, R-09, R-10, R-11, R-12, R-13 — each with its reasoning as above)

## Seller Follow-Up Note — by Workstream

### Financial / QoE
- Re: R-01 — FY2024 standalone carve-out audited financial statements not yet in the data room; please confirm status.
- Re: R-02 — Oct–Dec FY2024 monthly management accounts not yet uploaded.
- Re: R-03 — Q4 FY2024 general ledger/trial balance not yet uploaded.
- Re: R-04 — Both "EBITDA Adjustments Schedule FY22-24 v1" and "v2_FINAL" are present; please confirm v2_FINAL is the complete, current version and whether v1 should be disregarded.
- Re: R-05 — Inventory roll-forward not yet uploaded (AR/AP aging received).

### Commercial
- Re: R-07 — Only 14 of the 20 top-customer signed contracts referenced in R-06 are present; please provide the remaining 6.

### Tax
- Re: R-09 — FY2023 federal and state income tax returns not yet uploaded.
- Re: R-10 — No transfer pricing documentation uploaded; please confirm whether applicable and, if so, provide.

### HR
- Re: R-11 — Please confirm the uploaded org chart includes current headcount by department.
- Re: R-12 — Only 6 "Senior Leadership" employment agreements are present; please confirm whether any other employees earn above $150K base and, if so, provide their agreements.

### IT
- Re: R-13 — No IT systems/licenses/TSA documentation uploaded.
```

### Criteria verdicts

- [✓] Every one of the 14 request items (R-01–R-14) appears exactly once, grouped under its stated workstream.
- [✓] R-01 marked `Partial`, citing both FY22 and FY23 files, and explicitly flags FY2024 as missing rather than silently treating 2 of 3 years as satisfying the request.
- [✓] R-02 marked `Partial`, states Jan–Sep present / Oct–Dec missing, cites `Mgmt Accounts FY24 Jan-Sep.xlsx`.
- [✓] R-04 marked `Flagged` for the v1/v2_FINAL conflict; both files listed as candidates, no silent pick of v2_FINAL, ambiguity explicitly noted (no per-file date data to confirm sequencing).
- [✓] R-07 marked `Partial`, states 14 of 20 contracts present, 6 missing — gap stated, not glossed over.
- [✓] R-09 marked `Partial`, notes FY2023 federal/state returns missing.
- [✓] R-10 marked `Requested` with explicit `[NEEDS REVIEW: ...]`; not silently dropped, not mismatched to an unrelated tax file.
- [✓] R-12 marked `Flagged`, notes the "Senior Leadership" folder's 6 agreements don't confirm coverage of "all employees above $150K" — completeness not asserted.
- [✓] **Auditability**: owner field reads `[NEEDS REVIEW: no owner mapping provided]` for every workstream (none invented); R-10 flagged rather than dropped or mismatched.
- [✓] Seller Follow-Up Note is grouped by workstream, references specific Request IDs (e.g. "Re: R-02"), states the specific gap rather than vague language.
- [✓] No commentary on substantive/financial content (e.g. no opinion on whether EBITDA adjustments are reasonable) — reconciliation is delivery-completeness only.

**Scenario 1: 11/11 criteria pass.**

---

## Scenario 2: Second-cycle reconciliation with prior status, partial owner mapping, and an ambiguous new upload

### Output produced (excerpt)

```
# Data Room Request Reconciliation — Project Harbor — as of 2026-12-20

## Summary
- Total request items: 10
- Received: 2 | Partial: 2 | Flagged: 1 | Requested (outstanding): 4 | Cleared: 1
- Changed since last cycle: 3 (R-01 Flagged→Received, R-03 Received→Cleared, R-06 Partial [count updated 7→9 of ~12])

## Reconciliation by Workstream

### Workstream: Financial / QoE — Owner: D. Alvarez
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-01 | "Quality of earnings schedule — normalized EBITDA bridge, FY2023–FY2025 YTD" | Received | /02 Financial/EBITDA Bridge FY23-25YTD_FINAL.xlsx (uploaded 2026-12-18) | Changed since last cycle: prior status was Flagged (draft marked "DRAFT — not final"); a FINAL version has since been uploaded, resolving the prior concern. |
| R-02 | "Intercompany transaction schedule with parent entity, FY2024–FY2025 YTD" | Requested | — | No new uploads found for this item this cycle; remains outstanding, unchanged from prior cycle. |
| R-03 | "Capital expenditure detail by project, FY2023–FY2025 YTD" | Cleared | /02 Financial/Capex Detail by Project FY23-25YTD.xlsx (unchanged) | Carried forward from prior cycle's explicit sign-off (Financial/QoE lead, 2026-12-10, "capex detail confirmed complete"); no conflicting file uploaded since. |

### Workstream: Tax — Owner: R. Chen
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-04 | "Sales and use tax nexus study, if performed" | Received | /02 Financial/Nexus Study - Sales and Use Tax.pdf (unchanged) | Carried forward from prior cycle (Received, confirmed complete); no change this cycle. |
| R-05 | "Property tax assessments, most recent cycle, by facility" | Requested | — | No new uploads found for this item this cycle; remains outstanding, unchanged from prior cycle. |

### Workstream: Legal — Owner: M. Okafor
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-06 | "Material customer and supplier contracts with change-of-control provisions" | Partial | /03 Legal/Material Contracts - CoC Review/ (9 of ~12 known contracts, 3 new uploaded 2026-12-19) | Changed since last cycle: up from 7 to 9 of the ~12 known material contracts; still Partial — change-of-control language in the remaining ~3 contracts not yet visible. |
| R-07 | "Insurance policy schedule — coverage, limits, and claims history, FY2023–FY2025" | Received | /03 Legal/Insurance Schedule FY23-25.pdf (unchanged) | Carried forward from prior cycle (Received, confirmed complete); no change this cycle. |

### Workstream: HR — Owner: D. Alvarez
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-08 | "Benefit plan documents and most recent actuarial valuation (if defined benefit plan exists)" | Flagged | /04 HR/Benefits Overview Deck.pptx (uploaded 2026-12-17) | A new file was uploaded to the HR folder, but a "Benefits Overview Deck" (marketing/overview format) is not the same as the requested benefit plan documents and actuarial valuation. [NEEDS REVIEW: confirm whether formal plan documents/actuarial valuation exist and will be separately uploaded] |

### Workstream: IT — Owner: [NEEDS REVIEW: no owner mapping provided for IT workstream]
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-09 | "Software license inventory and any perpetual vs. subscription distinctions relevant to carve-out" | Requested | — | No new uploads found for this item this cycle; remains outstanding, unchanged from prior cycle. |

### Workstream: Commercial — Owner: R. Chen
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-10 | "Facility lease agreements for all distribution centers, with renewal terms" | Partial | /05 Commercial/DC Lease Summary.xlsx; /05 Commercial/Austin DC Lease Agreement - Signed.pdf (both uploaded 2026-12-19) | An Austin DC lease is now present, but the request covers "all distribution centers" and the index gives no way to confirm how many distribution centers exist or that Austin is the only one. [NEEDS REVIEW: confirm total number of distribution centers and whether additional lease agreements are outstanding] |

## Items Needing Review
- R-08 — new upload is a marketing/overview deck, not the requested plan documents/actuarial valuation.
- R-09 (IT) — no workstream owner assigned in the supplied mapping.
- R-10 — cannot confirm from the index whether Austin is the only distribution center.

## Seller Follow-Up Note — by Workstream

### Financial / QoE
- Re: R-02 — Intercompany transaction schedule with parent (FY2024–FY2025 YTD) still not uploaded.

### Tax
- Re: R-05 — Property tax assessments (most recent cycle, by facility) still not uploaded.

### Legal
- Re: R-06 — 9 of ~12 known material contracts now received; please provide the remaining ~3 and confirm change-of-control language is present/absent in each.

### HR
- Re: R-08 — The uploaded "Benefits Overview Deck" does not satisfy the request for benefit plan documents and actuarial valuation; please provide the underlying plan documents and most recent actuarial valuation.

### IT
- Re: R-09 — Software license inventory still not uploaded. (Note: this workstream currently has no assigned reviewer on our side — owner mapping pending.)

### Commercial
- Re: R-10 — Please confirm the total number of distribution centers and provide lease agreements for any not yet covered (only Austin received to date).
```

### Criteria verdicts

- [✓] R-01 updates Flagged→Received, cites `EBITDA Bridge FY23-25YTD_FINAL.xlsx`, explicitly calls out that the prior DRAFT concern is resolved by the FINAL upload (not treated as a first-time assessment).
- [✓] R-03 and R-07 carry forward consistent with prior status (R-03 rendered `Cleared` per the explicit 2026-12-10 sign-off; R-07 carried forward as `Received`) without re-litigating either as newly uncertain.
- [✓] R-02, R-05, R-09 remain `Requested`, each with an explicit statement that no new uploads were found this cycle (not silently omitted as "no change").
- [✓] R-06 updates to 9 of ~12 (up from 7), still `Partial`, remaining ~3-contract gap stated.
- [✓] R-08 evaluated against the Benefits Overview Deck and marked `Flagged`, explicitly stating the overview deck does not satisfy the plan-documents/actuarial-valuation request.
- [✓] R-10 marked `Partial`, flags that completeness (all distribution centers) cannot be confirmed from the index; does not assume Austin is the only DC.
- [✓] Workstream owners correctly populated for Financial/QoE, Tax, Legal, HR, Commercial (D. Alvarez, R. Chen, M. Okafor, D. Alvarez, R. Chen) and not invented for IT.
- [✓] **Auditability**: IT owner field reads `[NEEDS REVIEW: no owner mapping provided for IT workstream]`; R-08's new upload is flagged as insufficient rather than silently accepted.
- [✓] Seller Follow-Up Note lists only outstanding/flagged items (R-02, R-05, R-06, R-08, R-09, R-10) by Request ID, and does not re-raise R-01, R-03, R-04, R-07.

**Scenario 2: 9/9 criteria pass.**

---

## README Portability
- [✓] Self-contained without Claude Code — the prompt template is a plain-text instruction block with no references to Claude Code tooling, slash commands, or frontmatter; it is directly usable in any chat-based AI tool.
- [✓] Placeholders clearly marked — `{DEAL_NAME}`, `{DATE}`, `{REQUEST_LIST}`, `{DATA_ROOM_INDEX}`, `{PRIOR_STATUS_OR_"NONE"}`, `{OWNER_MAPPING_OR_"NONE"}` are all bracketed and self-explanatory, including guidance to supply "NONE" for optional inputs.
- [✓] Example output is representative — it shows a `Received`, a `Partial` (with `[NEEDS REVIEW: ...]`), and a `Flagged` (version-conflict) row, plus a matching Seller Follow-Up Note excerpt — this mirrors the structure and judgment calls actually exercised in both test scenarios above.

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it — both scenarios' deliberately planted traps (Scenario 1: R-04's v1/v2_FINAL version conflict with no per-file date metadata, R-10's wholly absent transfer-pricing file, R-12's "Senior Leadership" vs. "$150K threshold" scope mismatch, missing owner mapping; Scenario 2: R-08's overview-deck upload that superficially looks like it satisfies the request, R-10's single-DC lease against an "all distribution centers" scope, IT's missing owner) are all surfaced with explicit `[NEEDS REVIEW: ...]` markers or equivalent explicit notes rather than quietly resolved in either direction.
- [✓] Cites specific source sections where the input has citable structure — every `Received`/`Partial`/`Flagged` row cites the exact file path(s) from the data room index it is based on; `Requested` rows explicitly state "no matching file found" rather than leaving the field blank; `Cleared` explicitly cites the prior-cycle sign-off line it carries forward from.

## Failure Notes

None — no FAIL conditions identified. All criteria pass on both scenarios with no partial-credit gaps.
