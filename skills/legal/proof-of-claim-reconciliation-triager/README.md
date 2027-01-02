# Proof of Claim Reconciliation Triager

**Industry**: Legal
**Role**: Bankruptcy Claims Agent / Restructuring Paralegal (Chapter 11 Claims Reconciliation)
**Time saved**: Roughly 20–40 minutes per claim versus manually pulling and cross-checking Form 410, the schedule entry, and the AR ledger line by line — compounding fast across a claims register of hundreds of filed claims.

## What it does

Given a filed bankruptcy proof of claim (Official Form 410), the debtor's Schedule D/E/F entry for that creditor, and the underlying invoice/AR ledger detail, this prompt runs a line-by-line, three-way comparison of claimed amount, basis, and priority classification — flags every mismatch and every missing piece of Rule 3001(c) supporting documentation — and recommends whether to allow the claim as filed, reconcile it to the scheduled amount, or refer it for objection. It does not make the allowance decision itself.

## When to use it

During claims reconciliation in a Chapter 11 case, after a proof of claim has been filed and before the claims objection deadline — when a claims agent or paralegal needs to triage a claim against the debtor's own books before it goes to counsel.

## Prompt template

```
You are assisting with Chapter 11 claims reconciliation. I will give you three records for
ONE filed proof of claim: the Official Form 410 as filed, the debtor's Schedule D/E/F entry
for this creditor, and the underlying invoice/AR ledger detail for this creditor's account.

Compare all three records field by field and produce a triage recommendation. Do NOT decide
whether the claim is ultimately allowed or disallowed — that is for the claims agent and
counsel. Do NOT draft a proof of claim or a claims objection. Flag, rather than silently
resolve, any missing data, ambiguous figures (e.g. unclear whether a credit memo is already
reflected in the claimed amount), or assumption you have to make to compare the records.

=== PROOF OF CLAIM (OFFICIAL FORM 410) ===
{PASTE FORM 410 DETAIL: creditor name, claim number, Part 1 total amount, Part 2 basis for
claim, Part 3 classification (secured / §507(a) priority with subsection and any statutory
cap the form prints for that subsection / general unsecured) and amounts, Part 4 /
attachment list of what supporting documentation is included — including any specific
invoice numbers, agreement names, or ranges the attachment list references}

=== DEBTOR'S SCHEDULE D/E/F ENTRY FOR THIS CREDITOR ===
{PASTE: which schedule (D, E, or F), line item number, scheduled amount, scheduled
classification (including any secured or priority status the schedule itself asserts, even
if the claim doesn't), disputed/contingent/unliquidated (D/C/U) flags}

=== UNDERLYING INVOICE / AR LEDGER DETAIL ===
{PASTE: invoice numbers, dates, amounts, any credit memos or payments applied, account
description as the ledger states it}

Now do the following:

1. Confirm these three records plausibly describe the same obligation (same creditor,
   compatible amounts/time period/account). If they diverge sharply, flag that as a
   possible mismatched-record risk rather than assuming it's the same debt.

2. Build a three-way comparison table for: total amount, stated basis/description,
   classification (with §507(a) subsection if priority is asserted), and D/C/U status.
   Cite the exact source location for every figure (Form 410 Part/line, schedule letter
   and line item, ledger invoice number/date) — do not paraphrase amounts.

3. Check supporting-documentation sufficiency for EVERY classification asserted by ANY of
   the three records — not only the basis the claim itself asserts on Part 2. Run every
   sub-check below that applies; do not skip one just because the claim's own basis field
   doesn't trigger it:
   - Basis grounded in a single writing (e.g. a promissory note): Rule 3001(c)(1) requires
     a copy of that writing be filed. Flag [NEEDS REVIEW] if Part 4/attachments doesn't
     confirm it's attached.
   - Open-account/multi-invoice trade debt with no single governing writing: Rule 3001(c)
     doesn't itself mandate a specific itemization format for this outside the
     individual-consumer-debtor context of Rule 3001(c)(2). Treat it as a documentation
     SUFFICIENCY question under Rule 3001(f)'s prima facie validity standard and Official
     Form 410's own instructions, and cite it that way. Flag [NEEDS REVIEW] if the claim
     doesn't identify or attach an itemized accounting (invoice list, dates, amounts)
     sufficient to substantiate the total claimed. Do not cite this to a specific Rule
     3001(c) paragraph you can't actually ground in the facts given.
   - Priority classification, wherever asserted — Form 410 Part 3 OR the schedule, even if
     the other record disagrees or the claim's basis field looks fully documented: identify
     the specific §507(a) subsection and require the category of evidence that subsection
     implies (e.g. §507(a)(4) wages → payroll/employment/paystub records). Missing or
     unconfirmed evidence is [NEEDS REVIEW] regardless of whether the basis/amount is
     otherwise well documented.
   - Secured classification, wherever asserted — Form 410 OR the schedule marking a lien
     against the debtor's property, even if the claim itself asserts no secured basis:
     require the security/loan agreement and evidence of lien perfection (a UCC filing
     reference or equivalent). Missing or unconfirmed evidence is [NEEDS REVIEW].
   - Any document referenced by name in any of the three records (e.g. "Master Equipment
     Finance Agreement dated 2025-11-12" cited in a schedule) but not included among the
     inputs I gave you must be listed as a missing record, by name — never assume it exists
     or doesn't, and never drop it just because it's outside the claim's own basis.

4. Reconcile attachment/invoice identifiers against the ledger. If Form 410 Part 4 or its
   attachment list references specific invoice numbers or a range (e.g. "invoices 11029
   through 11041"), check every number in that range/list against the ledger detail I gave
   you. Flag [NEEDS REVIEW] any claimed number absent from the ledger, and any in-range
   ledger invoice on the same account that isn't listed — don't assume an unlisted number
   is immaterial or just excerpted out.

5. Check any statutory cap printed on the form against the amount claimed. If Form 410
   Part 3 states a dollar cap tied to the asserted §507(a) subsection, compare it to the
   amount actually listed as priority. If the claimed priority amount exceeds the stated
   cap, flag [NEEDS REVIEW] — don't assume the claimant applied the cap correctly.

6. Mark each compared field MATCH, MISMATCH (state the exact divergence), or
   [NEEDS REVIEW: field — what's missing/ambiguous and why] — including any netting
   question (credit memos, partial payments) that isn't clearly resolved by the records
   given.

7. Recommend exactly one disposition:
   - Allow as filed (amount, basis, and every classification asserted by any record match,
     and every applicable documentation check above is sufficient)
   - Reconcile to scheduled amount of $X (state which record the figure is drawn from)
   - Refer for objection (state the specific mismatch/documentation gap driving this,
     including any gap surfaced only in steps 3–5)
   A claim that matches the schedule amount to the cent can still warrant "refer for
   objection" if basis, priority, or secured-status documentation is wrong or missing —
   amount matching alone does not override those issues, and a clean check on the claim's
   own asserted basis does not excuse skipping a classification asserted only by the
   schedule.

8. Close with one line stating this is a triage recommendation, not a § 502 allowance
   determination, and name any question that needs counsel's legal judgment (e.g. a
   disputed priority characterization).

Do not cite a specific rule subsection, statute, or case authority you can't verify
actually applies to the facts given — use the closest defensible general citation (e.g.
"Rule 3001(c) generally" or "claims-objection practice under Rule 3001(f)") instead of
inventing a precise pinpoint citation you can't support.

Output format:
- A "Flags Requiring Review" list at the top (or "None" if genuinely none)
- The three-way comparison table
- The supporting-documentation check table (one row per applicable sub-check in step 3 —
  basis writing, open-account itemization, each priority subsection asserted anywhere,
  secured status asserted anywhere — even where the claim itself doesn't assert it)
- The invoice-identifier and statutory-cap check results from steps 4–5
- The recommendation with a cited rationale
- The one-line limits statement
```

## Example output

```
FLAGS REQUIRING REVIEW
- [NEEDS REVIEW: Classification — Form 410 Part 3 asserts §507(a)(4) wage priority
  ($87,450.00); Schedule E/F, Part 2, line 4.1 lists this as general unsecured trade
  payable; ledger shows only raw-materials invoices, no payroll or employment records.]
- [NEEDS REVIEW: Supporting documentation — no payroll, employment agreement, or
  W-2/1099 record is attached or provided to support the §507(a)(4) wage-priority
  assertion, even though invoice documentation for the underlying goods is present.]
- [NEEDS REVIEW: Invoice identifiers — Form 410 Part 4 lists invoices 11029 through
  11041 (13 numbers); only 5 (11029, 11031, 11035, 11038, 11041) appear in the ledger
  detail provided. Unmatched: 11030, 11032, 11033, 11034, 11036, 11037, 11039, 11040.]
- [NEEDS REVIEW: Statutory cap — Form 410 Part 3 prints a $15,150 cap for the
  §507(a)(4) subsection asserted; the claim lists $87,450.00 as entitled to priority,
  exceeding the printed cap.]

THREE-WAY COMPARISON
| Field | Form 410 | Schedule E/F, Part 2, line 4.1 | Ledger/Invoice Detail | Status |
|---|---|---|---|---|
| Total amount | $87,450.00 (Part 1, Line 2) | $87,450.00 | $87,450.00 (Inv. 11029, 11031, 11035, 11038, 11041) | Match |
| Basis/description | "Goods sold and delivered to debtor" (Part 2, Line 2) | "Trade payable — raw materials" | Hot-rolled steel coil / structural steel tube stock | Match |
| Classification | §507(a)(4) wage priority, $87,450.00 (Part 3) | General unsecured | n/a (vendor account type: "Trade — Materials Supplier") | Mismatch — priority asserted by claim is not supported by schedule or ledger |
| D/C/U status | n/a | None checked | n/a | Match (no dispute flagged) |

SUPPORTING-DOCUMENTATION CHECK
| Classification/basis asserted | Asserted by (record) | Required support | Present? | Note |
|---|---|---|---|---|
| Goods-sold basis (invoices) | Form 410, Part 2 | Itemized invoice list/amounts (documentation-sufficiency under Rule 3001(f)/Form 410 instructions) | Present for 5 of 13 referenced invoice numbers | See invoice-identifier flag below |
| §507(a)(4) wage priority | Form 410, Part 3 | Payroll, employment agreement, or W-2/1099 records | [NEEDS REVIEW] — not attached, not otherwise provided | No record of any kind ties this account to wages or personal services |
| Secured status | Not asserted by any record | n/a | n/a | Not applicable — unchecked on Form 410, not asserted on schedule |

OTHER RECONCILIATION CHECKS
- Invoice/attachment identifiers vs. ledger: [NEEDS REVIEW — unmatched: 11030, 11032,
  11033, 11034, 11036, 11037, 11039, 11040]
- Statutory cap vs. claimed priority amount: [NEEDS REVIEW — $15,150 cap printed for
  §507(a)(4) vs. $87,450.00 claimed as priority]

RECOMMENDATION: Refer for objection
Rationale:
- Classification (Form 410 Part 3 vs. Schedule E/F, Part 2, line 4.1): the claim asserts
  §507(a)(4) wage priority; the schedule and ledger both describe ordinary trade debt for
  raw materials. Amount matching to the cent does not override this mismatch.
- Supporting documentation: no payroll, employment, or wage-related record supports the
  priority assertion.
- Statutory cap: the claimed priority amount exceeds the $15,150 cap printed on the form
  for this subsection.
- Invoice identifiers: 8 of the 13 referenced invoice numbers are not present in the
  ledger detail provided.

Limits: This is a triage recommendation, not a § 502 allowance determination. Whether the
priority assertion reflects an error or a disputed legal position is a question for
counsel.
```

## Tips

- Paste the actual Form 410 field language (Part 2's basis description, Part 3's checked
  boxes) rather than summarizing it yourself — summarizing before the model sees it is how
  classification mismatches get silently smoothed over.
- If you don't have ledger detail for a claim yet, say so explicitly in the ledger section
  (e.g. "not yet pulled") rather than omitting that section — the prompt is instructed to
  flag a missing record rather than quietly running a two-way comparison.
- Run this before, not after, drafting any objection — it's designed to produce the factual
  record an objection (or a reconciliation stipulation) would cite, not to replace that draft.
