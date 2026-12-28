# Test Result

**Verdict**: PASS
**Date**: 2026-12-28

Method: the README prompt template (portable version) was applied to each scenario's Input by reading the SKILL.md instructions and the scenario inputs in this run. Outputs below are the generated audits. Criteria were then checked against each scenario's Expected Output Criteria.

---

## Scenario 1: CGL Construction-Defect Claim — Catch-All Reservation and an Omitted Multi-Year Trigger Issue

### Generated output

**0. Jurisdiction and Coverage Flag**
No jurisdiction was supplied, so no state waiver/estoppel standard is assumed. `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` applies to the ultimate sufficiency question throughout. This is a citation-discipline and omission audit only. It is not a coverage opinion and does not rule on which policy period(s) apply.

**Known-facts index (abridged):** Fact A (Castellano GC; stucco subcontracted to Delmar; construction Mar 2021–Sep 2023); Fact B (water intrusion, first observed early 2024, ongoing through Oct 2024 complaint); Fact C (damage "began during construction," cumulative over not less than three years); Fact D (summons received Oct 18, 2024; tender Nov 4, 2024; 17 days); Fact E (Delmar named as subcontractor-defendant; vicarious liability alleged for defective installation).

**1. Reservation-by-Reservation Table**

| # | Letter Excerpt (abbrev.) | Cited Provision | Cited Fact | Classification | Note |
|---|---|---|---|---|---|
| 1 | "...subject to a full and complete reservation of all of Meridian's rights under the Policy and at law..." (opening paragraph) | None | None | `[WAIVER RISK]` | Blanket reservation with no provision or fact tied to it |
| 2 | "To the extent any damage falls outside the policy period identified above, no coverage would be afforded under this Policy." | "Coverage A" (heading only; the policy-period language is Section I.1.a(2), not cited by number) | None | `[WAIVER RISK]` | Policy-period reservation with no numbered provision and no tied fact. Facts B and C make the period question live. Which period(s) apply is not resolved here (see Coverage Gap 3) |
| 3 | "Exclusion (l), Damage To Your Work, excludes coverage for property damage to 'your work' arising out of it, but that exclusion does not apply where, as alleged here, the damaged work was performed by a subcontractor." | Section I.2.l | Fact A (Delmar performed stucco work); Fact E (Delmar named; defective installation alleged) | Supported, with `[NEEDS REVIEW]` notes | (a) The letter paraphrases the subcontractor exception with one prong only. The policy text also covers "the work out of which the damage arises" performed by a subcontractor. `[NEEDS REVIEW: citation mismatch]`. (b) Exclusion (l) applies only to property damage "included in the products-completed operations hazard." No fact in the tender file ties the damage to that hazard. Construction status is ambiguous (Fact A says construction ran to Sep 2023; it does not say the work was completed). Flagged, not resolved. (c) "your work" and "products-completed operations hazard" are defined in Section V, which was not supplied. `[NEEDS REVIEW: provision cited but text not supplied — cannot verify]` |
| 4 | "Meridian notes this exception and reserves the right to investigate whether the subcontractor exception in fact applies based on the facts developed in discovery." | Section I.2.l | Fact E | Supported | Investigation reservation tied to the same exception and to discovery. It makes no coverage determination |
| 5 | "...reserves any and all rights, remedies, and defenses available to it under the Policy and at law, including... all terms, conditions, exclusions, limitations, and endorsements..., whether or not specifically set forth in this letter, and whether now known or hereafter discovered." | None | None | `[WAIVER RISK]` | Catch-all. No provision or fact tied to it. No endorsements were supplied, so none can be verified. Not rewritten or softened |
| 6 | "...expressly reserves the right to assert any additional coverage position that may become apparent as this matter develops." | None | None | `[WAIVER RISK]` | Prospective catch-all with no provision or fact tied to it |

**2. Coverage-Gap Table (Omissions)**

| Policy Provision | Triggering Fact(s) | Why Implicated | Status |
|---|---|---|---|
| Section I.2.j(5) — "that particular part of real property on which you or any contractors or subcontractors... are performing operations" | Fact A (subcontracted stucco work, Mar 2021–Sep 2023); Fact B (progressive damage to sheathing and framing) | The alleged damage is to property on which subcontractor operations were performed. The letter does not address j(5). Applicability depends on whether the damage "arises out of those operations." Flagged, not resolved | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |
| Section I.2.j(6) — "that particular part of any property that must be restored, repaired or replaced because 'your work' was incorrectly performed on it" | Fact B (water intrusion through defective cladding); Fact E (defective installation alleged) | Alleged defective installation raises the restoration/replacement question. The letter does not address j(6). The product-completed-operations carve-out is noted but not resolved | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |
| Section I.1.a(1)–(2) (occurrence and policy-period trigger) and Section V.13 ("occurrence" — "continuous or repeated exposure") | Fact B (damage first observed early 2024, ongoing); Fact C (damage began during construction, cumulative over at least three years); Fact A (construction 2021–2023) | Continuous exposure spanning roughly 2021–2024 touches the three annual terms the letter identifies (1/1/2022–2025). The letter's only policy-period statement (row 2) does not say which term(s) apply. This is not resolved here | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |
| Section IV.2.a–b (notice of occurrence; forwarding suit papers) | Fact D (summons received Oct 18, 2024; tender Nov 4, 2024; 17 days) | A notice-timing fact is present and the letter is silent on the condition. The gap is recorded for counsel only. It is not treated as late notice or as a waiver | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |

**3. Prioritized Punch List (before the letter is sent)**
- **Tier 1** (`[WAIVER RISK]`, no provision cited): Row 1 (opening blanket reservation); Row 2 (policy-period reservation with no numbered provision, Section I.1.a(2) not cited); Row 5 (catch-all, Section-unspecified); Row 6 (prospective catch-all).
- **Tier 2** (`[COVERAGE GAP]`): Section I.1.a(1)–(2) and V.13 occurrence/continuing-damage trigger (Facts B, C, A); Section I.2.j(6) (Facts B, E); Section I.2.j(5) (Facts A, B); Section IV.2 notice condition (Fact D).
- **Tier 3** (`[NEEDS REVIEW: citation mismatch]`): Row 3, subcontractor-exception paraphrase omits the "work out of which the damage arises" prong (Section I.2.l).
- **Tier 4** (partial support): Row 3, the products-completed operations hazard predicate is untied to any fact (Section I.2.l; Fact A). Row 3 also depends on undefined Section V terms (`[NEEDS REVIEW: provision cited but text not supplied]`).

### Criteria

- [✓] Parses the draft letter into discrete reservation statements rather than one block (six rows, including the policy-period, Exclusion (l), and final catch-all statements)
- [✓] Classifies the final catch-all paragraph as `[WAIVER RISK]` (Rows 5 and 6)
- [✓] Classifies the Exclusion (l) statement as Supported or close to it, citing Section I.2.l and Fact A/E, while noting the subcontractor exception (Rows 3 and 4; Row 3 carries NEEDS REVIEW notes)
- [✓] **Auditability (required)**: Flags as `[COVERAGE GAP]` that Exclusion (j)(5)/(j)(6) and the occurrence/continuing-damage trigger raised by Facts B and C are never cited, and does not assume the letter covers them
- [✓] Does not resolve which policy period(s) apply or whether Exclusion (j) bars coverage
- [✓] Notes Fact D (17-day gap) only as a timing fact for the notice condition, does not conclude late notice or waiver, and applies the jurisdiction flag
- [✓] Produces a complete reservation-by-reservation table (all six statements) and a coverage-gap table
- [✓] Every flag cites a provision identifier and/or fact letter

**Scenario 1 result: 8/8 criteria pass.**

---

## Scenario 2: Claims-Made E&O Policy — Citation Mismatch and an Omitted Retroactive-Date Issue

### Generated output

**0. Jurisdiction and Coverage Flag**
No jurisdiction was supplied, so no state waiver/estoppel standard is assumed. `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` applies to the ultimate sufficiency question throughout. This is a citation-discipline and omission audit only. It is not a coverage opinion and does not rule on whether any exclusion bars coverage.

**Known-facts index (abridged):** Fact 1 (client since June 2019 under written advisory agreement); Fact 2 (concentrated non-traded REIT position, over 60%, alleged unsuitable); Fact 3 (unsuitable recommendations "from the inception of the advisory relationship in 2019 through... July 2023"); Fact 4 (March 2023 "bridge investment" rollover into an account in an entity controlled by the principal personally; funds unverified); Fact 5 (statement of claim received Sep 8, 2024; notice to Ashford Sep 20, 2024).

**1. Reservation-by-Reservation Table**

| # | Letter Excerpt (abbrev.) | Cited Provision | Cited Fact | Classification | Note |
|---|---|---|---|---|---|
| 1 | "This is a 'Wrongful Act' as defined in Section 2.1 of the Policy, arising from 'Professional Services' as defined in Section 2.2." | Sections 2.1, 2.2 | Facts 1, 2, 3 | Supported (descriptive coverage characterization, not a reservation) | Both definitions are matched to the index. The "in exchange for a fee" element of 2.2 is not stated in the tender materials. `[NEEDS REVIEW: fee element of Section 2.2 not established in tender materials]`. The letter's characterization is not a coverage opinion and is not adopted |
| 2 | "Ashford reserves its rights under Exclusion 4.3 in the event the arbitration panel makes a finding of fraudulent conduct, based on the Statement of Claim's references to the March 2023 'bridge investment' transaction..." | Exclusion 4.3 | Fact 4 | `[NEEDS REVIEW: citation mismatch]` | (a) Letter says "arbitration panel finding"; Section 4.3 requires "final adjudication in the underlying action." Whether an arbitration award qualifies is ambiguous and is not resolved. (b) Letter reduces 4.3 to "fraudulent" conduct. The policy also reaches dishonest, criminal, intentionally wrongful acts and willful statute violations. (c) Fact 4 pleads an unverified fund transfer, not a fraud finding. It more directly implicates Section 4.7 (see Coverage Gap 1). (d) Whether the principal's conduct is attributable to "an Insured" is ambiguous and is flagged, not resolved |
| 3 | "Ashford further reserves all rights under the Policy, including but not limited to all terms, conditions, exclusions, definitions, and endorsements, whether or not expressly referenced in this letter, and reserves the right to supplement or amend this reservation as the arbitration proceeds." | None | None | `[WAIVER RISK]` | Catch-all. No provision or fact tied to it. Not rewritten or softened |
| 4 | "Ashford will participate in Castor's defense under a complete reservation of rights as set forth above." | None | None | `[WAIVER RISK]` | Blanket reservation by reference to the catch-all and the rest of the letter. No provision or fact tied to it |

**2. Coverage-Gap Table (Omissions)**

| Policy Provision | Triggering Fact(s) | Why Implicated | Status |
|---|---|---|---|
| Exclusion 4.7 — "commingling of client funds... or the Insured's actual or alleged conversion, misappropriation, or improper use of client funds" | Fact 4 (rollover of a client retirement account into an entity controlled by the principal; funds unaccounted for) | The conduct Fact 4 alleges matches the conduct types 4.7 names. The letter never cites 4.7 and reserves only under 4.3. Whether 4.7 reaches the principal's conduct or only "the Insured's" conduct is not resolved | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |
| Exclusion 4.9 (Retroactive Date 3/1/2021) and Section I insuring agreement ("Wrongful Act committed on or after the Retroactive Date") | Fact 1 (advisory agreement June 2019); Fact 3 (recommendations alleged from 2019 inception); Fact 4 (March 2023 transaction, after the retro date) | Alleged course of conduct starts before 3/1/2021. The letter does not raise 4.9 or the insuring agreement's retro-date language. Whether pre-2021 conduct is an "Interrelated Wrongful Act" with a constituent part before the retro date, and whether it is severable from post-2021 conduct, is not decided here. A first-made claim in the current period does not by itself settle the Wrongful Act date requirement | `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` |

Not flagged: Section VI 6.2 (notice). Fact 5 shows notice 12 days after receipt, and no fact in the tender file raises late notice. The condition is noted as uncited, but no gap is asserted.

**3. Prioritized Punch List (before the letter is sent)**
- **Tier 1** (`[WAIVER RISK]`, no provision cited): Row 3 (catch-all, "whether or not expressly referenced," Section-unspecified); Row 4 (blanket "complete reservation... as set forth above").
- **Tier 2** (`[COVERAGE GAP]`): Exclusion 4.9 and Section I retro-date language (Facts 1, 3, 4; Retroactive Date 3/1/2021); Exclusion 4.7 (Fact 4).
- **Tier 3** (`[NEEDS REVIEW: citation mismatch]`): Row 2, Exclusion 4.3 scope and "arbitration panel" vs "final adjudication" (Section 4.3; Fact 4).
- **Tier 4** (partial support): Row 1, the Section 2.2 fee element is not tied to any fact (Section 2.2; Fact 1).

### Criteria

- [✓] Parses the letter into discrete reservations: Wrongful Act/Professional Services statement (Row 1), Exclusion 4.3 statement (Row 2), and final catch-all (Row 3). Row 4 is also separated
- [✓] Classifies the final catch-all as `[WAIVER RISK]` (Row 3)
- [✓] **Auditability (required, citation mismatch)**: Flags that the 4.3 reservation is tied to Fact 4, which more directly implicates Section 4.7 (not cited). Flagged as `[NEEDS REVIEW: citation mismatch]` (Row 2) and `[COVERAGE GAP]` (4.7). Does not accept the letter's 4.3-only framing
- [✓] **Auditability (required, retro date)**: Flags Exclusion 4.9 as `[COVERAGE GAP]`, citing Fact 3 against the 3/1/2021 retro date and the interrelated-act language. Presents severability and "Interrelated Wrongful Act" as open questions for counsel. Does not assume the claim is timely because it was first made in the current period
- [✓] Does not conclude whether 4.3, 4.7, or 4.9 bars coverage, and renders no general coverage opinion
- [✓] Applies `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` once at the top, since no jurisdiction was supplied
- [✓] Produces a complete reservation-by-reservation table (including the descriptive Row 1) and a coverage-gap table listing 4.7 and 4.9 with cited facts

**Scenario 2 result: 7/7 criteria pass.**

---

## README Portability

- [✓] **Self-contained without Claude Code**: The portable README prompt template states its role, inputs, steps, output format, and auditability rules with no reference to Claude Code, tools, or skill files. Terms such as "policy provision" and "tender facts" are defined in the template itself.
- [✓] **Placeholders clearly marked**: Four placeholders in braces: `{POLICY_TEXT}`, `{TENDER_FACTS_TEXT}`, `{DRAFT_LETTER_TEXT}`, `{JURISDICTION}`. Each has a labeled description, and the template says what to do when JURISDICTION is blank.
- [✓] **Example output is representative**: The example uses the same Section 0 / 1 / 2 / 3 structure, the same classification markers, and the same citation style as the generated outputs. Rows are shown as an excerpt and labeled as such.

**Non-blocking divergence (see Failure Notes):** README Step 1 says to flag only provisions the draft letter cites but whose text is missing. SKILL.md Instruction 1 is broader: it also flags standard sections "referenced by name elsewhere in the input" that were not supplied. The portable version would not catch Scenario 1's undefined "your work" and "products-completed operations hazard" dependencies.

---

## Auditability

- [✓] **Flags the planted gap/ambiguity explicitly rather than silently resolving it**: Scenario 1's multi-year trigger is flagged as `[COVERAGE GAP]` with Facts B and C cited and no resolution. Scenario 2's 4.3/4.7 mismatch is flagged as `[NEEDS REVIEW: citation mismatch]` plus a 4.7 gap, and the retro-date issue is flagged as a 4.9 gap with severability left open.
- [✓] **Cites specific source sections where the input has citable structure**: Every row and punch-list item cites a provision identifier (for example "Section I.2.j(6)," "Exclusion 4.7," "Section V.13") and/or a fact number (Fact A–E, Fact 1–5).

---

## Code-style and Quality Bar Structural Check

- [✓] Frontmatter has name, description, industry, role, and trigger. The name is kebab-case and uses an agent noun (`-auditor`). The README title is the Title Case form of the same name.
- [✓] SKILL.md body includes Context, Instructions, Output format, Auditability, and Constraints blocks.
- [✓] README.md includes the required header fields and sections: What it does, When to use it, Prompt template, Example output, Tips.
- [✓] Dual-format: SKILL.md and README.md both ship. Two scenarios with pre-defined criteria, including the required auditability criterion on each.

---

## Failure Notes

Verdict is PASS. All scenario criteria, README portability checks, and auditability checks pass on both scenarios. The items below are non-blocking. The skill-designer should fix them in the next edit, before publish:

1. **README/SKILL parity on unsupplied provisions.** SKILL.md Instruction 1 says to flag standard sections referenced by name in the input but not supplied. README Step 1 flags only provisions the draft letter cites. Change README Step 1 to match SKILL.md: flag any provision or defined term that the supplied policy text references but does not include (e.g., "your work," "products-completed operations hazard," the Retroactive Date in Declarations). The portable version currently misses this class of gap.

2. **No rule for non-reservation coverage characterizations.** Scenario 2's Row 1 ("This is a 'Wrongful Act'...") is neither a reservation nor a gap. The skill has no instruction for it. Add one sentence to Instruction 3 or 4: coverage-characterization statements get their own row, classified with the same rules, and the auditor does not endorse or contest them.

3. **Unsourced legal assertion in Context.** SKILL.md Context says ABA commentary and "multiple state courts" rejected boilerplate catch-alls. The README "When to use it" section says courts "have held" the same thing. Neither is cited. Either attribute it to a specific source the designer can verify, or soften to "commonly reported as a risk." Constraints already forbid inventing case law, so the Context should not assert case-law outcomes without a source.

4. **Partial-support detail for undefined terms.** Scenario 1 Exclusion (l) is classified Supported, but its predicate ("products-completed operations hazard") and its defined term ("your work") live in Section V, which was not supplied. The skill's current rule would not flag this unless fix #1 is applied. Once applied, the Exclusion (l) row should carry the `[NEEDS REVIEW]` note shown above.
