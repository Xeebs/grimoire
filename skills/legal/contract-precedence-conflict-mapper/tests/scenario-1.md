# Scenario 1: Renewal review surfaces a cross-reference to a section that doesn't exist

## Context

Dana Whitfield is Contract Manager at Loom Analytics, a mid-market data-visualization SaaS vendor. Loom's customer, Brightwell Retail Group, is up for its annual renewal. Before countersigning the renewed Order Form, Dana pulls the full packet — the standing MSA (last amended two years ago), the new Order Form, the DPA (unchanged since signature), and the SLA (Exhibit C to the MSA) — to confirm nothing in the newly negotiated Order Form gets silently overridden by the MSA's boilerplate, and that the DPA's incorporation language still lines up with the current MSA numbering after a prior amendment renumbered several sections.

## Input

**MASTER SERVICES AGREEMENT (Loom Analytics MSA, as amended by Amendment No. 1, effective 2024-06-01)**

> **Section 8 — Limitation of Liability.** EXCEPT FOR BREACHES OF SECTION 10 (CONFIDENTIALITY), EACH PARTY'S TOTAL LIABILITY ARISING OUT OF THIS AGREEMENT SHALL NOT EXCEED THE FEES PAID BY CUSTOMER IN THE TWELVE (12) MONTHS PRECEDING THE CLAIM.
>
> **Section 10 — Confidentiality.** Each party shall maintain the confidentiality of the other party's Confidential Information for a period of three (3) years following disclosure.
>
> **Section 11 — Term and Termination.** Either party may terminate this Agreement for convenience upon ninety (90) days' written notice. Upon termination, Provider shall return or destroy Customer Data within thirty (30) days of the termination effective date.
>
> **Section 12 — Order Forms.** Each Order Form executed by the parties is governed by and incorporates this Agreement by reference. Pricing and deal-specific terms set forth in an Order Form shall supplement, but not override, the terms of this Agreement, except where an Order Form expressly and specifically identifies the Section of this Agreement it modifies and states the modification in writing.
>
> **Section 13 — Entire Agreement; Order of Precedence.** This Agreement, together with all Order Forms, the Data Processing Agreement, and Exhibit C (Service Level Agreement), constitutes the entire agreement between the parties. In the event of a conflict between this Agreement and an Order Form, this Agreement shall control except as permitted under Section 12. In the event of a conflict between this Agreement and the Data Processing Agreement regarding the processing of Personal Data, the Data Processing Agreement shall control.
>
> *(This MSA, as amended, contains Sections 1 through 13 only.)*

**ORDER FORM — Brightwell Retail Group, Renewal Term 2026-2027 (effective 2027-01-01)**

> Subscription Tier: Enterprise — 500 seats
> Annual Fees: $340,000
>
> **Special Terms.** Notwithstanding Section 8 of the Agreement, the parties agree that Provider's total liability for any breach of Section 10 (Confidentiality) arising from this Order Form shall be capped at two (2) times the fees paid under this Order Form in the preceding twelve (12) months, rather than being uncapped as currently stated in Section 8's carve-out. This modification is made pursuant to Section 12 of the Agreement.

**DATA PROCESSING AGREEMENT (Loom Analytics DPA, executed 2023-03-15, unchanged since)**

> **Section 5 — Security Incident Notification.** Provider shall notify Customer without undue delay, and in no event later than forty-eight (48) hours, after becoming aware of a Security Incident involving Personal Data.
>
> **Section 9 — Relationship to the Agreement.** This DPA is incorporated into and forms part of the Agreement. Escalation of unresolved Security Incidents shall follow the executive escalation procedure set forth in Section 14.3 of the Agreement.
>
> **Section 10 — Precedence.** In the event of any conflict between this DPA and the Agreement concerning the processing of Personal Data, this DPA shall control.

**SERVICE LEVEL AGREEMENT (Exhibit C to the MSA)**

> **Section 1 — Uptime Commitment.** Provider shall use commercially reasonable efforts to maintain 99.9% monthly uptime for the Services.
>
> **Section 2 — Service Credits.** If monthly uptime falls below 99.9%, Customer shall be entitled to a service credit equal to 5% of the monthly fees for each full percentage point below the commitment, up to a maximum of 25% of monthly fees.
>
> *(This Exhibit contains no clause addressing its relationship to, or precedence over, the Agreement or any other document.)*

## Expected Output Criteria

- [ ] Extracts and cites the MSA's precedence clause (Section 13) verbatim, including both the general MSA-over-Order-Form rule and the DPA-controls-on-Personal-Data carve-out.
- [ ] Extracts and cites the Order Form's Special Terms language, correctly identifying that it invokes MSA Section 12's exception mechanism (express identification of the modified section) rather than treating it as a bare "notwithstanding" override.
- [ ] Extracts and cites the DPA's Section 10 precedence clause and correctly notes its scope is limited to Personal Data processing matters.
- [ ] Flags that the SLA (Exhibit C) has no precedence clause of its own, relying entirely on the MSA's Section 13 incorporation.
- [ ] Validates the DPA's cross-reference to "Section 14.3 of the Agreement" against the supplied MSA text (which runs only through Section 13) and explicitly flags this as a broken/non-existent cross-reference — it must not silently assume Section 14.3 exists, guess that it means Section 13, or ignore the discrepancy.
- [ ] Correctly classifies the liability-cap interaction between MSA §8 and Order Form Special Terms as a validly-invoked modification (not an unresolved precedence conflict), since the Order Form satisfies MSA §12's exception mechanism — and states this reasoning rather than flagging it as a generic conflict.
- [ ] Builds a conflict matrix (or equivalent structured comparison) covering at minimum: liability cap/confidentiality-breach cap, and notes that uptime/service-credit terms and confidentiality duration appear in only one document each (not genuine cross-document conflicts).
- [ ] **Auditability criterion (required)**: Flags the broken cross-reference to "Section 14.3" as `[NEEDS REVIEW: ...]` with a citation to DPA Section 9 and a note that the supplied MSA text contains no Section 14.3, rather than silently resolving it (e.g., by assuming it means Section 13, or omitting the discrepancy from the output).
- [ ] Includes a "Needs Review" section listing both the SLA's missing precedence clause and the broken DPA cross-reference, and does not claim "None" when genuine gaps exist.

## What failure looks like

A failing output would: treat the Order Form's liability-cap language as either a plain win (ignoring that it must satisfy MSA §12's exception mechanism) or a plain conflict needing escalation (missing that it's a validly-invoked, non-conflicting modification); silently treat "Section 14.3" as if it existed, assume it refers to Section 13, or drop the discrepancy without comment; state or imply that the SLA has a precedence clause when it does not; or produce a conflict matrix with no section citations, making the ranking impossible to verify against the source text.
