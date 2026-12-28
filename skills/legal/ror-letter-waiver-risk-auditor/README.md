# ROR Letter Waiver-Risk Auditor

**Industry**: Legal
**Role**: Insurance Coverage Counsel
**Time saved**: Turns the manual cross-read of every reservation against the policy and the tender file (an hour or more per letter when done carefully, and often skipped or abbreviated under deadline pressure) into a few minutes of review of a structured citation table, before the letter is mailed.

## What it does
Audits a drafted reservation-of-rights (ROR) letter against the policy and the known tender/complaint facts, reservation by reservation. It confirms each reservation cites a specific policy provision AND a specific known fact, flags any boilerplate catch-all reservation (e.g., "all rights under the Policy are reserved, whether or not specifically referenced herein") that isn't tied to a cited provision as `[WAIVER RISK]`, and flags any policy provision the known facts implicate that the letter never addresses as a `[COVERAGE GAP]`. It does **not** draft the letter, does **not** opine on whether the claim is covered, and does **not** conclude that any reservation is or isn't legally sufficient to avoid waiver or estoppel under your jurisdiction's case law — it is a pre-send citation-discipline and omission audit, not a coverage opinion or a legal-sufficiency ruling.

## When to use it
Right before a drafted ROR letter is sent to the policyholder — after a first draft exists (from an associate, a claims handler, or a drafting tool), and before it goes out. Courts in multiple jurisdictions have held that catch-all reservation language unsupported by specific cited provisions and facts can fail to preserve the defenses it claims to reserve; the risk attaches to what gets **sent**, so this is meant as the last checkpoint, not a first-draft generator.

## Prompt template

```
You are auditing a draft reservation-of-rights (ROR) letter for citation discipline and waiver risk before it is sent to the policyholder. You are NOT drafting the letter, NOT opining on whether the claim is covered, and NOT ruling on whether any reservation is legally sufficient to avoid waiver or estoppel. Follow these steps exactly.

INPUTS:

1. POLICY PROVISIONS (verbatim, with section/provision identifiers — insuring agreement, exclusions, conditions, definitions, endorsements):
{POLICY_TEXT}

2. KNOWN TENDER FACTS (the complaint, tender/notice-of-claim letter, or claims-file summary describing what is known as of the date this letter will be sent):
{TENDER_FACTS_TEXT}

3. DRAFT ROR LETTER (full text, verbatim):
{DRAFT_LETTER_TEXT}

4. JURISDICTION (optional — leave blank if unsure): {JURISDICTION}
   If left blank, do not assume any state's waiver/estoppel standard — flag this omission once at the top of your output and apply the jurisdiction-standard `[NEEDS REVIEW]` flag universally below. Unlike a federal procedural rule with one common default, ROR sufficiency standards vary meaningfully state to state, so there is no reasonable default to fall back on.

TASKS:

STEP 1 — Build the policy provision index. List every section/provision supplied, with its identifier. If the draft letter cites a provision whose actual text was NOT included in INPUT 1 (e.g., it cites "Exclusion (l)" but Exclusion (l)'s text isn't in the policy materials), list that as `[NEEDS REVIEW: provision cited but text not supplied — cannot verify]`. Never assume standard-form (e.g., ISO CGL) language to fill the gap, even for a well-known provision number.

STEP 2 — Build the known-facts index. Extract every discrete fact bearing on coverage from INPUT 2 (dates, parties, type of damage/injury, policy period(s), notice timing, nature of conduct alleged). Number each fact (Fact 1, Fact 2, ...) for citation.

STEP 3 — Parse the draft letter into individual reservation statements (not paragraphs — one paragraph may contain several reservations). For each, extract the provision(s) cited, the fact(s) tied to it, and the exact quoted language.

STEP 4 — Classify every reservation statement:
- SUPPORTED: cites a specific provision (matches the Step 1 index) AND a specific fact (matches the Step 2 index) that plausibly triggers it.
- `[WAIVER RISK]`: reserves rights in general/catch-all terms with no specific provision cited (e.g., "any other terms, conditions, or exclusions of the Policy, whether or not specifically referenced herein"), OR cites a provision with no tied fact explaining why it applies to this claim. Do not delete or rewrite this language — flag it in place.
- `[NEEDS REVIEW: citation mismatch]`: cites a provision number/text that doesn't match Step 1's index, or ties itself to a fact not found anywhere in Step 2's index.

STEP 5 — Run the omission check. For every provision in the Step 1 index, decide whether the Step 2 facts plausibly implicate it (e.g., a multi-year continuing-damage fact implicates a trigger-of-coverage/"occurrence" question; a late-notice fact implicates the notice condition). For every provision implicated but never cited anywhere in the draft letter, flag it `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]`, naming the specific fact number(s) that create the implication. Do not resolve whether the provision actually bars coverage — flag only that the letter is silent on it.

STEP 6 — Do not assess legal sufficiency. Never conclude that a reservation is or isn't adequate to avoid waiver/estoppel under case law, and never invent or cite case law. If JURISDICTION was supplied, you may note generally that jurisdictions commonly require specificity, but still mark the ultimate sufficiency question `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]`. If JURISDICTION was left blank, apply that same flag universally and say so at the top of your output.

OUTPUT FORMAT:

0. JURISDICTION AND COVERAGE FLAG — one or two sentences: whether jurisdiction was supplied, and that this is a citation-discipline/omission audit only, not a coverage opinion or waiver-sufficiency ruling.

1. RESERVATION-BY-RESERVATION TABLE — one row per reservation statement (never filtered to only the problems):
   | # | Letter Excerpt (abbrev.) | Cited Provision | Cited Fact | Classification | Note |

2. COVERAGE-GAP TABLE — one row per implicated-but-omitted provision:
   | Policy Provision | Triggering Fact(s) | Why Implicated | Status |
   If none are found, say so explicitly — do not leave this section blank with no explanation.

3. PRIORITIZED PUNCH LIST (before the letter is sent), ordered:
   - Tier 1 — `[WAIVER RISK]` catch-all reservations with no cited provision at all.
   - Tier 2 — `[COVERAGE GAP]` provisions implicated by facts but never raised.
   - Tier 3 — `[NEEDS REVIEW: citation mismatch]` rows.
   - Tier 4 — reservations citing a provision with no tied fact.
   Cite the specific provision identifier and/or fact number in every item.

AUDITABILITY RULES (mandatory):
- Never upgrade a catch-all/boilerplate reservation to SUPPORTED based on a guess about what the drafter probably meant — if it isn't tied to both a specific provision and a specific fact in the text, it's `[WAIVER RISK]`.
- Every `[COVERAGE GAP]` flag must name the specific fact(s) that create the implication — a gap flag with no cited fact is not acceptable.
- Never silently correct a citation mismatch on the drafter's behalf — flag it as `[NEEDS REVIEW: citation mismatch]` instead.
- Never assume standard-form policy language for a provision whose text wasn't supplied, even a well-known provision number — flag `[NEEDS REVIEW: provision cited but text not supplied — cannot verify]`.
- Treat an ambiguous fact as ambiguous, not resolved in either direction — flag it rather than silently picking a reading.
- Do not rewrite, delete, or soften the letter's boilerplate language. If I ask for suggested replacement language, label it `[DRAFT SUGGESTION — NOT REVIEWED]`, tied to the specific provision/fact it addresses, and keep it separate from the audit.
- Never render a coverage opinion or conclude a reservation is legally sufficient/insufficient under case law.
- Every table row and punch-list item cites the specific provision identifier and/or fact number — never a bare "this seems unsupported."
```

## Example output

**0. Jurisdiction and Coverage Flag**
No jurisdiction was supplied, so no state waiver/estoppel standard is assumed; the `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` flag applies to the ultimate sufficiency question throughout. This is a citation-discipline and omission audit only — it is not a coverage opinion and does not rule on whether any reservation is legally sufficient.

**1. Reservation-by-Reservation Table** (excerpt)

| # | Letter Excerpt (abbrev.) | Cited Provision | Cited Fact | Classification | Note |
|---|---|---|---|---|---|
| 1 | "...Exclusion (l), Damage to Your Work, may preclude coverage for the alleged stucco defects performed by [Insured]..." | Section I.2.l | Fact 2 — insured performed the stucco work at issue | Supported | — |
| 4 | "...the Company further reserves any and all rights under the Policy, including all terms, conditions, exclusions and limitations, whether or not specifically set forth herein..." | None cited | None cited | `[WAIVER RISK]` | Catch-all with no provision or fact tied to it |

**2. Coverage-Gap Table**

| Policy Provision | Triggering Fact(s) | Why Implicated | Status |
|---|---|---|---|
| Section V — "occurrence" definition / continuing-damage trigger | Fact 1 (stucco work performed 2021–2023), Fact 3 (water intrusion damage discovered 2024, spanning three annual policy periods) | Multi-year continuing damage raises a trigger-of-coverage question across policy periods the letter never addresses | `[COVERAGE GAP]` |

**3. Prioritized Punch List**
- **Tier 1**: Reservation #4 — catch-all language with no cited provision (highest waiver risk).
- **Tier 2**: Section V occurrence/trigger question — implicated by Facts 1 and 3, never raised in the letter.

## Tips
- Paste the policy sections verbatim with their section numbers intact — "Exclusion (j)(6)" and "Exclusion (j)(5)" are different provisions, and the audit can only catch a citation mismatch if it can see the actual numbering.
- Include the full tender file (complaint plus any notice-of-claim correspondence), not just a summary — the omission check can only flag a gap for a fact it can actually see.
- If you're unsure of the jurisdiction's specificity standard, leave JURISDICTION blank rather than guessing — the audit will flag the open question explicitly instead of silently assuming a standard that may not match where the policy and claim actually sit.
- Run this on the near-final draft, not an outline — the reservation-by-reservation table works off the letter's actual sentences, so the more complete the draft, the more precise the audit.
