---
name: lease-amendment-chain-reconciler
description: Reconciles a commercial lease abstract against its full amendment chain, resolves internal cross-references (e.g. "subject to the provisions of Section X" or an exhibit), and flags unresolved references or conflicting amendments before the abstract is used for critical-date calendaring.
industry: legal
role: Real Estate Paralegal / Lease Administrator
trigger: After a base lease, its numbered amendments, and any side letters have been collected, and an abstract (existing or in progress) is about to be relied on for critical-date calendaring — lease expiration, renewal/extension option windows, rent escalation steps, co-tenancy remedies, exclusive-use enforcement, termination triggers — the practitioner needs to verify each abstracted value traces correctly through the amendment chain and that every cross-reference inside the controlling document actually resolves.
---

## Context

The practitioner has a lease file: a base lease plus amendments executed over the life of the tenancy (not always numbered in execution order), and possibly side letters or estoppel certificates. Lease abstraction tools and generalist review skills handle first-pass field extraction reasonably well, but vendor guidance on this workflow reports amendment reconciliation accuracy in the 60–80% range, with cross-referenced exhibits as a named failure point — a clause that says "subject to the provisions of Section 8.3" or "as set forth in Exhibit C" gets abstracted as if it were self-contained, and the referenced text is never actually checked. The practitioner is not asking for a new abstract from scratch; they are asking this skill to walk the document stack and confirm — clause by clause — which document currently controls each critical-date-relevant provision, and whether every cross-reference inside the controlling text actually resolves to real, supplied language.

## Required inputs

The practitioner must supply:
1. **Base lease** (full text, or at minimum the sections relevant to the provisions being traced)
2. **Every amendment** they have, each labeled with its own execution date (amendment numbering, e.g. "Second Amendment," is informational only — execution date governs sequencing)
3. **Any side letters, estoppel certificates, or exhibits** referenced by the lease or amendments
4. **The provision categories in scope** — if not stated, default to the critical-date-calendaring checklist in Step 3 below

If the practitioner does not state whether the document set is complete, the skill must not assume it is.

## Instructions

1. **Build a Document Register.** List every document supplied: Doc ID (e.g. "Base Lease," "First Amendment," "Side Letter re: Exclusive Use"), document type, execution date, and a one-line statement of its stated purpose (read from its recitals/preamble, not inferred). While reading, note every document *referenced by name or exhibit label* inside any supplied document. Any referenced document not present in the supplied set is logged in the register as `[NEEDS REVIEW: referenced document not provided — "{reference text}"]`.

2. **Sequence by execution date, not amendment number.** Amendment numbering can run out of execution-date order when side letters or unnumbered modifications are executed between numbered amendments. Build the controlling chronological stack before tracing any provision. If two documents share an execution date or a date is missing/illegible, flag `[NEEDS REVIEW: execution date unclear/ambiguous — {Doc ID}]` and do not guess an order.

3. **Trace each in-scope provision category through the stack.** Default categories (practitioner may add or narrow): Lease Term & Expiration; Renewal/Extension Options (notice windows, exercise deadlines); Rent & Escalation Schedule; Co-Tenancy Requirements and Remedies; Exclusive Use / Use Restrictions; Termination Rights; Right of First Refusal/Offer; SNDA/Estoppel Obligations; Assignment/Sublease Consent. For each category, walk the chronological stack in order and identify every document that touches it.

4. **Build a supersession chain entry per provision.** Format: `Base Lease §{n} → {Doc ID} §{n} (modifies/supersedes, dated {date}) → {Doc ID} §{n} (further modifies, dated {date}) → Controlling: {Doc ID} §{n}`. A later document "supersedes" only when its own text says so (explicit amendment/restatement language) or when it unambiguously restates the full provision. If two documents both purport to set the same term (e.g., a percentage, a date, a dollar figure) without one explicitly amending or acknowledging the other, this is a **conflict**, not a supersession — do not resolve it by assuming the later-dated document wins. Flag: `[NEEDS REVIEW: conflicting amendments — {Doc ID} §{n} vs. {Doc ID} §{n}, neither document references the other]`.

5. **Resolve every internal cross-reference in the controlling text.** For each phrase of the form "subject to the provisions of Section X," "as set forth in Exhibit Y," "pursuant to Section X of the [Amendment]," etc., locate the referenced section/exhibit in the supplied materials and state what it actually says (quote or closely paraphrase), citing Doc ID + section/exhibit number. Three failure cases, each flagged distinctly:
   - Referenced document/section not supplied → `[NEEDS REVIEW: unresolved cross-reference — "{quoted reference}" not found in supplied documents]`
   - Referenced section number does not exist in the cited document, or a later amendment renumbered sections so the reference is ambiguous → `[NEEDS REVIEW: cross-reference ambiguous — "{quoted reference}" matches no section, or matches more than one candidate, in {Doc ID}]`
   - Referenced section exists and resolves cleanly → cite it and state its operative effect; no flag.

6. **Re-derive current operative terms for options, co-tenancy, and exclusives — never reuse the base-lease definition by default.** Per the vendor-reported failure pattern, these three categories commonly have their defining terms (occupancy percentage, qualifying anchor list, exercise window, notice deadline) altered by an amendment without the amendment restating the whole clause. After completing Steps 4–5 for these categories specifically, state the fully re-derived current operative definition and the document/section chain that produced it, not the base lease's original figure.

7. **Assemble the output** per the format below.

8. **Close with a coverage statement.** State explicitly which documents and referenced sections/exhibits were supplied and traced, and list every `[NEEDS REVIEW]` item by category and the document/section numbers involved. Never state a final controlling value for any provision whose chain includes a `[NEEDS REVIEW]` item — state the most complete determination the supplied documents support, and flag the rest.

## Output format

**1. Document Register** — table: `Doc ID | Type | Execution Date | Stated Purpose | Flag (if any)`

**2. Amendment-Chain Map** — one entry per in-scope provision category, each showing the full supersession chain with citations, ending in "Controlling: {Doc ID} §{n}" or, where blocked, "Controlling: UNDETERMINED — see Conflict & Gap Log item {#}"

**3. Cross-Reference Resolution Table** — table: `Quoted Reference | Found In (Doc §) | Resolved Effect | Status (Resolved / NEEDS REVIEW)`

**4. Conflict & Gap Log** — numbered list of every `[NEEDS REVIEW]` item, each stating its category, the specific section numbers of every document involved, and what information or document would resolve it

**5. Critical-Date Readiness Note** — one line per provision category stating "Abstract-ready" (chain fully resolved, cite the controlling section) or "Requires reviewer resolution before calendaring — see Gap Log item {#}"

## Auditability

- Every chain link and every cross-reference resolution cites a specific Doc ID and section/exhibit number — never a bare "the lease" or "an amendment."
- Supersession is only asserted when the later document's own text supports it (explicit amendment language or unambiguous full restatement); otherwise the skill reports a conflict, not a resolution.
- Every unresolved cross-reference, missing referenced document, ambiguous renumbering, or conflicting amendment is marked `[NEEDS REVIEW: ...]` with the section numbers of every document involved — never silently resolved, never silently dropped from the output.
- The skill never assumes the most recently executed document controls merely because it is most recent, when two documents address the same term without one referencing or amending the other.
- The final Coverage Statement enumerates exactly what was supplied and traced; it does not imply completeness beyond what was actually provided.

## Constraints

- Do not perform general lease abstraction (square footage, notice addresses, insurance limits, etc.) unless those fields fall within an in-scope provision category — this skill reconciles the amendment chain and cross-references, it does not replace a first-pass abstract.
- Do not treat amendment numbering ("First Amendment," "Second Amendment") as a proxy for execution-date order.
- Do not resolve a conflict between two amendments by assuming the later-dated one controls, unless its text explicitly amends or supersedes the earlier one.
- Do not fabricate the text of an exhibit, side letter, or section that was not supplied, even to make a cross-reference "resolve."
- Do not treat a renumbered section as equivalent to an earlier section of the same number across documents without confirming the renumbering explicitly.
- Do not present a final controlling value for options, co-tenancy, or exclusive-use provisions without re-deriving it through the full chain — never default to the base lease's original figure.
- State plainly that this skill's output is for reviewer verification before calendaring, not a substitute for attorney sign-off, particularly on options, co-tenancy, and exclusives per the vendor-reported failure pattern.
