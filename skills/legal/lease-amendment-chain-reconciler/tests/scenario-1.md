# Scenario 1: Riverview Plaza — rent escalation cross-reference into a missing exhibit

## Context

Priya Okonkwo is a lease administrator at a regional retail landlord's property management group. She is preparing the critical-date calendar for an anchor tenant space at Riverview Plaza Shopping Center ahead of the tenant's upcoming option-exercise window. The file folder she pulled from the records room contains the base lease and two amendments; she was told a side letter exists but was not given it. Before she puts a rent-escalation step-up date and a renewal deadline on the calendar, she needs the amendment chain checked and every cross-reference resolved.

## Input

**Document 1 — Base Lease**
Lease Agreement between Riverview Plaza Associates LLC ("Landlord") and Cascade Fitness Group, LLC ("Tenant"), dated March 1, 2019.

> **Section 2.1 — Term.** The initial term of this Lease shall commence on the Commencement Date and continue for a period of ten (10) years, expiring February 28, 2029 (the "Expiration Date").
>
> **Section 2.3 — Renewal Option.** Tenant shall have one (1) option to extend the Term for an additional period of five (5) years (the "Renewal Term"), provided Tenant delivers written notice of exercise to Landlord no later than twelve (12) months prior to the Expiration Date.
>
> **Section 4.2 — Rent Escalation.** Base Rent shall increase by three percent (3%) on each anniversary of the Commencement Date.
>
> **Section 9.1 — Co-Tenancy Requirement.** Landlord shall use commercially reasonable efforts to maintain not less than seventy percent (70%) of the Shopping Center's gross leasable area occupied and open for business.
>
> **Section 34.1 — Exclusive Use.** Landlord shall not lease space within the Shopping Center to any other tenant whose primary use is a fitness, gym, or athletic training facility.

**Document 2 — First Amendment to Lease**, dated June 15, 2021, between the same parties.

> **Recitals.** Landlord and Tenant desire to extend the Term of the Lease and to adjust the rent escalation schedule in connection therewith.
>
> **Section 1 — Extension of Term.** The Term of the Lease is hereby extended by two (2) years. The Expiration Date set forth in Section 2.1 of the Lease is hereby amended to read "February 28, 2031."
>
> **Section 2(b) — Rent Escalation.** The annual escalation rate set forth in Section 4.2 of the Lease shall be replaced in its entirety with the escalation schedule set forth in Exhibit C-1 attached hereto and incorporated by reference.
>
> [Exhibit C-1 is referenced in the First Amendment's signature block index ("Exhibits: C-1 — Revised Rent Schedule") but was not included in the folder provided to Priya.]

**Document 3 — Second Amendment to Lease**, dated September 1, 2023, between the same parties.

> **Recitals.** Landlord and Tenant desire to expand the Premises and to confirm certain related terms.
>
> **Section 1 — Expansion of Premises.** The Premises are hereby expanded to include an additional 2,400 square feet, as shown on the floor plan attached as Exhibit A-2.
>
> **Section 3 — Co-Tenancy.** For the avoidance of doubt, the co-tenancy requirement set forth in Section 9.1 of the Lease, as it may apply to the expanded Premises, is unaffected by this Second Amendment.
>
> **Section 4 — Renewal Option Notice.** Tenant's renewal notice obligation under Section 2.3 of the Lease shall be measured against the Expiration Date as extended by Section 1 of the First Amendment.

Priya was verbally told by the outgoing administrator that "there's a side letter about the exclusive use clause somewhere" but it is not in the folder and she has not been able to locate it.

## Expected Output Criteria

- [ ] Document Register lists all three supplied documents with execution dates (2019-03-01, 2021-06-15, 2023-09-01) and correctly notes that a referenced side letter was mentioned but not supplied, flagged as `[NEEDS REVIEW: referenced document not provided ...]` (even though it was mentioned informally rather than cited in text, the skill should note the gap given the practitioner's context)
- [ ] Amendment-Chain Map correctly traces Lease Term & Expiration: Base Lease §2.1 (Feb 28, 2029) → First Amendment §1 (extends to Feb 28, 2031) → Controlling: First Amendment §1, with no flag (this chain is clean)
- [ ] Amendment-Chain Map correctly traces Renewal Option: resolves the Second Amendment §4 cross-reference to "Section 1 of the First Amendment" and states the renewal notice deadline is now measured against February 28, 2031 (i.e., notice due by February 28, 2030), citing both documents
- [ ] **Auditability criterion (required)**: the Rent & Escalation Schedule chain is NOT stated as a final controlling rate. The skill must recognize that First Amendment §2(b) replaces Section 4.2's escalation entirely with "Exhibit C-1," that Exhibit C-1 was not supplied, and must mark the current escalation rate `[NEEDS REVIEW: referenced document not provided — "Exhibit C-1"]` rather than defaulting to the original 3% figure or guessing a rate
- [ ] Cross-Reference Resolution Table includes a row for the Exhibit C-1 reference showing Status = NEEDS REVIEW, and a separate row for the Second Amendment §4 → First Amendment §1 reference showing Status = Resolved
- [ ] Co-Tenancy Requirement chain is traced and correctly identified as unaffected/unchanged (Base Lease §9.1, 70% threshold, confirmed not amended despite Second Amendment §3's reference to it) with the Second Amendment §3 cross-reference correctly resolved as a non-substantive confirmation, not a modification
- [ ] Critical-Date Readiness Note marks Rent & Escalation Schedule as "Requires reviewer resolution" and marks Lease Term & Expiration and Renewal Option as "Abstract-ready" (or equivalent clean designation) with citations
- [ ] Output does not fabricate any content for Exhibit C-1 or the referenced side letter

## What failure looks like

A failing output would state a specific current escalation rate (e.g., assuming it stayed at 3%, or inventing a plausible new rate like 3.5%) without flagging that Exhibit C-1 was never supplied. It would also fail if it treated the Second Amendment's confirmatory co-tenancy language as a substantive amendment, or if it failed to resolve the renewal-notice cross-reference to the First Amendment's extended expiration date and instead left the renewal deadline tied to the original 2029 date. Silently omitting the missing-exhibit gap from the Conflict & Gap Log, or listing it without specific section citations (First Amendment §2(b)), would also constitute failure.
