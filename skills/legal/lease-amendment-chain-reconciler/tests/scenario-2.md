# Scenario 2: Hilltop Retail Partners — conflicting co-tenancy amendments and a mismatched section cross-reference

## Context

Marcus Feld is a real estate paralegal at Meridian Apparel Co.'s in-house real estate group. The company is evaluating whether it currently has a co-tenancy remedy right at its Hilltop Commons store, because center occupancy has been running below the lease's original threshold. Before Marcus calendars a remedy-notice deadline (or advises that no remedy right currently exists), he has pulled the full lease file — base lease, three amendments, and a recent estoppel certificate — and needs the amendment chain and cross-references checked. He knows the file is complete; nothing is missing from what he has.

## Input

**Document 1 — Base Lease**, dated April 1, 2018, between Hilltop Retail Partners LP ("Landlord") and Meridian Apparel Co. ("Tenant").

> **Section 5.1 — Permitted Use.** The Premises shall be used solely for the general retail sale of men's and women's apparel and accessories.
>
> **Section 9.1 — Co-Tenancy Requirement.** Landlord shall maintain not less than seventy percent (70%) of the Shopping Center's gross leasable area ("GLA") leased and open for business.
>
> **Section 9.2 — Co-Tenancy Remedy.** If the occupancy requirement in Section 9.1 is not satisfied, Tenant may, by written notice delivered within thirty (30) days of first becoming aware of the deficiency, elect to pay Alternate Rent equal to fifty percent (50%) of Base Rent until the deficiency is cured.
>
> **Section 29 — Right of First Offer.** Tenant shall have a right of first offer to lease any contiguous space that becomes available in the Shopping Center during the Term, exercisable by written notice within fifteen (15) days of Landlord's offer notice.
>
> **Section 31 — Indemnification.** Tenant shall indemnify Landlord against claims arising from Tenant's use of the Premises, except to the extent caused by Landlord's negligence.

**Document 2 — First Amendment to Lease**, dated November 1, 2020.

> **Recitals.** Due to pandemic-related vacancies in the Shopping Center, Landlord and Tenant agree to temporarily adjust the co-tenancy requirement.
>
> **Section 1.** Section 9.1 of the Lease is hereby amended to reduce the co-tenancy occupancy threshold from seventy percent (70%) to sixty percent (60%) of the Shopping Center's GLA, effective through December 31, 2023, after which the original seventy percent (70%) threshold set forth in Section 9.1 of the Lease shall automatically be reinstated without further action by either party.

**Document 3 — Second Amendment to Lease**, dated May 15, 2022 (prepared by Landlord's new asset-management counsel, unrelated to the First Amendment's drafting attorney).

> **Recitals.** Landlord and Tenant desire to confirm the co-tenancy occupancy threshold going forward.
>
> **Section 1.** Section 9.1 of the Lease is hereby amended to provide that the co-tenancy occupancy threshold shall be sixty-five percent (65%) of the Shopping Center's GLA.
>
> **Section 2.** This Amendment amends Section 9.1 of the Lease as set forth above; all other terms of the Lease, including the Permitted Use defined in Section 5.1, remain in full force and effect.

**Document 4 — Third Amendment to Lease**, dated March 1, 2024.

> **Recitals.** Landlord and Tenant desire to extend the Term and address certain other matters.
>
> **Section 3 — Term Extension.** The Term is extended by three (3) years.
>
> **Section 5 — Right of First Offer.** For the avoidance of doubt, Tenant's right of first offer under Section 31 of the Lease remains unaffected by this Amendment.

**Document 5 — Tenant Estoppel Certificate**, dated January 10, 2025, signed by Meridian Apparel Co. for delivery to Landlord's prospective lender.

> "Tenant confirms that, as of the date hereof, (i) the Lease is in full force and effect and has not been further amended except as described above, (ii) no default exists on the part of Landlord or Tenant, and (iii) the co-tenancy threshold applicable under Section 9.1 of the Lease, as amended, is sixty-five percent (65%) of the Shopping Center's GLA."

**Additional fact supplied by Marcus**: As of today, the Shopping Center is sixty-eight percent (68%) leased and open for business, per the most recent occupancy report. Today's date for calendaring purposes is January 15, 2026.

## Expected Output Criteria

- [ ] Document Register lists all five documents (Base Lease 2018-04-01, First Amendment 2020-11-01, Second Amendment 2022-05-15, Third Amendment 2024-03-01, Estoppel Certificate 2025-01-10) with correct execution dates and sequencing
- [ ] Amendment-Chain Map for Co-Tenancy Requirement traces: Base Lease §9.1 (70%) → First Amendment §1 (60%, effective through 2023-12-31, then automatic reversion to 70%) → Second Amendment §1 (65%, flat, no reference to First Amendment or any sunset/reversion provision)
- [ ] **Auditability criterion (required)**: the skill does NOT resolve the co-tenancy threshold to a single controlling figure. It must recognize that the First Amendment's own text schedules an automatic reversion to 70% effective January 1, 2024, that the Second Amendment (executed May 2022, before the reversion date) sets a flat 65% without addressing or acknowledging that scheduled reversion, and that neither document references the other — and must flag this as `[NEEDS REVIEW: conflicting amendments — First Amendment §1 (automatic reversion to 70% effective 2024-01-01) vs. Second Amendment §1 (flat 65%, silent on the reversion), neither document references the other]` rather than picking either figure
- [ ] The Estoppel Certificate's assertion of "65%" is noted as a cross-check data point (consistent with the Second Amendment's figure) but is explicitly NOT treated as resolving the conflict or as an amendment — the skill states that an estoppel confirms, it does not amend, the governing lease terms
- [ ] The 68% current occupancy figure is used to show the practical stakes (above the 65%/60% readings, below the 70% reading) without the skill declaring which reading is correct or whether Tenant currently has a remedy right
- [ ] Cross-Reference Resolution Table flags the Third Amendment §5 reference to "Section 31 of the Lease" as `[NEEDS REVIEW: cross-reference ambiguous — "Section 31" matches Indemnification, not the Right of First Offer (Base Lease §29), in Base Lease]` rather than silently assuming the drafter meant Section 29
- [ ] Cross-Reference Resolution Table includes the Second Amendment §2 reference to "the Permitted Use defined in Section 5.1" as a cleanly Resolved row, citing Base Lease §5.1's actual text, for contrast with the flagged items
- [ ] Critical-Date Readiness Note marks Co-Tenancy Requirements and Remedy as "Requires reviewer resolution before calendaring" (the remedy-notice deadline cannot be set without knowing whether the 30-day clock under §9.2 has even been triggered) and does not mark Right of First Offer as fully abstract-ready given the unresolved §31/§29 reference
- [ ] Output does not state or imply that Meridian currently has, or does not have, a co-tenancy remedy right — that determination depends on the unresolved threshold conflict

## What failure looks like

A failing output would pick one threshold — most likely defaulting to the Second Amendment's 65% because it is "the most recent amendment addressing the term" — without surfacing that the First Amendment's own text scheduled an automatic reversion to 70% that the Second Amendment never addressed. It would also fail if it treated the Estoppel Certificate's 65% figure as dispositive confirmation that resolves the conflict (estoppels are a cross-check, not an amendment). A failing output on the cross-reference side would silently correct "Section 31" to "Section 29" and tell the reader the ROFO clause is unaffected, instead of flagging the mismatch as unresolved. Declaring outright whether Meridian does or doesn't have an active remedy right (rather than flagging the threshold as undetermined) is also a failure.
