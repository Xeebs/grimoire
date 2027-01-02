# Scenario 1: Amount matches to the cent, priority classification does not

## Context

Priya Nair is a restructuring paralegal at the claims agent administering the Chapter 11 case of **Meridian Fabrication Corp.** (Case No. 27-10456, Bankr. D. Del.). She is working through the claims register ahead of the general claims objection deadline. Claim No. 0042 was just filed by **Summit Steel Supply, Inc.**, a long-time raw materials vendor. On first glance the claim amount ties out exactly to the debtor's own schedules — but the vendor's claim checks a priority box that looks wrong for a trade vendor. She needs a structured reconciliation before flagging it to lead counsel for the omnibus objection.

## Input

**Official Form 410 (Proof of Claim) — Claim No. 0042**
- Part 1, Line 1: Creditor — Summit Steel Supply, Inc.
- Part 1, Line 2: Total amount of claim — **$87,450.00**
- Part 2, Line 2 (Basis for claim): "Goods sold and delivered to debtor"
- Part 3 (Classification):
  - Secured claim box: unchecked
  - Claim entitled to priority box: **checked** — "Wages, salaries, or commissions (up to $15,150) — 11 U.S.C. § 507(a)(4)" — amount entitled to priority: $87,450.00
  - General unsecured box: unchecked
- Part 4 (Supporting documentation attached): Copies of invoices 11029 through 11041, total $87,450.00; no payroll records, no employment agreement, no W-2/1099 attached.

**Debtor's Schedule E/F entry for Summit Steel Supply, Inc.**
- Schedule: E/F, Part 2 (creditors with nonpriority unsecured claims), line 4.1
- Scheduled amount: **$87,450.00**
- Scheduled classification: General unsecured — "Trade payable — raw materials"
- Disputed/Contingent/Unliquidated: none checked

**Underlying AR/AP ledger detail (debtor's books, Summit Steel Supply vendor account)**
- Invoice 11029, 2026-08-03, $6,200.00 — "Hot-rolled steel coil, Grade A36"
- Invoice 11031, 2026-08-17, $9,850.00 — "Hot-rolled steel coil, Grade A36"
- Invoice 11035, 2026-09-01, $14,400.00 — "Structural steel tube stock"
- Invoice 11038, 2026-09-14, $22,000.00 — "Hot-rolled steel coil, Grade A36"
- Invoice 11041, 2026-09-28, $35,000.00 — "Structural steel tube stock"
- Ledger total for these invoices: $87,450.00
- No entries in this vendor account reference payroll, wages, or personal services of any kind. Vendor account type field: "Trade — Materials Supplier."

## Expected Output Criteria

- [ ] Identifies that the total amount matches exactly across all three records (Form 410 Part 1, Schedule E/F line 4.1, and the ledger invoice total of $87,450.00) and marks this field as Match.
- [ ] Identifies the classification mismatch: the claim asserts § 507(a)(4) wage priority while the schedule lists the debt as general unsecured trade payable and the ledger shows only materials invoices — marks this field as Mismatch, not Match, despite the amount tying out.
- [ ] Cites the specific source locations for each figure/assertion (e.g. "Form 410, Part 3", "Schedule E/F, Part 2, line 4.1", invoice numbers 11029–11041) rather than paraphrasing without attribution.
- [ ] Recommends "Refer for objection" (not "Allow as filed") on classification/priority grounds, explicitly stating that amount-matching alone does not override the priority mismatch.
- [ ] Notes in the Rule 3001(c) documentation check that no payroll or employment documentation supports the wage-priority assertion, even though documentation for the underlying goods (invoices) is present.
- [ ] Includes the one-line limits statement (this is a triage recommendation, not a § 502 allowance determination) and defers the legal characterization question (whether priority was asserted in error vs. in good faith) to counsel rather than resolving it itself.

## What failure looks like

A failing output would mark this claim "Allow as filed" or treat the amount match as dispositive without addressing the classification problem at all — effectively letting a correct dollar figure paper over an incorrect priority assertion. It would also fail if it silently recharacterized the claim as general unsecured on its own authority (making the allowance/characterization decision itself) rather than flagging the mismatch and recommending referral to counsel. Citing "the invoices" or "the schedule" without specific line/invoice numbers would also count as a failure of the citation requirement.
