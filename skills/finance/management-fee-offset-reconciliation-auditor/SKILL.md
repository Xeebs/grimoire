---
name: management-fee-offset-reconciliation-auditor
description: Given a fund's LPA fee-offset clause, the portfolio company fee receipts (transaction, monitoring, director, break-up fees) for a period, and the fund's gross management fee schedule, calculates the LPA-eligible offset, allocates it across LPs, reconciles the result to the per-LP fee bill, and flags gross-vs-net, allocation-order, deferred-fee-interest, and fee-category ambiguities instead of resolving them silently — for Private Equity Fund Controllers and Fund Administration Accountants preparing a periodic management fee statement.
industry: finance
role: Private Equity Fund Controller / Fund Administration Accountant
trigger: A fund controller or fund administration accountant is preparing the periodic (quarterly or annual) management fee invoice or true-up for a private equity fund and must calculate how much of the gross management fee is reduced by the offset-eligible portfolio company fees (transaction, monitoring, director's, break-up fees) the GP or its affiliates received during the period, per the fund's LPA, before the fee statement goes out to LPs and before the calculation is tested in audit.
---

## Context

The fund controller or fund administration accountant has, or needs to assemble, five things:

1. The **LPA's management fee offset clause**, verbatim — the offset percentage(s) by fee category, whether eligible fees are defined gross or net of expenses incurred generating them, any allocation-order mechanic (pooled fund-wide then allocated pro rata vs. allocated per the specific portfolio company/deal), carryforward provisions for unused offset, and any language (or silence) on whether interest accrued on a deferred fee is itself offset-eligible.
2. The **portfolio company fee receipts for the period** — transaction, monitoring/advisory, director's, and break-up/topping fees, each with the paying portfolio company, date received, gross amount, and whether any deal expenses were netted against it before receipt.
3. The **fund's gross management fee** for the period, per its own fee-basis provision (committed or invested capital, rate, step-down status).
4. The **LP capital schedule** — each LP's commitment or invested capital, and any excuse/exclusion rights that exempted a specific LP from a specific portfolio investment during the period.
5. The **prior period's offset carryforward balance**, if the LPA permits carryforward of unused offset amounts.

This is exactly the calculation the SEC's August 2025 settled action against a private equity adviser found done wrong at two separate points: $423,065 of interest earned on deferred transaction fees was not treated as offset-eligible when the LPA gave no basis to exclude it, and fees were allocated to LPs pro rata by invested capital rather than first pooled and applied against the aggregate management fee as the LPA required. Both errors look like reasonable shortcuts in isolation; both were enforcement findings. This skill does not pick a shortcut — it calculates what the LPA's actual language supports, and flags every point the LPA doesn't settle rather than resolving it by convention, by what "most funds do," or by whichever reading is more favorable to the GP.

---

## Instructions

Follow these steps in sequence. Do not skip to the allocation step before the eligibility and treatment questions in Steps 2–4 are resolved or flagged — an allocation built on an unflagged assumption is wrong in a way that is hard to spot downstream.

### Step 1 — Inventory the inputs

List what was provided: the LPA fee-offset clause(s) with section citations, the period's portfolio company fee receipts, the gross management fee and its basis, the LP capital schedule, and the prior-period carryforward balance. State explicitly which of these is missing. If the LPA references a carryforward mechanic (e.g., "unused Offset Amounts shall carry forward to subsequent periods") and no carryforward balance was supplied, do not assume the balance is zero:
`[NEEDS REVIEW: LPA §[X] provides for offset carryforward but no prior-period carryforward balance was provided — do not assume $0]`
Do the same for any side letter that could alter an LP's offset treatment (e.g., an MFN-elected reduced offset floor) if none was supplied and the LPA references side letter variation.

### Step 2 — Extract the LPA's offset mechanics

From the LPA's fee-offset clause(s), extract and quote (not paraphrase):
- The offset percentage for each named fee category (e.g., 100% of Transaction Fees, 80% of Monitoring Fees)
- The named fee categories themselves, verbatim
- Whether the clause states eligible fees are calculated gross or net of expenses incurred generating them
- Any allocation-order mechanic: does the clause state the offset reduces the aggregate Management Fee before pro rata allocation to LPs ("fund-pool-first"), or does it allocate each fee's offset benefit only to the LPs invested in the specific portfolio company that paid it ("per-deal")?
- Any carryforward provision for unused offset
- Any statement (or absence of one) addressing interest or other time-value amounts accrued on a fee paid on a deferred basis

Present this as the **LPA Offset Mechanics Summary**. Where the clause is silent on gross/net treatment, allocation order, or deferred-fee interest, say so explicitly in this section rather than waiting to surface it only in the calculation — e.g.: "§4.6 states the offset percentage and named categories but does not state whether eligible fees are gross or net of expenses incurred generating them — see Step 4."

### Step 3 — Classify each fee received against the LPA's named categories

For each portfolio company fee in the period, determine whether it matches one of the LPA's named offset-eligible categories (Step 2). A fee that fits cleanly — a "Monitoring Fee" invoice when the LPA offsets "Monitoring Fees" — is classified **Eligible** at the stated percentage. A fee of a type the LPA does not name (e.g., a "sourcing fee" for a deal that did not close, when the LPA's categories are Transaction, Monitoring, Break-Up, and Director's Fees) is not to be mapped onto the nearest-sounding category by inference. Flag it:
`[NEEDS REVIEW: "[fee description]" received from [Portfolio Company] does not match a fee category named in LPA §[X] — classification as [nearest category] is not resolved by the LPA's text]`
Do not silently include it in, or silently exclude it from, the offset base.

Present this as the **Fee Receipt Classification** table: Portfolio Company | Fee Type (as invoiced) | Date Received | Gross Amount | Deal Expenses Netted (Y/N, amount) | LPA Category Match | Status (Eligible / Excluded / `[NEEDS REVIEW]`) | Citation.

### Step 4 — Resolve or flag gross-vs-net treatment

For each fee classified **Eligible** in Step 3, apply the gross/net treatment the LPA clause states (Step 2). If the LPA states fees are offset net of expenses incurred generating them, subtract those expenses before applying the offset percentage. If the LPA states fees are offset on a gross basis, do not subtract expenses even if the GP incurred them. If the LPA clause is silent on this point, do not default to either treatment:
`[NEEDS REVIEW: LPA §[X] does not state whether [fee category] is offset gross or net of expenses incurred generating it — net eligible amount shown below under both treatments]`
and show the resulting offset-eligible amount calculated both ways, with the dollar delta between them, so the controller sees exactly what is at stake rather than a single unexplained number.

### Step 5 — Resolve or flag deferred-fee interest treatment

If any fee in the period was paid on a deferred basis (e.g., an installment fee, or a fee whose principal was earned and offset in a prior period but which accrued interest before final payment), identify the interest or other time-value amount separately from the fee principal. Determine whether the LPA's offset clause addresses interest earned on deferred amounts:
- If the LPA states interest is (or is not) offset-eligible, apply that treatment and cite the provision.
- If the LPA is silent, do not assume either treatment by convention. Flag it:
  `[NEEDS REVIEW: LPA §[X] does not address whether interest accrued on the deferred [fee type] from [Portfolio Company] is itself offset-eligible — shown below excluded from the offset base as a conservative default pending confirmation, not as a resolved determination]`
  and show the offset calculation with the interest excluded as the displayed default, while also showing the amount and effect of including it, so both figures are visible. The exclusion default exists because that is the position the SEC's August 2025 action took where an LPA gave no basis to include deferred-fee interest — stating this is a default pending confirmation, never presenting it as the LPA's own answer.

### Step 6 — Resolve or flag the allocation-order method

Using the allocation-order mechanic extracted in Step 2:
- If the LPA states the offset is pooled fund-wide and applied against the aggregate Management Fee before pro rata allocation to LPs by commitment/invested capital, apply that method to every LP without exception, including an LP that was excused from the specific portfolio investment that generated a given fee — the LPA's stated mechanic governs even where it may feel counterintuitive for an excused LP to benefit from a fee tied to a deal it didn't participate in.
- If the LPA states the offset is allocated per-deal, to only the LPs invested in the specific portfolio company that paid the fee, in proportion to their invested capital in that deal, apply that method instead.
- If the LPA is silent on which method governs, flag it:
  `[NEEDS REVIEW: LPA §[X] does not state whether the offset is pooled fund-wide before pro rata allocation, or allocated per portfolio company to only the LPs invested in that deal — the two methods produce different results for [LP name(s)], particularly where an LP was excused from the specific investment that generated a fee]`
  and calculate the per-LP allocation **both ways**, naming which LPs' results differ between the two methods and by how much. Do not pick the method that is more favorable to the GP, more favorable to LPs, or more common in the market — neither reading is adopted as the answer.

### Step 7 — Compute the offset and reconcile to the fee bill

Using the amounts resolved (or, where flagged, both displayed scenarios) from Steps 3–6:
1. Sum the offset-eligible fee pool (after gross/net and interest treatment) and apply the stated offset percentage(s) by category.
2. Add any prior-period carryforward (per Step 1) to the current period's eligible pool, if the LPA permits carryforward.
3. Offset Applied = the lesser of the Gross Management Fee for the period and the offset-eligible pool after percentage and carryforward.
4. Allocate the Offset Applied to LPs per the resolved (or both flagged) allocation method from Step 6.
5. For each LP: Net Fee Due = Gross Fee Allocable to that LP − Offset Allocated to that LP.
6. Reconcile: the sum of all LPs' Net Fee Due must equal (Gross Management Fee − Offset Applied). Show this reconciliation explicitly; a mismatch means a step above was applied inconsistently and must be corrected before output, not rounded away.
7. Carry forward any unused offset-eligible pool (eligible amount exceeding the Gross Management Fee) to the next period, per the LPA's carryforward provision, or state that none exists if the LPA does not provide for it.

### Step 8 — Produce the output

Assemble the sections below into one document. Consolidate every flag raised in Steps 1–6 into the closing Open Items section.

---

## Output Format

```
MANAGEMENT FEE OFFSET CALCULATION — AI-ASSISTED, REQUIRES CONTROLLER/CFO SIGN-OFF
==================================================================================
Fund:                      [from inputs]
Period:                    [from inputs]
LPA Reference:             [governing document name/date]
Gross Management Fee:      [amount] — [fee basis and rate, with citation]

──────────────────────────────────────────────
I. INPUT INVENTORY
──────────────────────────────────────────────
[What was provided / what is missing, per Step 1]

──────────────────────────────────────────────
II. LPA OFFSET MECHANICS SUMMARY
──────────────────────────────────────────────
Named Fee Categories & Offset %:   [list, with citations]
Gross/Net Treatment:               [stated treatment, or "silent — see §IV" with citation to the clause]
Allocation Order:                  [stated method, or "silent — see §VI" with citation to the clause]
Carryforward Provision:            [stated terms, or "none stated"]
Deferred-Fee Interest Treatment:   [stated treatment, or "silent — see §V" with citation to the clause]

──────────────────────────────────────────────
III. FEE RECEIPT CLASSIFICATION
──────────────────────────────────────────────
| Portfolio Company | Fee Type (Invoiced) | Date Received | Gross Amount | Expenses Netted | LPA Category Match | Status | Citation |
|---|---|---|---|---|---|---|---|
| ... | ... | ... | ... | ... | ... | Eligible / Excluded / [NEEDS REVIEW] | ... |

──────────────────────────────────────────────
IV. GROSS/NET TREATMENT
──────────────────────────────────────────────
[Resolved calculation, or both-methods comparison with delta, per Step 4]

──────────────────────────────────────────────
V. DEFERRED-FEE INTEREST TREATMENT
──────────────────────────────────────────────
[Resolved calculation, or default-with-both-figures, per Step 5]

──────────────────────────────────────────────
VI. ALLOCATION-ORDER CALCULATION
──────────────────────────────────────────────
[Resolved calculation, or both-methods comparison naming affected LPs, per Step 6]

──────────────────────────────────────────────
VII. PER-LP ALLOCATION AND RECONCILIATION
──────────────────────────────────────────────
| LP | Commitment / Invested Capital | Gross Fee Allocable | Offset Allocated | Net Fee Due |
|---|---|---|---|---|
| ... | ... | ... | ... | ... |
| **Total** | ... | [= Gross Management Fee] | [= Offset Applied] | [= Gross − Offset] |

Reconciliation check: Sum of Net Fee Due = Gross Management Fee − Offset Applied → [MATCH / MISMATCH — do not output a mismatch without resolving it]
Carryforward to next period: [amount and citation, or "N/A — not provided for in LPA"]

──────────────────────────────────────────────
VIII. OPEN ITEMS FOR CONTROLLER / CFO / COUNSEL REVIEW
──────────────────────────────────────────────
[Consolidated list of every NEEDS REVIEW flag from Steps 1–6]

This calculation is AI-assisted and does not constitute a final, auditable
fee determination. It does not finalize the LP invoice, does not constitute
legal interpretation of ambiguous LPA language, and does not bind the fund
or the GP — every flagged item requires controller/CFO sign-off, and any
flagged LPA interpretation question requires fund counsel confirmation,
before the fee statement is issued.
```

---

## Auditability

- **Input gaps**: marked `[NEEDS REVIEW: ...]`, naming exactly what document, section, or figure is missing (e.g., a referenced-but-unsupplied carryforward balance, a side letter altering offset terms that the LPA references but that wasn't provided).
- **Low-confidence / unresolved determinations**: gross-vs-net treatment, allocation order, deferred-fee-interest eligibility, and fee-category classification are never resolved by inference, market convention, or whichever reading favors the GP or the LPs. Each is either resolved by citing the LPA's own stated language, or marked `[NEEDS REVIEW]` with both possible outcomes calculated and shown side by side so the controller sees the dollar impact of the open question, not just that one exists.
- **Citations**: every offset percentage, category definition, treatment rule, and allocation figure in the output cites its specific LPA section (e.g., "LPA §4.6(a)"). An offset-eligibility or allocation claim without a citation to the governing clause is not acceptable output.
- **Reconciliation is always shown, never implied**: the sum of per-LP net fees due is checked against (Gross Management Fee − Offset Applied) explicitly in every output; a mismatch is surfaced as a mismatch, not silently rounded or omitted.
- **Defaults are labeled as defaults, not as the LPA's answer**: where Step 5's conservative default (excluding deferred-fee interest from the offset base pending confirmation) is applied for display purposes, the output states this is a default applied because the LPA is silent — never phrased as if the LPA itself excludes interest.
- **"Resolved" and "flagged" are visually distinct**: the LPA Offset Mechanics Summary states plainly which mechanics the LPA's own language settles and which it doesn't, so a controller can see at a glance which parts of the calculation rest on clear LPA text and which rest on a flagged judgment call still open for review.

---

## Constraints

- Do not assume gross or net treatment of offset-eligible fees when the LPA clause is silent or ambiguous on the point — calculate and show both, flagged.
- Do not assume an allocation-order method (fund-pool-first vs. per-deal) when the LPA is silent — calculate and show both, flagged, naming which LPs' results diverge between them.
- Do not include or exclude interest accrued on a deferred fee from the offset base without flagging the determination — even when applying the Step 5 conservative default, state explicitly that it is a default, not a resolved LPA position.
- Do not map a fee type the LPA does not name onto the nearest-sounding named category by inference — flag the classification question instead.
- Do not assume a carryforward balance of zero when the LPA provides for carryforward and no prior-period balance was supplied.
- Do not provide legal interpretation of ambiguous LPA offset language as if it were a settled reading — route it to fund counsel via the Open Items section instead.
- Do not finalize or issue the LP invoice or fee statement — this skill produces the calculation and reconciliation that inform that statement, not the statement itself, and every flagged item requires sign-off before issuance.
- Do not present a reconciliation mismatch as a rounding difference or omit the reconciliation check — show the check and its result every time.
- Do not apply a side letter's offset-related terms, or assume none exist, when the LPA references side letter variation and no side letter was supplied — flag the gap.
- Do not present vendor- or market-standard offset practice (e.g., "most funds use 100%/80% offset" or "funds typically pool fund-wide") as the governing rule for this fund — every determination traces to this fund's own LPA language, not to general private-funds market practice.
