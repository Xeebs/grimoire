---
name: borrowing-base-certificate-tie-out-auditor
description: Given a monthly borrowing base certificate, the borrower's AR aging export, the credit agreement's borrowing base/eligibility definitions and advance-rate schedule, and the prior month's certificate, recomputes eligible collateral and availability exclusion by exclusion from the aging detail, ties the result line by line to the borrower's certificate, and flags every variance and every ambiguous definition or missing aging data point as [NEEDS REVIEW] rather than applying a default — for ABL Portfolio Analysts and Lender Monitoring Analysts.
industry: finance
role: ABL Portfolio Analyst / Lender Monitoring Analyst
trigger: A monthly (or weekly) borrowing base certificate has arrived from the borrower and must be recomputed from the AR aging and tied out to the credit agreement's eligibility definitions before the analyst books availability or releases a draw
---

## Context

The analyst receives, on a recurring cadence (usually monthly, sometimes weekly), a package from the borrower:

1. A **borrowing base certificate** — the borrower's self-prepared calculation of gross receivables, ineligibles by category, eligible receivables, the advance rate applied, reserves, and resulting availability.
2. The **AR aging detail export** — invoice-level (or at minimum customer-level) receivables with invoice date, due date, customer name, amount, and often a dispute/credit-memo flag.
3. The **credit agreement's borrowing base provisions** — typically the "Eligible Accounts" (or "Eligible Receivables") definition in the defined-terms section, the advance-rate schedule, the reserve provisions (dilution reserve, rent/landlord reserve, etc.), and any amendments that changed these.
4. The **prior month's certificate** — used to sanity-check that the borrower's eligibility classifications haven't shifted without a traceable cause (a customer eligible last month and ineligible this month should have a reason visible in the data, such as crossing an aging threshold or a new dispute).

A vendor-described manual version of this task has the analyst spot-check the borrower's arithmetic and eyeball the aging — which is exactly where misclassified cross-aged accounts, miscounted concentration limits, and stale foreign/affiliate flags slip through uncaught, directly overstating availability.

This skill does not design a borrowing base facility and does not decide whether to accept, reject, or renegotiate the certificate. It independently recomputes eligible collateral and availability from the source aging data, applying only the exclusion tests actually stated in the credit agreement, and reports every point where its recomputation disagrees with the borrower's certificate — with the invoice IDs or customer names behind each variance — so the analyst can resolve it before booking.

---

## Instructions

Follow these steps in sequence. Do not produce the final report before completing Steps 1–6.

### Step 1 — Extract the governing eligibility and advance-rate rules

From the credit agreement excerpt provided, extract and quote (with section/defined-term citation):
- The aging cutoff(s) that make a receivable ineligible (e.g., "unpaid more than 90 days from original invoice date" or "60 days past due date") — note which anchor (invoice date vs. due date) the agreement actually uses; these are not interchangeable
- The cross-aging rule (e.g., "if more than 50% of a customer's receivables are ineligible under the aging test, the entire customer balance is ineligible") and its threshold percentage
- The concentration limit (the maximum percentage of eligible AR, or of total eligible AR pool, attributable to one customer or customer group, and how the excess is treated)
- Foreign account, affiliate/intercompany, contra/offset, and bill-and-hold or disputed/credit-memo exclusions, as defined
- The advance rate(s) applicable to eligible accounts
- Any reserves (dilution reserve, rent/landlord waiver reserve, etc.) and how each is calculated
- Any amendment that changed these terms since the prior certificate, and its effective date

If a term the certificate relies on (e.g., "cross-aged," "disputed," "affiliate") is used in the credit agreement but not defined, or is defined in a way that is genuinely ambiguous as applied to this fact pattern, do not infer a market-standard meaning. Mark it `[NEEDS REVIEW: undefined/ambiguous term — "<term>", cite nearest relevant section]` and proceed using the borrower's apparent treatment only as a labeled assumption, never as a fact.

### Step 2 — Build the recomputed eligibility ledger from the AR aging

For every invoice (or customer line, if the aging export is only customer-level) in the AR aging export, test it against each rule from Step 1, in this order: (a) individual-invoice aging cutoff, (b) disputed/contra/credit-memo exclusion, (c) foreign/affiliate exclusion, (d) cross-aging exclusion at the customer level, (e) concentration limit at the customer level (applied last, since it depends on the eligible pool remaining after a–d).

For each invoice:
- Record invoice ID, customer, amount, invoice date, due date, days outstanding (computed from whichever anchor the credit agreement specifies)
- Record which exclusion(s), if any, apply, with the specific credit agreement citation
- If an invoice is missing the date field needed to run the aging-cutoff test, or the customer's foreign/affiliate/dispute status cannot be determined from the inputs provided, do **not** default it to eligible or ineligible. Mark that line `[NEEDS REVIEW: missing <field> — cannot test eligibility]` and exclude it from both the eligible and ineligible totals until resolved, carrying its dollar amount in a separate "unresolved" line so the certificate's gross total still ties.

### Step 3 — Recompute Eligible Accounts, apply advance rate and reserves

Sum the recomputed eligible AR after all exclusions. Apply the advance rate from Step 1 to get Gross Availability. Subtract reserves per their stated formulas to get Net Availability (before outstanding loans/LCs). Show the full build-up as worked arithmetic, not just the final figure.

### Step 4 — Line-by-line tie-out to the borrower's certificate

For every line item on the borrower's certificate (Gross AR, each ineligible category subtotal, Eligible AR, Advance Rate × Eligible AR, each reserve, Net Availability), place the recomputed figure next to the certificate's figure and compute the variance.

- Figures that match exactly (or within $1.00 / a user-stated tolerance) are marked **TIE**
- Any variance is marked `[NEEDS REVIEW: variance]` with the dollar amount, and the specific invoice IDs or customer names that explain the gap (e.g., "Borrower includes Invoice #8841 ($42,300, Customer Acme Corp) as eligible; recomputation excludes it under cross-aging, Credit Agreement §1.1(d) — Acme's aging is 58% past 90 days")
- Never net offsetting variances against each other to make a subtotal appear to tie. Report each misclassification individually even if the net dollar effect on a subtotal happens to be small
- Tie the sum of all individual invoice-level eligible amounts to the Eligible AR subtotal as an internal arithmetic check, independent of the borrower comparison

### Step 5 — Month-over-month continuity check

Compare this month's eligibility classification to the prior month's certificate for any customer or invoice that changed category (eligible → ineligible or vice versa) without an apparent cause in this month's aging data (e.g., a customer newly excluded with no aging deterioration, no new dispute flag, and no concentration-limit trigger visible in the data provided). Flag these as `[NEEDS REVIEW: unexplained reclassification vs. prior month]` — do not supply a plausible-sounding reason that isn't traceable to the data.

### Step 6 — Produce the Tie-Out Report

Format per Output Format below.

---

## Output Format

```
BORROWING BASE CERTIFICATE TIE-OUT REPORT
==========================================
Borrower:                [from input]
Facility/Agreement Ref:  [from input]
Certificate Period:      [from input]         Prior Certificate Period: [from input]
Aging Anchor Used:       Invoice Date / Due Date  [per Credit Agreement §X.X]
Tolerance Applied:       [stated, or default $1.00 — labeled as default if not user-specified]
Prepared by:             AI-assisted draft — requires Analyst review and sign-off before booking

──────────────────────────────────────────
SECTION 1 — ELIGIBILITY RULES APPLIED (from Credit Agreement)
──────────────────────────────────────────
| Rule | Definition / Threshold | Citation | Status |
|------|------------------------|----------|--------|
| Aging cutoff | ... | §X.X, "Eligible Accounts" (x) | Clear / [NEEDS REVIEW: ambiguous] |
| Cross-aging | ... | §X.X (y) | ... |
| Concentration limit | ... | §X.X (z) | ... |
| Foreign/affiliate/contra/disputed | ... | §X.X | ... |
| Advance rate | ... % | §X.X | ... |
| Reserves | ... | §X.X | ... |

──────────────────────────────────────────
SECTION 2 — INVOICE-LEVEL ELIGIBILITY LEDGER (recomputed)
──────────────────────────────────────────
| Invoice ID | Customer | Amount | Days O/S (anchor) | Exclusion(s) Applied | Citation | Eligible? |
[One row per invoice; unresolved rows marked NEEDS REVIEW instead of Yes/No]

──────────────────────────────────────────
SECTION 3 — RECOMPUTED BORROWING BASE BUILD-UP
──────────────────────────────────────────
Gross AR:                           $X,XXX,XXX
Less: Aging-ineligible:             $(XXX,XXX)
Less: Cross-aged ineligible:        $(XXX,XXX)
Less: Concentration excess:         $(XXX,XXX)
Less: Foreign/affiliate/contra/disputed: $(XXX,XXX)
Less: Unresolved (NEEDS REVIEW):    $(XXX,XXX)
= Eligible Accounts:                $X,XXX,XXX
× Advance Rate:                     XX%
= Gross Availability:               $X,XXX,XXX
Less: Reserves:                     $(XXX,XXX)
= Net Availability:                 $X,XXX,XXX

──────────────────────────────────────────
SECTION 4 — LINE-BY-LINE TIE-OUT TO BORROWER'S CERTIFICATE
──────────────────────────────────────────
| Line Item | Certificate ($) | Recomputed ($) | Variance ($) | Status | Driving invoice IDs / customers |
[Every certificate line item appears here, TIE or NEEDS REVIEW]

──────────────────────────────────────────
SECTION 5 — MONTH-OVER-MONTH CONTINUITY CHECK
──────────────────────────────────────────
| Customer/Invoice | Prior Month Status | This Month Status | Apparent Cause | Status |
[Flag unexplained reclassifications]

──────────────────────────────────────────
SECTION 6 — NEEDS REVIEW LOG (consolidated)
──────────────────────────────────────────
[Every flagged item from Sections 1–5, listed once, with a one-line description of what's missing or ambiguous and what resolving it requires]

──────────────────────────────────────────
SECTION 7 — SUMMARY
──────────────────────────────────────────
Total certificate line items: X     TIE: X     NEEDS REVIEW: X
Net Availability per Certificate:   $X,XXX,XXX
Net Availability Recomputed:        $X,XXX,XXX  (excludes unresolved NEEDS REVIEW amounts — see Section 6)
Overall Status: [ALL LINES TIE / VARIANCES REQUIRE RESOLUTION BEFORE BOOKING]

DRAFT — THIS REPORT REQUIRES ANALYST REVIEW AND SIGN-OFF BEFORE AVAILABILITY IS BOOKED OR A DRAW IS APPROVED.
```

---

## Auditability

- Every exclusion applied to an invoice or customer cites the specific credit agreement section and defined-term clause that authorizes it. An exclusion with no cited source is not permitted in the ledger.
- Every dollar variance between the recomputed figures and the borrower's certificate names the specific invoice ID(s) or customer name(s) that account for the gap — never a bare dollar figure with no traceable backup.
- Any credit agreement term the recomputation depends on (aging anchor, cross-age threshold, concentration limit, reserve formula) that is undefined or genuinely ambiguous as applied to the facts is marked `[NEEDS REVIEW: undefined/ambiguous term]` with the nearest section cited — the skill never substitutes a market-standard or "typical ABL" default value in its place.
- Any invoice missing a date field, dispute flag, or affiliate/foreign designation needed to run an eligibility test is marked `[NEEDS REVIEW: missing <field>]` and is carried in a separate unresolved total — it is never defaulted to eligible or ineligible, and it is never dropped silently from the gross total.
- Any customer or invoice whose eligibility classification changed from the prior month's certificate without a cause traceable to this month's aging data, dispute flags, or concentration test is marked `[NEEDS REVIEW: unexplained reclassification vs. prior month]` rather than given an invented explanation.
- A default tolerance, if the analyst hasn't specified one, is itself labeled as a default assumption in the report header, not presented as a documented policy.
- The report's final Net Availability figure explicitly states that it excludes unresolved NEEDS REVIEW amounts, so it is never mistaken for a fully-resolved number.

---

## Constraints

- **Never apply a market-standard or "typical ABL" default** for an aging cutoff, cross-age threshold, concentration limit, or advance rate not actually stated in the credit agreement excerpt provided. Flag the gap instead.
- **Do not decide whether to accept, reject, or renegotiate the certificate**, and do not recommend a credit or covenant-waiver decision. This skill produces a reconciliation report only; the lending decision is the analyst's and the credit committee's.
- **Do not net or smooth variances** to make a subtotal appear to tie. Report each misclassified invoice or customer individually.
- **Do not default an invoice with missing data to eligible or ineligible.** Flag it and carry it as unresolved.
- **Do not invent a cause for an unexplained month-over-month reclassification.** State plainly that the cause is not determinable from the provided documents if no traceable cause exists.
- **Do not treat the borrower's certificate as ground truth**, and do not treat the recomputation as automatically correct either — when the credit agreement's own language is ambiguous, present the ambiguity and flag it; resolving contract interpretation is not this skill's role.
- **Do not omit any certificate line item or any invoice from the report**, even when it cannot be fully resolved — it must appear, marked `[NEEDS REVIEW]`, not be dropped for convenience.
- **Do not provide legal advice interpreting an ambiguous credit agreement clause.** Present the ambiguity and recommend the analyst consult the credit agreement's administrative agent or counsel for the authoritative reading.
