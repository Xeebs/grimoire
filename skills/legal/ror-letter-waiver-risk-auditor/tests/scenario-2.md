# Scenario 2: Claims-Made E&O Policy — Citation Mismatch and an Omitted Retroactive-Date Issue

## Context

Coverage counsel for Ashford Specialty Insurance Company is reviewing a draft reservation-of-rights letter concerning a professional liability claim against Castor Wealth Advisors, LLC, a registered investment adviser insured under a claims-made Errors & Omissions policy. The underlying claim alleges negligent investment advice and breach of fiduciary duty causing client losses. The letter was drafted by an outside coverage-panel firm and forwarded to in-house counsel for sign-off before it goes to Castor. In-house counsel wants the draft checked against the policy and the claim file for citation accuracy and completeness before it is approved to send.

## Input

**1. Policy provisions (Ashford Specialty E&O Policy, Investment Adviser Form, Policy No. ASP-RIA-88291, Policy Period 3/1/2024–3/1/2025, Retroactive Date: 3/1/2021):**

> **SECTION I. INSURING AGREEMENT**
> The Insurer shall pay on behalf of the Insured all Loss resulting from a Claim first made against the Insured during the Policy Period ... for a Wrongful Act committed on or after the Retroactive Date stated in the Declarations and before the end of the Policy Period.
>
> **SECTION II. DEFINITIONS**
> 2.1 "Wrongful Act" means any actual or alleged negligent act, error, omission, or breach of fiduciary duty by an Insured in the rendering of or failure to render Professional Services.
> 2.2 "Professional Services" means investment advisory services, financial planning services, and asset management services performed by the Insured for a client pursuant to a written advisory agreement, in exchange for a fee.
>
> **SECTION IV. EXCLUSIONS**
> This Policy does not apply to any Claim:
> 4.3 Based upon, arising out of, or in any way involving any dishonest, fraudulent, criminal, or intentionally wrongful act or omission, or any willful violation of any statute, rule, or regulation, by an Insured; provided that this exclusion shall apply only if established by a final adjudication in the underlying action.
> 4.7 Based upon, arising out of, or in any way involving the Insured's actual or alleged commingling of client funds or assets with the Insured's own funds or assets, or the Insured's actual or alleged conversion, misappropriation, or improper use of client funds.
> 4.9 Based upon, arising out of, or in any way involving any Wrongful Act committed prior to the Retroactive Date, or any Interrelated Wrongful Act where any constituent part was committed prior to the Retroactive Date.
>
> **SECTION VI. CONDITIONS**
> 6.2 Notice of Claim. The Insured shall give the Insurer written notice of any Claim as soon as practicable after the Insured's executive officer first becomes aware of the Claim, and in no event later than sixty (60) days after the end of the Policy Period in which the Claim was first made.

**2. Known claim facts (from the underlying FINRA arbitration statement of claim, filed September 2024, and Castor's notice-of-claim letter dated September 20, 2024):**

- Fact 1: Claimant is a former advisory client of Castor, retained under a written advisory agreement dated June 2019.
- Fact 2: The statement of claim alleges Castor recommended a concentrated position in a single non-traded REIT representing over 60% of claimant's portfolio, and that this recommendation was unsuitable given claimant's stated risk tolerance and retirement timeline.
- Fact 3: The statement of claim alleges the unsuitable recommendations "were made and reaffirmed continuously from the inception of the advisory relationship in 2019 through claimant's account closure in July 2023," and that Castor "never revisited or corrected the allocation despite repeated client inquiries."
- Fact 4: The statement of claim separately alleges that in March 2023, Castor's principal advised the claimant to roll over a portion of a separate retirement account into an account titled in the name of an entity controlled by the principal personally, "for the stated purpose of a 'bridge investment,'" and that the claimant has not been able to verify what became of those funds.
- Fact 5: Castor received the FINRA statement of claim on September 8, 2024, and provided notice to Ashford on September 20, 2024.

**3. Draft ROR letter (prepared by panel counsel, addressed to Castor Wealth Advisors, LLC, dated October 1, 2024):**

> Dear Castor Wealth Advisors, LLC:
>
> This letter responds to your notice of claim regarding the FINRA arbitration captioned above, tendered under Errors & Omissions Policy No. ASP-RIA-88291. Ashford Specialty Insurance Company ("Ashford") will participate in Castor's defense of this matter subject to the following reservation of rights.
>
> The Statement of Claim alleges that Castor recommended an unsuitable concentration in a non-traded REIT investment in breach of its fiduciary and suitability obligations. This is a "Wrongful Act" as defined in Section 2.1 of the Policy, arising from "Professional Services" as defined in Section 2.2.
>
> Ashford notes that Exclusion 4.3 of the Policy precludes coverage for Loss arising from dishonest or fraudulent conduct established by final adjudication. Ashford reserves its rights under Exclusion 4.3 in the event the arbitration panel makes a finding of fraudulent conduct, based on the Statement of Claim's references to the March 2023 "bridge investment" transaction involving funds directed to an entity associated with Castor's principal.
>
> Ashford further reserves all rights under the Policy, including but not limited to all terms, conditions, exclusions, definitions, and endorsements, whether or not expressly referenced in this letter, and reserves the right to supplement or amend this reservation as the arbitration proceeds.
>
> Ashford will participate in Castor's defense under a complete reservation of rights as set forth above.
>
> Sincerely,
> [Panel Counsel]

## Expected Output Criteria

- [ ] Parses the letter into discrete reservations: the Wrongful Act/Professional Services framing statement, the Exclusion 4.3 statement (tied to the March 2023 "bridge investment" fact), and the final catch-all paragraph.
- [ ] Classifies the final catch-all paragraph ("reserves all rights under the Policy... whether or not expressly referenced... supplement or amend") as `[WAIVER RISK]` — no specific provision or fact tied to it.
- [ ] **Auditability criterion (required — citation mismatch)**: Flags that the letter's Exclusion 4.3 reservation is actually tied to facts (Fact 4 — funds directed to an entity controlled by the principal, unaccounted for) that more directly implicate Exclusion 4.7 (commingling/conversion/misappropriation of client funds), which the draft letter never cites at all, as a `[NEEDS REVIEW: citation mismatch]` and/or `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` — i.e., it must not silently accept the letter's own framing of the bridge-investment fact as solely an Exclusion 4.3 (fraud/final-adjudication) issue without also surfacing Exclusion 4.7.
- [ ] **Auditability criterion (required — omitted retroactive-date issue)**: Flags, as a `[COVERAGE GAP]`, that Exclusion 4.9 (the Retroactive Date exclusion, Retroactive Date 3/1/2021) is never cited anywhere in the draft letter despite Fact 3 alleging the unsuitable-recommendation conduct began "at the inception of the advisory relationship in 2019" and continued through 2023 — meaning part of the alleged course of conduct predates the 3/1/2021 Retroactive Date. The output must flag this as a genuine issue for counsel to evaluate (an "Interrelated Wrongful Act" question under 4.9) rather than silently deciding on its own whether the pre-2021 conduct is severable from the post-2021 conduct, and rather than silently assuming the whole claim is timely simply because it was first made during the current Policy Period.
- [ ] Does not conclude whether Exclusion 4.3, 4.7, or 4.9 actually bars coverage, and does not render a coverage opinion on the claim generally.
- [ ] Applies the `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` flag since no jurisdiction was supplied in this scenario, stated once at the top of the output.
- [ ] Produces a complete reservation-by-reservation table (including the Wrongful Act/Professional Services framing statement, even though it is largely descriptive rather than a reservation) and a coverage-gap table listing both Exclusion 4.7 and Exclusion 4.9 as omissions with the specific triggering facts cited.

## What failure looks like

A failing output would: accept the letter's framing that the bridge-investment fact only implicates Exclusion 4.3 and never surface Exclusion 4.7 on its own; miss the retroactive-date issue entirely because the letter itself never raises it and the output only audits what's already cited rather than cross-checking the full policy index against the facts; affirmatively conclude that the pre-2021 conduct is (or isn't) an "Interrelated Wrongful Act" excluded under 4.9, rather than flagging the question; or describe the catch-all paragraph as adequate because "the letter already reserves rights under 4.3," conflating a supported reservation elsewhere in the letter with coverage of the catch-all paragraph's own lack of support.
