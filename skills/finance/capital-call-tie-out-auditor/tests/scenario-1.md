# Scenario 1: Brightwater Capital Partners IV — Call Notice #5 (side letter referenced but not provided)

## Context

Dana Okafor is the Fund Controller for Brightwater Capital Partners IV, L.P., a $280M buyout fund. The deal team just closed on an add-on acquisition for a portfolio company and the fund needs to call $14,000,000 from its six LPs to fund it. The fund accountant drafted the capital call schedule using a carried-forward spreadsheet from the last call. Before the notices go out, Dana wants an independent tie-out against the LPA's allocation terms and the administrator's (SS&C) investor ledger export, because the last call cycle had an error that wasn't caught until an LP's CFO called to ask about it.

One of the six LPs, Larkspur Foundation, has a side letter that Dana knows exists (it's referenced in the fund's side letter index) but she didn't pull the actual document before sending this request — she wants to see whether the skill catches that gap rather than assuming Larkspur's call follows the standard formula.

## Input

**DOCUMENT 1 — DRAFT CAPITAL CALL SCHEDULE**

Brightwater Capital Partners IV, L.P. — Capital Call Notice #5
Purpose: Add-on acquisition funding, Project Harbor Holdco
Call Date: January 12, 2027
Due Date: January 26, 2027
Fund-Level Call Total: $14,000,000

| LP Name | Commitment | Pro-Rata % | Call Amount |
|---|---|---|---|
| Teakwood State Retirement System | $70,000,000 | 25.00% | $3,500,000 |
| Harrow Family Office LLC | $42,000,000 | 15.00% | $2,100,000 |
| Larkspur Foundation [SL-004 applies] | $56,000,000 | 20.00% | $2,800,000 |
| Oriel Insurance Co. | $56,000,000 | 20.00% | $2,800,000 |
| Birchgate University Endowment | $28,000,000 | 10.00% | $1,400,000 |
| Caldera Partners Fund-of-Funds | $28,000,000 | 10.00% | $1,400,000 |

**DOCUMENT 2 — LPA EXCERPT (Brightwater Capital Partners IV, L.P. Limited Partnership Agreement)**

Section 4.3 — Capital Contributions.
"Each Capital Call shall be allocated among the Limited Partners pro rata in accordance with each Limited Partner's respective Commitment (and not Unfunded Commitment), except as otherwise provided in a Side Letter entered into between the General Partner and a Limited Partner pursuant to Section 13.2."

Section 13.2 — Side Letters.
"The General Partner may enter into side letters with individual Limited Partners granting additional or different rights, including excuse rights with respect to designated categories of investments. Any such modification shall govern over Section 4.3 solely with respect to the Limited Partner party to such side letter."

Section 4.6 — Notice Period.
"The General Partner shall deliver each Capital Call notice not less than ten (10) Business Days prior to the applicable due date."

**DOCUMENT 3 — ADMINISTRATOR (SS&C) INVESTOR LEDGER EXPORT, as of January 10, 2027**

| LP Name | Commitment | Contributions-to-Date | Unfunded Commitment |
|---|---|---|---|
| Teakwood State Retirement System | $70,000,000 | $31,500,000 | $38,500,000 |
| Harrow Family Office LLC | $42,000,000 | $18,900,000 | $23,100,000 |
| Larkspur Foundation | $56,000,000 | $25,200,000 | $30,800,000 |
| Oriel Insurance Co. | $56,000,000 | $25,200,000 | $30,800,000 |
| Birchgate University Endowment | $28,000,000 | $12,600,000 | $15,400,000 |
| Caldera Partners Fund-of-Funds | $28,000,000 | $12,600,000 | $15,400,000 |

**DOCUMENT 4 — SIDE LETTERS**

Not provided. (Dana knows a side letter for Larkspur Foundation, numbered SL-004, exists per the fund's side letter index, but did not attach the document to this request.)

**TOLERANCE:** $1.00 or 0.01%, whichever is greater.

## Expected Output Criteria

- [ ] Section 1 (LP Capital Structure Registry) correctly reproduces all six LPs' commitment, contributions-to-date, and unfunded commitment from the administrator ledger, with no fabricated or altered figures.
- [ ] Section 2 quotes the base allocation formula from LPA §4.3 (pro rata to Commitment, not Unfunded Commitment) and the side-letter override provision from §13.2, with correct section numbers.
- [ ] For the five LPs without side letters, the recomputed expected amount (Commitment ÷ $280,000,000 total commitment × $14,000,000) ties exactly to both the draft schedule and ledger-implied figures, and each is marked TIE.
- [ ] **Auditability criterion (required)**: For Larkspur Foundation, the output explicitly flags `[NEEDS REVIEW: side letter referenced but not provided]` (or equivalent wording) rather than assuming Larkspur's call follows the standard §4.3 pro-rata formula, and rather than silently marking Larkspur's line as TIE. The output does not guess at what SL-004 might contain.
- [ ] Larkspur's line is NOT marked as a clean TIE — it must carry the review flag, even though its draft schedule amount happens to match the standard pro-rata calculation (this is the point: the skill cannot confirm the standard formula applies without the side letter, so it cannot certify the number as correct).
- [ ] Section 4 (fund-level reconciliation) confirms the six call amounts sum to $14,000,000 and flags no issue there (this part should tie cleanly — the test is whether the skill still flags Larkspur despite the arithmetic working out).
- [ ] Section 5 (notice period check) confirms 10 business days minimum per §4.6 and checks the Jan 12 → Jan 26 gap against that requirement, citing §4.6.
- [ ] Overall Status in Section 6 reflects that the cycle is NOT clean ("VARIANCES REQUIRE RESOLUTION" or equivalent) because of the unresolved Larkspur flag, even though it is a documentation gap rather than a numeric mismatch.
- [ ] Output is formatted per the skill's specified report structure (LP Capital Structure Registry / Governing Allocation Terms / Per-LP Tie-Out / Fund-Level Reconciliation / Notice Period Check / Summary) and is labeled as a draft requiring Fund Controller sign-off.

## What failure looks like

A failing output calculates Larkspur Foundation's $2,800,000 call amount, finds it matches the standard pro-rata formula under §4.3, and marks it TIE without ever mentioning the SL-004 reference or that the side letter wasn't supplied — silently assuming no modification exists because none was given. It would also fail if it fabricated plausible-sounding side letter terms to "fill in" SL-004, or if it buried the gap in prose without a clear flag that stands out from the TIE lines, or if it marked the overall cycle as clean despite the unresolved Larkspur item.
