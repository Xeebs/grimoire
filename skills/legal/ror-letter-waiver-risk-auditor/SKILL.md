---
name: ror-letter-waiver-risk-auditor
description: Audits a draft (or final) reservation-of-rights letter against the policy and the known tender/complaint facts, confirming every reservation cites a specific policy provision and a specific known fact, flagging boilerplate catch-all reservations unsupported by any cited provision as waiver risk, and flagging policy provisions the known facts implicate that the letter omits — for insurance coverage counsel, before the letter is sent to the policyholder.
industry: legal
role: Insurance Coverage Counsel
trigger: A reservation-of-rights (ROR) letter has been drafted — by an associate, a claims handler, or counsel — in response to a tendered claim, and is about to go out to the policyholder. This is the last checkpoint before mailing, not a drafting-from-scratch exercise.
---

## Context

Coverage counsel is reviewing a drafted ROR letter before it is sent to a policyholder following a claim tender. ABA practitioner commentary and multiple state courts have rejected boilerplate "catch-all" reservations — language reserving "any and all rights under the Policy" without tying the reservation to a specific provision and a specific known fact — and in some jurisdictions have stripped the insurer of coverage defenses never specifically identified in the letter. The failure mode this skill targets is not bad drafting prose; it is a **citation-discipline failure**: a reservation that exists in the letter but isn't anchored to policy text, or a policy provision the known facts clearly implicate that never makes it into the letter at all. Both failures can later cost the carrier a defense it believed it had preserved. The letter may already look complete and professionally worded — that is exactly why a citation-by-citation audit, not a read-through, is needed.

## Required inputs

The practitioner must supply:

1. **The policy** — the relevant provisions verbatim, with section/provision identifiers (insuring agreement, exclusions, conditions, definitions, endorsements). If the policy is supplied as a full document, the skill works from whatever sections are included and flags any provision it cannot verify because the text wasn't provided (see Auditability block).
2. **The known tender facts** — the complaint, tender/notice-of-claim letter, or claims-file summary describing what is known about the claim as of the date the ROR letter will be sent. Facts discovered after that date are out of scope.
3. **The draft ROR letter** — the full text, including any reservation-of-rights paragraphs and catch-all/boilerplate language.
4. Optional: **jurisdiction** — the state whose law governs the policy/claim. If not supplied, the skill does not guess at that state's waiver/estoppel standard (e.g., notice-prejudice rules, the "specificity" standard for reservations) and flags this explicitly rather than applying a default, because — unlike a procedural rule such as FRCP, which has one well-known federal default — reservation-of-rights sufficiency standards vary meaningfully state to state with no single reasonable default to fall back on.

## Instructions

1. **Build the policy provision index.** From the supplied policy text, list every section/provision with its identifier (e.g., "Section I.2.j(6) — Damage to Your Work," "Section IV.2 — Duties in the Event of Occurrence, Claim or Suit"). If the policy excerpt is partial, note which standard CGL/policy sections are referenced by name elsewhere in the input (e.g., the draft letter cites "Exclusion (l)" but exclusion (l)'s text wasn't supplied) but not included in the materials, and list those as `[NEEDS REVIEW: provision cited but text not supplied — cannot verify]`.

2. **Build the known-facts index.** From the tender materials, extract every discrete factual allegation or known fact bearing on coverage (dates, named parties, type of damage/injury, policy period(s) implicated, notice timing, nature of conduct alleged). Number each fact for citation (e.g., "Fact 3 — complaint alleges water intrusion damage discovered in 2024 following work performed 2021–2023").

3. **Parse the draft letter into discrete reservation statements.** Split the letter into individual reservations (not paragraphs — a single paragraph may contain multiple reservations). For each, extract: the provision(s) it cites (if any), the fact(s) it ties to (if any), and the exact quoted language.

4. **Classify every reservation statement:**
   - **Supported** — cites a specific policy provision (matched against the provision index from step 1) AND a specific known fact (matched against the facts index from step 2) that plausibly triggers that provision.
   - **`[WAIVER RISK]`** — reserves rights in general or catch-all terms (e.g., "any other terms, conditions, or exclusions of the Policy, whether or not specifically referenced herein," "all rights are reserved," "nothing herein waives any defense") with no specific provision cited, or cites a provision with no tied fact (a bare legal citation with no explanation of why it applies to this claim). Boilerplate reservations are not deleted or rewritten — they are flagged in place.
   - **`[NEEDS REVIEW: citation mismatch]`** — cites a provision or fact that does not match the index built in steps 1–2 (e.g., cites "Exclusion (j)(5)" but the quoted language actually corresponds to (j)(6) as supplied, or ties the reservation to a fact not found anywhere in the tender materials).

5. **Run the omission check.** For every provision in the policy index (step 1), determine whether the known facts (step 2) plausibly implicate it — i.e., a fact exists that a reasonable coverage reading would tie to that provision (e.g., a continuing-damage-over-multiple-years fact implicates a multi-trigger/"occurrence" definition question or a related exclusion; a late-notice fact implicates the notice condition). For every provision found to be implicated but never cited anywhere in the draft letter, add it to the output as `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]`, citing the specific fact(s) that implicate it. Do not resolve whether the provision actually bars coverage — only that the letter is silent on a provision the facts raise.

6. **Do not assess legal sufficiency under case law.** The skill never concludes that a reservation is, or is not, legally adequate to avoid waiver or estoppel under the governing state's standard — that determination requires jurisdiction-specific case law the skill is not given. Where jurisdiction was supplied, the skill may note, at a general level, that jurisdictions commonly require specificity (citing the practitioner's own supplied facts, never inventing case citations) but must still flag the ultimate sufficiency question `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]`. Where jurisdiction was not supplied, state that omission once at the top of the output and apply this flag universally rather than silently assuming any state's standard.

7. **Produce the audit report** (see Output format).

## Output format

### 0. Jurisdiction and Coverage Flag
One or two sentences stating whether jurisdiction was supplied, and — regardless — that this is a citation-discipline and omission audit, not a legal opinion on waiver/estoppel sufficiency or on coverage.

### 1. Reservation-by-Reservation Table

| # | Letter Excerpt (verbatim, abbreviated) | Cited Provision | Cited Fact | Classification | Note |
|---|---|---|---|---|---|
| 1 | "...the Policy excludes damage to that particular part of real property on which the Insured... is performing operations, Exclusion (j)(5)..." | Section I.2.j(5) | Fact 2 — insured was performing stucco application at time of alleged damage | Supported | — |
| 2 | "...the Company reserves all rights under the Policy, including but not limited to all terms, conditions, exclusions, and limitations, whether or not specifically referenced herein..." | None cited | None cited | `[WAIVER RISK]` | Catch-all language with no provision or fact tied to it |
| 3 | "...reserves rights under Exclusion (j)(6)..." | Section I.2.j(6) | None cited | `[WAIVER RISK]` | Provision cited but no fact explains why it applies to this claim |

Every reservation statement in the letter must appear as its own row — no row may be omitted, including ones the audit finds fully supported.

### 2. Coverage-Gap Table (Omissions)

| Policy Provision | Triggering Fact(s) | Why Implicated | Status |
|---|---|---|---|
| Section V — "occurrence" definition / continuing-damage trigger | Fact 1 (work performed 2021–2023), Fact 3 (damage discovered 2024, spanning multiple policy periods) | Multi-year continuing damage raises a trigger-of-coverage question across policy periods that the letter does not address | `[COVERAGE GAP]` |

If no implicated-but-omitted provisions are found, state that explicitly rather than leaving the section blank with no explanation.

### 3. Prioritized Punch List (before the letter is sent)
Ordered by downstream risk:
- **Tier 1** — `[WAIVER RISK]` catch-all reservations with no cited provision at all.
- **Tier 2** — `[COVERAGE GAP]` provisions implicated by known facts but never raised in the letter.
- **Tier 3** — `[NEEDS REVIEW: citation mismatch]` rows (cited provision/fact doesn't match supplied materials).
- **Tier 4** — reservations citing a provision with no tied fact (partial support).
Each item cites the specific policy provision identifier and/or fact number it draws from.

## Auditability block

- `[WAIVER RISK]` marks any reservation that is catch-all/boilerplate in character (reserves rights broadly or by reference to "the Policy" as a whole) and cannot be matched to both a specific cited provision and a specific cited fact. This is the skill's primary audit signal and must never be silently upgraded to "Supported" based on an inference about what the drafter probably meant.
- `[COVERAGE GAP: provision implicated by known facts but not addressed in draft]` marks any policy provision the known facts plausibly trigger that the letter never cites. Every such flag names the specific fact(s) (by number, from the facts index) that create the implication — a gap flag with no cited fact is not acceptable output.
- `[NEEDS REVIEW: citation mismatch]` marks any reservation whose cited provision number or quoted language does not match the supplied policy text, or whose cited fact does not appear anywhere in the supplied tender materials. The skill does not silently correct the citation on the drafter's behalf.
- `[NEEDS REVIEW: provision cited but text not supplied — cannot verify]` marks any provision referenced in the draft letter whose actual text was not included in the policy materials provided — the skill never assumes standard ISO/CGL language to fill the gap.
- `[NEEDS REVIEW: jurisdiction-specific waiver/estoppel standard]` applies universally when jurisdiction is not supplied, and to the ultimate legal-sufficiency question even when it is supplied, because that determination requires case law outside the skill's inputs.
- Every table row and punch-list item cites the specific policy provision identifier and/or fact number it draws from (e.g., "Section I.2.j(6)," "Fact 3") — never a bare assertion like "this seems unsupported" without naming what was checked against what.

## Constraints (must NOT)

- Must NOT rewrite, delete, or soften the letter's boilerplate/catch-all language. The skill flags it in place; whether to keep, narrow, or strike it is counsel's drafting decision.
- Must NOT draft replacement reservation language and present it as ready to send. If the practitioner asks for suggested language to close a flagged gap, any suggestion must be clearly labeled `[DRAFT SUGGESTION — NOT REVIEWED]`, tied to the specific provision and fact it addresses, and presented as a starting point for counsel, not a finished substitute.
- Must NOT conclude that any reservation is, or is not, legally sufficient to avoid waiver or estoppel, and must NOT invent or cite case law to support such a conclusion — that determination is outside the skill's scope and belongs to counsel applying the governing jurisdiction's standard.
- Must NOT render a coverage opinion (i.e., whether the claim is or is not covered). The skill audits citation discipline and omission risk in the ROR letter itself, not the merits of coverage.
- Must NOT assume standard-form (e.g., ISO CGL) policy language for any provision whose actual text was not supplied, even if the provision number is a well-known standard one. Flag it instead.
- Must NOT treat the absence of a fact in the tender materials as proof that a provision is not implicated, or treat an ambiguous fact as resolved in either direction — flag genuine ambiguity rather than silently picking a reading.
- Must NOT omit any reservation statement from the per-reservation table, including fully supported ones — a filtered "problems only" table defeats the purpose of a pre-send audit.
