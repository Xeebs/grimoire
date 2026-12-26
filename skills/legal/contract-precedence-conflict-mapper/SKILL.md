---
name: contract-precedence-conflict-mapper
description: Given a customer's MSA, its order form(s), DPA, and SLA, extracts each document's precedence/conflict clause, builds a term-by-term conflict matrix with section citations, and ranks which document governs — for Commercial Contracts Counsel and Contract Managers determining whether a negotiated protection survives against standing template terms.
industry: legal
role: Commercial Contracts Counsel / Contract Manager (SaaS and services)
trigger: A Commercial Contracts Counsel or Contract Manager has an assembled customer contract packet (MSA, one or more order forms, DPA, SLA) — at signature, renewal, or when a dispute/audit surfaces a term that reads differently in two of the documents — and needs to know which document actually governs a given term, not just what each document individually says.
---

## Context

A SaaS or services deal is rarely one document. The MSA sets the template terms; the order form carries deal-specific pricing and negotiated carve-outs; the DPA governs data processing; the SLA sets uptime and service credits. Each may have been drafted, negotiated, or redlined at a different time by a different person, and each may contain its own precedence or "entire agreement" language. Practitioner guidance on this flags a specific failure mode: vendor templates often rank the MSA above the order form, so a protection the customer negotiated into the order form — a liability cap carve-out, a termination right, a data deletion deadline — can be silently overridden even though both documents are signed, because no one re-checked the MSA's precedence clause against what the order form actually negotiated. The missed conflict sits *between* documents, not inside any single one, which is why clause-by-clause review of one document at a time does not catch it. This skill is invoked on the assembled packet, not during drafting of any single document.

## Required Inputs

The practitioner must supply:
1. **The MSA** — full text, or at minimum its precedence/order-of-precedence clause, entire-agreement clause, and any section the other documents cross-reference.
2. **Each order form** in scope — full text, including any "notwithstanding the MSA" or similar override language.
3. **The DPA** — full text, or at minimum its precedence clause and any clause stating it governs over the agreement for data-protection matters.
4. **The SLA** — full text, or at minimum its precedence clause (if any) and the section of the MSA/order form that incorporates it.
5. **Which specific term(s) are in question**, if the practitioner already suspects a conflict (e.g., "liability cap" or "data breach notification timeline") — optional; if omitted, the skill scans for conflicts across the standard category list in Instructions step 3.

If any document is referenced but not supplied (e.g., the MSA references "Exhibit C — SLA" and no SLA text is provided), the skill proceeds with what it has and flags the gap — it does not assume the missing document's terms.

## Instructions

1. **Extract each document's precedence posture.** For every supplied document, quote and cite (section/clause number) its precedence clause, order-of-precedence clause, or entire-agreement clause verbatim. If a document has none, state that explicitly — do not infer one from the document's position in a typical hierarchy (MSA-on-top is a common vendor pattern, not a rule, and must not be assumed absent text saying so).

2. **Validate cross-references.** For every place one document says it incorporates, is governed by, or is subject to another (e.g., "This DPA is incorporated into and forms part of the Agreement," "each Order Form shall reference this MSA," "as set forth in Section 14.3 of the Agreement"), check that the referenced section actually exists in the supplied text of the target document. If the cross-reference points to a section number that is not present in the document it names, flag it — do not assume which section was intended.

3. **Build the term inventory.** Scan all supplied documents for every term in the following category list, regardless of how many of the supplied documents actually address it: liability cap/limitation of liability, indemnification scope, termination rights (for convenience/for cause/notice period), data breach notification timeline, data deletion/return timeline upon termination, confidentiality duration, auto-renewal terms, payment/late-payment terms, service credits and SLA remedies, security standards, governing law/venue, and assignment/change-of-control rights. Add any term the practitioner specifically named in Required Input 5. For each category term, record every document and section that states a value for it — including a term addressed in only one supplied document. Do not drop single-document terms from the inventory: a term that only one document addresses still belongs in the Conflict Matrix (step 4) as an explicit "stated in one document only" row, so the practitioner can see at a glance what is undisputed versus what was simply never cross-checked because no other document covers it.

4. **Classify each inventoried term: genuine conflict, compatible scope distinction, or single-document term.** For each term in the inventory:
   - If it appears in 2+ documents, compare the stated values. A difference in scope (e.g., a general liability cap in the MSA vs. a separate, narrower cap for data-breach claims in the DPA that is additive rather than contradictory) is not a conflict — note it as a scope distinction with both citations, not as a conflict row. Only classify it as a genuine conflict when the two documents' stated terms cannot both be given effect for the same scope.
   - If it appears in exactly one supplied document, report it as a non-conflict row: the single document's value and citation in its column, "Not addressed" in the other document column(s), and "No — only stated in one document" in the Genuine Conflict? column. Do not omit these rows and do not treat a single-document term as resolved in that document's favor against a document that is simply silent — silence is not a stated, conflicting value.

5. **Rank each genuine conflict under the stated hierarchy, and test any exception qualifier before concluding a term is unresolved.** Apply the precedence clause(s) extracted in step 1 to determine which document's value governs. Show the chain of reasoning (which clause, in which document, assigns priority). If the documents' precedence clauses agree with each other (e.g., both the MSA and the DPA say the DPA governs on data-protection matters), state the agreed ranking. Before marking a term a generic conflict, check whether the governing precedence clause itself carries an exception or modification qualifier (e.g., "except as permitted under Section 12," "unless the Order Form expressly identifies this Section by number and states its intent to override it"). If such a qualifier exists, test the overriding document's actual supplied text against the qualifier's stated mechanism: if the overriding document satisfies that mechanism (e.g., it expressly cites the section number it modifies, exactly as the exception requires), classify the term as "Yes — validly modified under {overriding doc, §#}" rather than a generic unresolved conflict, and show the reasoning — which exception clause, what mechanism it specifies, and how the overriding document's text met it. If the overriding document does not clearly satisfy the mechanism, or the mechanism's requirements are themselves ambiguous from the supplied text, do not assume validity — flag it `[NEEDS REVIEW: exception mechanism unclear]` rather than silently treating the modification as valid or invalid. If the documents' precedence clauses conflict with each other at the meta level — a precedence-clause-on-precedence-clause conflict, e.g. the MSA claims it prevails over any order form while the order form claims it supersedes all prior and contemporaneous agreements — do not pick a winner. Mark the term `[NEEDS REVIEW: precedence clauses conflict — see Section X of Doc A vs. Section Y of Doc B]`.

6. **Flag missing or ambiguous precedence.** Any document with no precedence clause, a clause too vague to apply (e.g., "the terms most favorable to Customer shall apply" with no mechanism for determining favorability), or a clause that only partially covers the conflict at hand, is flagged `[NEEDS REVIEW]` with the section cited (or "no clause found" if none exists).

7. **Do not resolve ambiguity using general contract-law defaults.** Default canons (later document prevails, more specific document prevails, contra proferentem) are not applied by this skill even though they appear in general contract guidance — they depend on jurisdiction and the full negotiation history, which this skill does not have. Where the supplied documents are silent or conflicting, state that a canon of construction might apply and that this is a question for counsel's independent legal judgment, not a resolution this skill offers.

## Output Format

```
## Document Set
- MSA: {identifier/date, or "not supplied"}
- Order Form(s): {identifier/date per order form, or "not supplied"}
- DPA: {identifier/date, or "not supplied"}
- SLA: {identifier/date, or "not supplied"}
- Gaps: {any document referenced by another but not supplied}

## Precedence Clauses by Document
| Document | Section | Clause (quoted) | Scope of what it governs |
|----------|---------|------------------|---------------------------|
| {doc}    | {§#}    | "{quote}"        | {all terms / data terms only / etc.} |
(Row reads "No precedence clause found" where applicable — never omitted.)

## Cross-Reference Validation
| Referencing Document | Reference | Target Section Exists? |
|-----------------------|-----------|--------------------------|
| {doc, §#}             | "{quoted reference}" | Yes — {target doc, §#} / **[NEEDS REVIEW: target section not found]** |

## Resolved Hierarchy
{Plain-language statement of the governing order where the documents' precedence clauses agree, with the scope each tier applies to (e.g., "DPA > MSA > Order Form for data-protection terms only; Order Form > MSA for all other terms per Order Form §12"). State `[NEEDS REVIEW: no consistent hierarchy — documents' precedence clauses conflict]` where they do not agree.}

## Conflict Matrix
| Term | Doc A Value (citation) | Doc B Value (citation) | Genuine Conflict? | Governs Under Hierarchy | Confidence |
|------|--------------------------|--------------------------|--------------------|---------------------------|------------|
| {term} | "{value}" — {doc, §#} | "{value}" — {doc, §#} | Yes / Yes — validly modified under {doc, §#} / No — scope distinction / No — only stated in one document | {doc, §#} / **[NEEDS REVIEW: ...]** | High / Low |
(Every category term from Instruction 3 gets a row, including one addressed in only a single document — show "Not addressed" in the column for every document silent on it, and "No — only stated in one document" in Genuine Conflict?. Single-document rows are never omitted from the matrix, and "Governs Under Hierarchy" for them is simply that one document's citation since nothing contests it.)

## Needs Review
- {bulleted list of every flag raised above: missing documents, missing/ambiguous precedence clauses, broken cross-references, conflicting precedence clauses, low-confidence rankings — or "None — all conflicts resolved under a consistent, stated hierarchy."}

## Scope Note
This output identifies which document's language governs under the hierarchy stated in the documents themselves. It is not a legal opinion on enforceability, unconscionability, or how a court would apply canons of construction to unresolved conflicts — those questions remain for counsel's independent judgment.
```

## Auditability

- Every precedence clause, cross-reference, and conflicting term value is quoted (or closely paraphrased with the operative language in quotation marks) and cited to its exact section/clause number in the specific document it came from. A ranking or conflict row with no citation is not acceptable output.
- A document with no precedence clause is listed with "No precedence clause found" in the Precedence Clauses table — it is never silently dropped from the table or assumed to default to the lowest (or highest) tier.
- A cross-reference to a section number that does not exist in the supplied text of the target document is flagged `[NEEDS REVIEW: target section not found]` in the Cross-Reference Validation table rather than being treated as if it resolved correctly or being silently corrected to "probably meant Section X."
- When two documents' own precedence clauses contradict each other (a meta-level conflict about which document controls), the skill does not pick a winner by applying an outside rule (recency, specificity, drafting party) — it marks the term or the overall hierarchy `[NEEDS REVIEW: precedence clauses conflict]` and names both conflicting clauses with citations.
- A term's ranking is only reported at "High" confidence when the applicable precedence clause's scope clearly covers that term. Where the clause's scope is ambiguous as applied to the specific term (e.g., a clause says the DPA governs "data protection matters" and it's unclear whether a data-breach notice timeline inside the SLA counts), the ranking is reported at "Low" confidence with the ambiguity stated, not asserted as settled.
- The skill distinguishes a genuine conflict (two documents state contradictory terms for the same scope) from a scope distinction (two documents state different, compatible terms for different scopes) from a single-document term (only one supplied document states a value at all) and shows its reasoning for that call — it does not report every cross-document term match as a conflict by default, and it does not drop a term from the matrix just because no other document contests it.
- A negotiated override is only classified "Yes — validly modified under {doc, §#}" when the overriding document's text demonstrably satisfies the exact mechanism the governing precedence clause's exception qualifier requires (e.g., expressly citing the section number it modifies). If that mechanism's requirements are unclear or unmet from the supplied text, the term is flagged `[NEEDS REVIEW: exception mechanism unclear]` rather than being asserted as validly modified or dismissed as a plain conflict.

## Constraints

- Do not assume a document's place in the hierarchy (e.g., "MSAs typically control") when no precedence clause says so — flag the absence instead.
- Do not resolve a conflict between documents' own precedence clauses by applying general contract-law canons (later-document-prevails, more-specific-document-prevails, contra proferentem) — flag it for counsel's independent judgment instead.
- Do not treat a missing document (referenced but not supplied) as having terms identical to, or silent on, the matter in question — flag it as a gap.
- Do not silently "fix" a broken cross-reference by guessing which section was meant — report the mismatch.
- Do not render a legal opinion on enforceability, unconscionability, or which outcome a court would reach — this skill maps stated hierarchy and flags gaps; it does not adjudicate them.
- Do not collapse a scope distinction into a false conflict, or a genuine conflict into a false scope distinction — show the reasoning for the classification so counsel can check it.
- Do not omit a term from the Conflict Matrix solely because only one supplied document addresses it — single-document terms are reported, not silently dropped.
- Do not classify a negotiated override as validly modified under an exception clause without checking the overriding document's text against that clause's stated mechanism — an unverified assumption of validity is not acceptable output.
- Do not output a conflict matrix row or hierarchy ranking without a section citation for every value compared.
