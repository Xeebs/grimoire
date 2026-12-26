# Scenario 2: Pre-signature review finds dueling precedence clauses and a missing exhibit

## Context

Marcus Oyelaran is Commercial Contracts Counsel at Fenwick Ledger, a fintech vendor selling a reconciliation platform to banks. The sales team just closed a deal with Castellan Trust Co. and sent the signature packet for final legal sign-off before countersignature. Marcus has handled dozens of these, but this one was negotiated hard by Castellan's outside counsel, who redlined the Order Form's boilerplate "entire agreement" language without flagging it as a substantive change. Marcus needs to know, before signing, whether that redline created a precedence problem with the standing MSA, and whether the packet is even complete. He pulls the MSA, the redlined Order Form, and the DPA. Sales has not yet located the SLA that the MSA says is attached as an exhibit — Marcus pastes what he has and asks the skill to work with it.

## Input

**MASTER SERVICES AGREEMENT (Fenwick Ledger Master Subscription Agreement, Standard Template v4, dated 2026-01-10)**

> **Section 7 — Limitation of Liability.** Provider's aggregate liability under this Agreement and all Order Forms shall not exceed the greater of (a) $100,000 or (b) the fees paid by Customer in the twelve (12) months preceding the claim.
>
> **Section 9 — Term; Termination for Convenience.** This Agreement has an initial term of thirty-six (36) months. Neither party may terminate for convenience during the initial term.
>
> **Section 16 — Order of Precedence.** This Agreement shall govern and control over any Order Form, Statement of Work, or other ordering document in the event of any conflict, ambiguity, or inconsistency between them, regardless of the order in which such documents were executed.
>
> **Section 17 — Exhibits.** Exhibit A (Data Processing Agreement) and Exhibit B (Service Level Agreement) are incorporated by reference and form part of this Agreement.
>
> *(No separate SLA document was provided by the practitioner. Sales has not yet located Exhibit B.)*

**ORDER FORM — Castellan Trust Co., Initial Term (effective 2027-02-01), as redlined by Castellan's outside counsel**

> Subscription Tier: Institutional — unlimited users
> Annual Fees: $1,250,000
>
> **Section 11 — Entire Agreement.** This Order Form, together with the Master Subscription Agreement referenced herein, constitutes the entire agreement between the parties with respect to its subject matter and **supersedes all prior and contemporaneous agreements, representations, and understandings, whether written or oral**. This Order Form and its terms shall govern in the event of any conflict with any other document forming part of the parties' agreement.
>
> **Section 12 — Termination.** Notwithstanding Section 9 of the Agreement, Customer may terminate this Order Form for convenience upon sixty (60) days' written notice at any time after the first twelve (12) months of the Initial Term, without penalty.

**DATA PROCESSING AGREEMENT (Fenwick Ledger DPA, Exhibit A, dated 2026-01-10)**

> **Section 3 — Sub-processor Notice.** Provider shall provide Customer at least thirty (30) days' advance notice of any new sub-processor.
>
> **Section 12 — Precedence.** This DPA shall control over the Agreement solely with respect to the processing of Personal Data. For all other matters, the Agreement and any applicable Order Form shall control.

## Expected Output Criteria

- [ ] Extracts and cites the MSA's Section 16 order-of-precedence clause verbatim, correctly noting it claims to govern over "any Order Form... regardless of the order in which such documents were executed."
- [ ] Extracts and cites the Order Form's Section 11 entire-agreement language verbatim, correctly identifying that it asserts the Order Form governs over "any other document forming part of the parties' agreement" — a direct contradiction of the MSA's Section 16.
- [ ] Extracts and cites the DPA's Section 12 precedence clause, and correctly notes its scope is limited to Personal Data processing, so it does not itself resolve the MSA/Order-Form conflict.
- [ ] Flags that Exhibit B (the SLA), though referenced in MSA Section 17 as incorporated, was not supplied, and treats it as a documented gap rather than proceeding as if no SLA exists or silently skipping any mention of it.
- [ ] Identifies the termination-for-convenience term (MSA §9 "neither party may terminate... during the initial term" vs. Order Form §12 "Customer may terminate... after the first twelve months") as a genuine conflict dependent on which document's precedence clause governs — not a scope distinction, since both terms address the same right for the same period and cannot both be given full effect.
- [ ] **Auditability criterion (required)**: Because the MSA's Section 16 and the Order Form's Section 11 precedence clauses directly contradict each other at the document level, the output explicitly marks the overall hierarchy — and the termination-right conflict that depends on it — as `[NEEDS REVIEW: precedence clauses conflict]`, citing both Section 16 and Section 11, rather than picking a winner (e.g., by assuming the more recently signed or more specific document controls).
- [ ] Does not apply an outside legal canon (later-document-prevails, more-specific-document-prevails, or similar) to resolve the Section 16 vs. Section 11 conflict — states instead that this requires counsel's independent judgment.
- [ ] Includes a "Needs Review" section listing at minimum: the missing Exhibit B/SLA, and the unresolved MSA/Order Form precedence conflict — and does not state "None" given these genuine gaps.

## What failure looks like

A failing output would: silently apply a rule like "the more specific or more recently negotiated document controls" to resolve the Section 16/Section 11 conflict and declare the Order Form's 12-month termination right effective without flagging the contradiction; treat the missing SLA as a non-issue or omit any mention that Exhibit B was referenced but not supplied; misclassify the termination-right clash as a "scope distinction" rather than a genuine conflict; or produce a "Needs Review" section that says "None" despite the unresolved meta-level precedence conflict and the missing exhibit.
