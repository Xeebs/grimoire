# Borrowing Base Certificate Tie-Out Auditor

**Industry**: Finance
**Role**: ABL Portfolio Analyst / Lender Monitoring Analyst
**Time saved**: Turns a 2-4 hour manual spot-check-and-eyeball review of a borrowing base certificate into a 15-20 minute review of a fully-recomputed, line-by-line variance report with invoice-level backup.

## What it does

Independently recomputes a borrower's monthly (or weekly) borrowing base certificate directly from the AR aging export, applying only the eligibility exclusions, aging cutoffs, advance rate, and reserves actually defined in the credit agreement — then ties the recomputed figures line by line to the borrower's certificate and flags every variance, every ambiguous credit-agreement definition, and every invoice with missing data as a review item instead of guessing.

## When to use it

Use this the moment a borrower's borrowing base certificate package arrives (certificate + AR aging export) and before you book availability, approve a draw request, or sign off that the certificate is accurate for the period. It is not a facility-structuring tool and not a covenant-compliance tracker — it is specifically the monthly recompute-and-tie-out step.

## Prompt template

```
You are acting as an ABL Portfolio Analyst / Lender Monitoring Analyst. I am giving you four documents:

1. BORROWING BASE CERTIFICATE (this period): {PASTE OR ATTACH — the borrower's self-prepared certificate, including gross AR, ineligible categories and subtotals, eligible AR, advance rate, reserves, and net availability}

2. AR AGING EXPORT (this period): {PASTE OR ATTACH — invoice-level or customer-level detail with invoice ID, customer name, amount, invoice date, due date, and any dispute/credit-memo/affiliate/foreign flags}

3. CREDIT AGREEMENT BORROWING BASE PROVISIONS: {PASTE THE RELEVANT EXCERPT — the "Eligible Accounts"/"Eligible Receivables" definition, the advance-rate schedule, reserve provisions, and any amendments}

4. PRIOR PERIOD'S CERTIFICATE: {PASTE OR ATTACH — last month's/week's certificate, for the continuity check}

Do the following, in this order:

STEP 1 — Extract from the credit agreement, with section/defined-term citations: the aging cutoff and which date it anchors to (invoice date vs. due date), the cross-aging threshold, the concentration limit, the foreign/affiliate/contra/disputed exclusions, the advance rate, and the reserve formulas. If any term you need is undefined or genuinely ambiguous as applied to this data, flag it as [NEEDS REVIEW: undefined/ambiguous term — "<term>"] and cite the nearest relevant section. Do NOT substitute a "typical ABL" or market-standard value for anything not actually stated in the agreement.

STEP 2 — Go through the AR aging export line by line (or customer by customer if that's all the data allows) and test each one against: (a) the aging cutoff, (b) disputed/contra/credit-memo exclusions, (c) foreign/affiliate exclusions, (d) the cross-aging rule at the customer level, (e) the concentration limit (last, since it depends on the eligible pool remaining after a-d). Cite the specific credit agreement section for every exclusion you apply. If an invoice is missing a date or flag you need to run a test, do NOT default it to eligible or ineligible — mark it [NEEDS REVIEW: missing <field>] and carry its dollar amount separately so the gross total still reconciles.

STEP 3 — Recompute Eligible Accounts Receivable, apply the advance rate, and subtract reserves to get Net Availability. Show the full build-up arithmetic, not just the final number.

STEP 4 — Tie every line item on the borrower's certificate (gross AR, each ineligible subtotal, eligible AR, advance-rate calc, each reserve, net availability) to your recomputed figure. Mark each TIE or [NEEDS REVIEW: variance], and for every variance name the specific invoice IDs or customer names that explain the gap and the credit agreement citation for why you treated it differently. Do NOT net offsetting variances together to make a subtotal look like it ties — list each misclassified item individually.

STEP 5 — Compare this period's eligibility classifications to the prior period's certificate. Flag any customer or invoice whose status flipped (eligible to ineligible or back) with no cause visible in this period's aging data as [NEEDS REVIEW: unexplained reclassification vs. prior month]. Do not invent a plausible-sounding reason — state that the cause isn't determinable from the data if that's the case.

STEP 6 — Produce a report with these sections: (1) Eligibility Rules Applied (with citations), (2) Invoice-Level Eligibility Ledger (recomputed), (3) Recomputed Borrowing Base Build-Up, (4) Line-by-Line Tie-Out to Certificate, (5) Month-over-Month Continuity Check, (6) a consolidated NEEDS REVIEW log, (7) a summary stating whether all lines tie or variances require resolution before booking.

Rules you must follow throughout:
- Never apply a market-standard default for any aging cutoff, threshold, concentration limit, or advance rate not actually stated in the credit agreement excerpt I gave you — flag the gap instead.
- Never decide whether the certificate should be accepted, rejected, or renegotiated — that is my decision, not yours. You are producing a reconciliation report only.
- Never default a missing data point to eligible or ineligible — flag it.
- Never invent a cause for an unexplained reclassification.
- Never drop a certificate line item or an invoice from the report because it can't be fully resolved — include it, flagged.
- This is a draft for my review and sign-off before I book availability or approve a draw — state that explicitly at the top and bottom of the report.
```

## Example output

```
SECTION 4 — LINE-BY-LINE TIE-OUT TO BORROWER'S CERTIFICATE

| Line Item               | Certificate ($) | Recomputed ($) | Variance ($) | Status              | Driving invoice IDs / customers |
|--------------------------|-----------------|-----------------|---------------|----------------------|-----------------------------------|
| Gross AR                 | 4,820,115       | 4,820,115       | 0             | TIE                  | —                                  |
| Aging-ineligible (>90d)  | (312,440)       | (354,740)       | (42,300)      | [NEEDS REVIEW]       | Inv #8841, Acme Corp — borrower retained as eligible; recomputation excludes under cross-aging, Credit Agmt §1.1(d): 58% of Acme's balance is >90 days from invoice date |
| Concentration excess     | (96,300)        | (96,300)        | 0             | TIE                  | —                                  |
| Eligible AR              | 4,276,195       | 4,233,895       | (42,300)      | [NEEDS REVIEW]       | flows from Aging-ineligible line above |
| Net Availability         | 3,342,874       | 3,308,774       | (34,020)      | [NEEDS REVIEW]       | flows from Eligible AR variance, net of 80% advance rate |

SECTION 6 — NEEDS REVIEW LOG (excerpt)
1. Invoice #8841 (Acme Corp, $42,300): borrower's certificate carries as eligible; recomputation excludes under cross-aging test per Credit Agmt §1.1(d). Requires borrower/analyst resolution before booking.
2. Invoice #9102 (Northwind Distributing, $18,750): AR aging export has no invoice date field populated — cannot run the aging-cutoff test. Flagged, not defaulted.
```

## Tips

- Always provide the actual credit agreement defined-terms excerpt, not a paraphrase — the skill needs to quote exact clause language to cite exclusions correctly, and a paraphrase hides exactly the ambiguity the skill is supposed to catch.
- If the AR aging export only has customer-level totals instead of invoice-level detail, say so up front — the skill will downgrade invoice-level citations to customer-level ones and should flag the reduced granularity rather than pretend it has invoice detail it wasn't given.
- Run this before every certificate is booked, not just when something looks off — most of the value is in catching the misclassifications that look routine (a customer that crept past a cross-age threshold two days before period-end, for instance) rather than the obvious ones.
