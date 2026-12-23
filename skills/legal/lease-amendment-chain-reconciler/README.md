# Lease Amendment-Chain Reconciler

**Industry**: Legal
**Role**: Real Estate Paralegal / Lease Administrator
**Time saved**: Designer's estimate — walking a 3–6 document lease stack to re-derive controlling terms and chase cross-references by hand typically runs 1–3 hours per lease; this skill does not eliminate reviewer sign-off but produces the traced chain and flag list in one pass. No independent practitioner timing study was found for this specific step, so treat this as directional only.

## What it does

Given a base commercial lease, its amendments, and any side letters, this prompt walks the full document stack in execution-date order, builds a clause-by-clause map of which document currently controls each critical-date-relevant provision, resolves every internal cross-reference (e.g. "subject to the provisions of Section 8.3" or "as set forth in Exhibit C") to its actual text, and flags every unresolved reference or genuinely conflicting amendment instead of guessing.

## When to use it

After you've collected the full lease file — base lease, every amendment, and any side letters or estoppels — and before you rely on the resulting abstract for critical-date calendaring (lease expiration, renewal option windows, rent escalation steps, co-tenancy remedies, exclusive-use enforcement, termination triggers). This is not a first-pass abstraction tool; it assumes you already know roughly what fields matter and need the amendment chain and cross-references checked before those dates go on the calendar.

## Prompt template

```
You are reconciling a commercial lease abstract against its full amendment chain. You will be given a base lease, its amendments, and possibly side letters or estoppels. Do not assume the document set is complete unless I tell you it is.

DOCUMENTS SUPPLIED:
{PASTE OR ATTACH: BASE LEASE TEXT}
{PASTE OR ATTACH: EACH AMENDMENT, LABELED WITH ITS OWN EXECUTION DATE}
{PASTE OR ATTACH: ANY SIDE LETTERS, ESTOPPELS, OR EXHIBITS}

PROVISION CATEGORIES IN SCOPE (edit this list or leave as default):
{DEFAULT: Lease Term & Expiration; Renewal/Extension Options; Rent & Escalation Schedule; Co-Tenancy Requirements and Remedies; Exclusive Use/Use Restrictions; Termination Rights; Right of First Refusal/Offer; SNDA/Estoppel Obligations; Assignment/Sublease Consent}

Do the following, in order:

1. DOCUMENT REGISTER. List every document supplied with its Doc ID, type, execution date, and a one-line statement of its stated purpose (read from its own recitals, not inferred). Note every document referenced by name or exhibit label inside any supplied document. If a referenced document was not supplied, flag it: [NEEDS REVIEW: referenced document not provided — "{reference text}"].

2. SEQUENCE BY EXECUTION DATE, NOT AMENDMENT NUMBER. "Second Amendment" does not mean it was executed after every "First Amendment" side letter. Build the true chronological stack. If a date is missing, illegible, or tied with another document, flag: [NEEDS REVIEW: execution date unclear/ambiguous — {Doc ID}]. Do not guess an order.

3. TRACE EACH IN-SCOPE PROVISION through the chronological stack. For each one, identify every document that touches it.

4. BUILD A SUPERSESSION CHAIN per provision: Base Lease §{n} → {Doc ID} §{n} (modifies, dated {date}) → ... → Controlling: {Doc ID} §{n}. Only call it a supersession when the later document's own text says it amends/supersedes/restates the provision. If two documents set the same term (a percentage, date, or dollar figure) without one referencing or amending the other, that is a CONFLICT — do not assume the later-dated one wins. Flag: [NEEDS REVIEW: conflicting amendments — {Doc ID} §{n} vs. {Doc ID} §{n}, neither document references the other].

5. RESOLVE EVERY INTERNAL CROSS-REFERENCE in the controlling text — phrases like "subject to the provisions of Section X," "as set forth in Exhibit Y," "pursuant to Section X of the [Amendment]." For each one:
   - If the referenced document/section was not supplied: [NEEDS REVIEW: unresolved cross-reference — "{quoted reference}" not found in supplied documents]
   - If the section number doesn't exist in the cited document, or a later amendment renumbered sections so the reference is ambiguous: [NEEDS REVIEW: cross-reference ambiguous — "{quoted reference}" matches no section, or matches more than one candidate, in {Doc ID}]
   - If it resolves cleanly: quote or closely paraphrase the referenced text and cite Doc ID + section/exhibit number.

6. FOR OPTIONS, CO-TENANCY, AND EXCLUSIVES SPECIFICALLY: never reuse the base lease's original figure by default. Re-derive the fully current operative definition (occupancy percentage, anchor list, exercise window, notice deadline) by walking the full chain, and state which document/section produced the current figure.

7. CLOSE WITH A COVERAGE STATEMENT: state exactly which documents and referenced sections/exhibits were supplied and traced, and list every [NEEDS REVIEW] item by category with the section numbers of every document involved. Never state a final controlling value for any provision with an open [NEEDS REVIEW] item in its chain — state the most complete determination the supplied documents support, and flag the rest.

CRITICAL — do not guess:
- Never invent the text of a document, section, or exhibit that was not supplied, even to make a cross-reference appear to resolve.
- Never assume the most recently executed document controls just because it's most recent, unless its own text says it amends or supersedes the earlier one.
- Never treat a renumbered section as equivalent to an earlier section of the same number without confirming the renumbering explicitly.
- This output is for reviewer/attorney verification before calendaring — state this plainly, especially for options, co-tenancy, and exclusives.

OUTPUT FORMAT:
1. Document Register (table: Doc ID | Type | Execution Date | Stated Purpose | Flag)
2. Amendment-Chain Map (one chain per provision category, with citations, ending in "Controlling: ..." or "Controlling: UNDETERMINED — see Gap Log item #")
3. Cross-Reference Resolution Table (table: Quoted Reference | Found In (Doc §) | Resolved Effect | Status)
4. Conflict & Gap Log (numbered list, each item naming the section numbers of every document involved and what would resolve it)
5. Critical-Date Readiness Note (one line per provision category: "Abstract-ready — see §{n}" or "Requires reviewer resolution — see Gap Log item #")
```

## Example output

Given a base lease (2019), a First Amendment (2021, extends term and modifies the rent escalation rate "as set forth in Exhibit C-1 attached hereto") where Exhibit C-1 was not included in the file supplied:

```
2. AMENDMENT-CHAIN MAP (excerpt)

Rent & Escalation Schedule:
Base Lease §4.2 (3% annual escalation) → First Amendment §2(b), dated 2021-06-15
("the annual escalation rate set forth in Section 4.2 of the Lease shall be replaced
in its entirety with the escalation schedule set forth in Exhibit C-1 attached hereto")
→ Controlling: UNDETERMINED — see Gap Log item 1

3. CROSS-REFERENCE RESOLUTION TABLE (excerpt)

| Quoted Reference | Found In (Doc §) | Resolved Effect | Status |
|---|---|---|---|
| "the escalation schedule set forth in Exhibit C-1 attached hereto" (First Amendment §2(b)) | Not found — Exhibit C-1 not supplied | Cannot be determined | NEEDS REVIEW |

4. CONFLICT & GAP LOG

1. [NEEDS REVIEW: referenced document not provided — "Exhibit C-1" cited in First Amendment §2(b)].
   Base Lease §4.2's 3% escalation rate is explicitly replaced by First Amendment §2(b), but the
   replacement schedule (Exhibit C-1) was not included in the supplied file. The current escalation
   rate cannot be stated without it.

5. CRITICAL-DATE READINESS NOTE
- Rent & Escalation Schedule: Requires reviewer resolution before calendaring — see Gap Log item 1.
```

## Tips

- Supply amendments and side letters with their execution dates clearly labeled — if dates are embedded only in body text ("entered into as of the date below"), extract and state the date explicitly rather than leaving the model to infer it from signature-block context.
- If you already have a draft abstract, paste its stated values for each provision alongside the source documents and ask the model to check each one against the chain it builds, rather than only building the chain fresh — this catches cases where the abstract's existing value doesn't match what the chain actually supports.
- Treat every "Controlling: UNDETERMINED" and every NEEDS REVIEW item as a to-do before the date goes on the critical-date calendar — this skill is a verification pass, not a replacement for attorney sign-off on options, co-tenancy, or exclusives.
