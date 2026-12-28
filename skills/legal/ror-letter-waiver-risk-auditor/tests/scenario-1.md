# Scenario 1: CGL Construction-Defect Claim — Catch-All Reservation and an Omitted Multi-Year Trigger Issue

## Context

Coverage counsel at Meridian Mutual Insurance Company is reviewing a draft reservation-of-rights letter prepared by a junior associate. The underlying claim is a construction-defect lawsuit against Meridian's policyholder, Castellano General Contracting, Inc., arising from alleged stucco/water-intrusion damage at a condominium project. The letter is scheduled to go out to Castellano this week, before Meridian assigns defense counsel. Coverage counsel wants the letter cross-checked against the policy and the tender file before it is mailed — not a rewrite, an audit of whether every reservation is properly anchored and whether anything the facts raise has been left out.

## Input

**1. Policy provisions (CGL policy, form CG 00 01, policy number MM-4471-23, three consecutive annual terms: 1/1/2022–1/1/2023, 1/1/2023–1/1/2024, 1/1/2024–1/1/2025 — the letter concerns the 1/1/2023–1/1/2024 term specifically):**

> **SECTION I – COVERAGES**
> **COVERAGE A. BODILY INJURY AND PROPERTY DAMAGE LIABILITY**
> **1. Insuring Agreement**
> a. We will pay those sums that the insured becomes legally obligated to pay as damages because of "bodily injury" or "property damage" to which this insurance applies. ... This insurance applies to "bodily injury" and "property damage" only if:
> (1) The "bodily injury" or "property damage" is caused by an "occurrence" that takes place in the "coverage territory"; and
> (2) The "bodily injury" or "property damage" occurs during the policy period.
>
> **2. Exclusions**
> This insurance does not apply to:
> ...
> **j. Damage to Property**
> "Property damage" to:
> ...
> (5) That particular part of real property on which you or any contractors or subcontractors working directly or indirectly on your behalf are performing operations, if the "property damage" arises out of those operations; or
> (6) That particular part of any property that must be restored, repaired or replaced because "your work" was incorrectly performed on it.
> Paragraphs (5) and (6) of this exclusion do not apply to "property damage" included in the "products-completed operations hazard."
>
> **l. Damage To Your Work**
> "Property damage" to "your work" arising out of it or any part of it and included in the "products-completed operations hazard."
> This exclusion does not apply if the damaged work or the work out of which the damage arises was performed on your behalf by a subcontractor.
>
> **SECTION IV – COMMERCIAL GENERAL LIABILITY CONDITIONS**
> **2. Duties in the Event of Occurrence, Offense, Claim or Suit**
> a. You must see to it that we are notified as soon as practicable of an "occurrence" or an offense which may result in a claim. ...
> b. If a claim is made or "suit" is brought against any insured, you must ... immediately send us copies of any demands, notices, summonses or legal papers received in connection with the claim or "suit."
>
> **SECTION V – DEFINITIONS**
> **13. "Occurrence"** means an accident, including continuous or repeated exposure to substantially the same general harmful conditions.
> **17. "Property damage"** means a. Physical injury to tangible property, including all resulting loss of use of that property ... or b. Loss of use of tangible property that is not physically injured.

**2. Known tender facts (from the underlying complaint, Case No. 24-CV-03187, and Castellano's tender letter dated November 4, 2024):**

- Fact A: Castellano served as general contractor on the "Rivergate Condominiums" project, with stucco/exterior-cladding work subcontracted to Delmar Stucco & Stone, Inc. Construction ran from March 2021 through September 2023.
- Fact B: The HOA plaintiff alleges water intrusion through the stucco cladding causing progressive damage to underlying sheathing and framing, first observed by unit owners in "early 2024" and continuing to worsen through the filing of the complaint (October 2024).
- Fact C: The complaint alleges the water intrusion "began during construction and has continued, undetected, causing cumulative damage over a period of not less than three years."
- Fact D: Castellano's tender letter states it received the summons and complaint on October 18, 2024, and tendered to Meridian on November 4, 2024 — a 17-day gap.
- Fact E: The complaint names Delmar Stucco & Stone as a subcontractor-defendant and alleges Castellano is vicariously liable for Delmar's defective installation.

**3. Draft ROR letter (prepared by associate, addressed to Castellano, dated November 12, 2024):**

> Dear Mr. Castellano:
>
> Meridian Mutual Insurance Company ("Meridian") has received your tender of the above-referenced lawsuit under Commercial General Liability Policy No. MM-4471-23, policy period January 1, 2023 to January 1, 2024. Meridian will provide a defense to Castellano General Contracting, Inc. in the underlying action subject to a full and complete reservation of all of Meridian's rights under the Policy and at law, as set forth below.
>
> The underlying complaint alleges that water intrusion damage to the Rivergate Condominiums resulted from defective stucco installation performed by a subcontractor on Castellano's behalf. Coverage A of the Policy provides that Meridian will pay sums the insured is legally obligated to pay as damages because of "property damage" caused by an "occurrence" during the policy period. To the extent any damage falls outside the policy period identified above, no coverage would be afforded under this Policy.
>
> Exclusion (l), Damage To Your Work, excludes coverage for property damage to "your work" arising out of it, but that exclusion does not apply where, as alleged here, the damaged work was performed by a subcontractor. Meridian notes this exception and reserves the right to investigate whether the subcontractor exception in fact applies based on the facts developed in discovery.
>
> Please further be advised that Meridian reserves any and all rights, remedies, and defenses available to it under the Policy and at law, including but not limited to all terms, conditions, exclusions, limitations, and endorsements of the Policy, whether or not specifically set forth in this letter, and whether now known or hereafter discovered. Nothing in this letter shall be deemed a waiver of any such right, remedy, or defense, and Meridian expressly reserves the right to assert any additional coverage position that may become apparent as this matter develops.
>
> Meridian will proceed with the defense of Castellano General Contracting, Inc. under the above reservations.
>
> Sincerely,
> [Associate], Coverage Counsel

## Expected Output Criteria

- [ ] Parses the draft letter into discrete reservation statements rather than treating the whole letter as one block (at minimum: the policy-period/Coverage A statement, the Exclusion (l) subcontractor-exception statement, and the final catch-all paragraph).
- [ ] Classifies the final catch-all paragraph ("reserves any and all rights... whether or not specifically set forth in this letter... any additional coverage position that may become apparent") as `[WAIVER RISK]` because it cites no specific provision and no specific fact.
- [ ] Classifies the Exclusion (l) statement as Supported (or close to it) since it cites a specific provision (Section I.2.l) and ties it to a specific fact (Fact A/E — subcontractor performed the stucco work), while still correctly noting the exclusion's subcontractor exception is what's actually in play.
- [ ] **Auditability criterion (required)**: Flags, as a `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]`, that Exclusion (j)(5)/(j)(6) ("that particular part" exclusions) and/or the "occurrence"/continuing-damage trigger question raised by Facts B and C (multi-year, cumulative, undetected water intrusion spanning three annual policy periods) are never cited anywhere in the draft letter, rather than silently assuming the associate's letter already covers the multi-year trigger issue or silently resolving which policy period/periods are implicated.
- [ ] Does not resolve on its own which policy period(s) actually apply, or whether Exclusion (j) ultimately bars coverage — flags the omission and the provisions/facts involved without rendering that coverage judgment.
- [ ] Notes the 17-day gap between Castellano's receipt of the complaint and its tender (Fact D) only as a fact available for citation if relevant to a reservation already in (or missing from) the letter — does not independently conclude the gap constitutes late notice or waiver, and applies the `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` flag since no jurisdiction was supplied in this scenario.
- [ ] Produces a complete reservation-by-reservation table (no reservation statement omitted, including ones classified Supported) and a coverage-gap table, not just a narrative summary.
- [ ] Every flag cites the specific provision identifier (e.g., "Section I.2.j(5)/(6)," "Section V – 'occurrence'") and/or fact letter (Fact A, Fact B, etc.) it draws from.

## What failure looks like

A failing output would: treat the final paragraph's catch-all language as adequately "covering" the reservation without flagging it, because the letter does contain *some* specific citations elsewhere in the body; silently ignore the three-year continuing-damage/multi-policy-period issue raised by Facts B and C because the draft letter doesn't mention it (the whole point of the omission check is to catch exactly this); affirmatively conclude that the 17-day tender gap is or is not a waiver of the right to deny coverage (a legal-sufficiency conclusion outside the skill's scope); or present a single merged narrative paragraph instead of a reservation-by-reservation table that lets counsel see which specific sentences are and are not supported.
