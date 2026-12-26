# Contract Precedence Conflict Mapper

**Industry**: Legal
**Role**: Commercial Contracts Counsel / Contract Manager (SaaS and services)
**Time saved**: ~1.5-3 hours per deal packet (manually re-reading each document's precedence/entire-agreement clause, cross-checking every shared term by hand across the MSA, order form, DPA, and SLA, and tracing whether negotiated order-form protections actually survive the MSA's standing language) condensed into one structured pass.

## What it does

Given a customer's MSA, order form(s), DPA, and SLA, this prompt extracts each document's precedence/conflict clause with citations, validates that cross-references between documents actually point to sections that exist, builds a term-by-term conflict matrix for terms that appear in two or more documents, and determines which document governs each conflict under the hierarchy the documents themselves state — flagging, rather than guessing at, any document with no precedence clause, any broken cross-reference, or any case where the documents' own precedence clauses contradict each other.

## When to use it

At signature or renewal of a multi-document SaaS/services deal packet, or whenever a dispute, audit, or internal question surfaces a term that seems to read differently across two of the governing documents. This is specifically for the gap *between* documents — not a substitute for reviewing any single document against your playbook, and not for first-draft negotiation of a single document in isolation.

## Prompt template

```
You are helping me determine which document governs when terms conflict across a customer
contract packet (MSA, order form(s), DPA, SLA). Follow these steps precisely and do not
skip the flagging requirements — I need gaps and conflicts surfaced, not silently resolved.

MASTER SERVICES AGREEMENT (MSA) — full text or at minimum its precedence/entire-agreement
clause and any section other documents cross-reference:
{PASTE_MSA_TEXT}

ORDER FORM(S) — full text of each, including any "notwithstanding the MSA" language:
{PASTE_ORDER_FORM_TEXT(S)}

DATA PROCESSING AGREEMENT (DPA) — full text or at minimum its precedence clause:
{PASTE_DPA_TEXT}

SERVICE LEVEL AGREEMENT (SLA) — full text or at minimum its precedence clause and the
section of the MSA/order form that incorporates it:
{PASTE_SLA_TEXT}

SPECIFIC TERM(S) ALREADY SUSPECTED TO CONFLICT (optional — leave as "none, scan broadly"
if you want a full scan):
{E.G. "LIABILITY CAP" OR "NONE, SCAN BROADLY"}

Do the following, in order:

1. For every document I gave you, quote and cite (section number) its precedence clause,
   order-of-precedence clause, or entire-agreement clause. If a document has none, say so
   explicitly — do NOT assume a typical hierarchy (e.g., "MSAs usually control") where the
   document itself doesn't say so.

2. Check every cross-reference one document makes to another (e.g., "incorporated into the
   Agreement," "as set forth in Section X of the MSA") against the actual section numbers
   present in the target document's text I gave you. If a referenced section doesn't exist
   in what I pasted, flag it — do NOT guess which section was probably meant.

3. Scan all documents for every term in this category list, regardless of how many of the
   documents actually address it: liability cap, indemnification scope, termination rights,
   data breach notification timeline, data deletion/return timeline, confidentiality
   duration, auto-renewal terms, payment terms, service credits/SLA remedies, security
   standards, governing law/venue, and assignment/change-of-control rights. Include any term
   I named above. For each term, record every document and section that states a value for
   it — INCLUDING a term that only one document addresses. Do NOT drop single-document terms;
   they still get a row in the Conflict Matrix in step 7 below, marked "No — only stated in
   one document," so I can see what's undisputed versus what no other document ever covers.

4. For each term, classify it as: (a) a genuine conflict if it appears in 2+ documents and
   the stated values cannot both apply to the same scope; (b) a compatible scope distinction
   if it appears in 2+ documents but with different, non-contradictory scopes (e.g., a
   narrower, additive cap for a specific claim type alongside a general cap); or (c) a
   single-document term if only one supplied document states a value for it at all. Show
   your reasoning for every (a)/(b) call. Never silently drop a (c) term from the output.

5. Before concluding a term is a genuine, unresolved conflict, check whether the governing
   precedence clause itself has an exception or modification qualifier (e.g., "except as
   permitted under Section 12," "unless the Order Form expressly identifies this Section by
   number"). If so, test the overriding document's actual text against that qualifier's
   stated mechanism. If the overriding document clearly satisfies the mechanism (e.g., it
   expressly cites the section it modifies, exactly as required), classify the term as
   "Yes — validly modified under {doc, §#}" instead of a plain conflict, and show your
   reasoning. If the mechanism isn't clearly satisfied, or its own requirements are
   ambiguous, do NOT assume validity — flag it [NEEDS REVIEW: exception mechanism unclear].

6. For each remaining genuine conflict, apply the precedence clauses from step 1 to
   determine which document governs, and show the chain of reasoning. If the documents' OWN
   precedence clauses contradict each other (e.g., the MSA says it prevails over any order
   form, but the order form says it supersedes all prior and contemporaneous agreements), do
   NOT pick a winner yourself — flag it as [NEEDS REVIEW: precedence clauses conflict] and
   cite both.

7. Do not apply outside legal defaults (later-document-prevails, more-specific-document-
   prevails, contra proferentem) to resolve anything the documents themselves leave
   unresolved — say that's a question for my independent legal judgment instead.

8. Give me the output in this structure: Document Set, Precedence Clauses by Document,
   Cross-Reference Validation, Resolved Hierarchy, Conflict Matrix (with a High/Low
   confidence column, and a row for EVERY category term from step 3 — including
   single-document terms, marked "No — only stated in one document," never omitted), and a
   Needs Review list at the end (say "None" explicitly if there genuinely are none — don't
   just omit the section).

Do not render a legal opinion on enforceability or how a court would resolve an unresolved
conflict — flag it for my judgment instead of guessing. Do not cite a section number you
didn't actually see in the text I gave you.
```

## Example output

```
## Document Set
- MSA: Acme Corp MSA, executed 2024-02-01
- Order Form: Order Form #OF-2026-0417, effective 2026-04-17
- DPA: Acme Corp DPA v2, executed 2024-02-01
- SLA: Exhibit C to the MSA

## Precedence Clauses by Document
| Document | Section | Clause (quoted) | Scope of what it governs |
|----------|---------|------------------|---------------------------|
| MSA | §15.6 | "This Agreement, including all Order Forms executed hereunder, shall govern in the event of any conflict between this Agreement and any Order Form." | All terms |
| Order Form | §9 | "This Order Form, including the Special Terms set forth in Section 7 above, shall supersede any conflicting provision of the Agreement." | All terms in this Order Form, including §7 Special Terms |
| DPA | §1.2 | "In the event of any conflict between this DPA and the Agreement with respect to the processing of Personal Data, this DPA shall control." | Personal Data processing terms only |
| SLA | — | No precedence clause found | — |

## Cross-Reference Validation
| Referencing Document | Reference | Target Section Exists? |
|-----------------------|-----------|--------------------------|
| MSA §11.1 | "as set forth in Exhibit C (Service Level Agreement)" | Yes — SLA is attached as Exhibit C |

## Resolved Hierarchy
[NEEDS REVIEW: no consistent hierarchy for general (non-Personal-Data) terms] — the MSA
(§15.6) claims it governs over any Order Form, while the Order Form (§9) claims it
supersedes the Agreement, including its own §7 Special Terms. These clauses directly
contradict each other on which document controls. For Personal Data processing terms
specifically, the DPA (§1.2) controls over the Agreement and is not contradicted by the
Order Form or MSA — that tier is resolved.

## Conflict Matrix
| Term | Doc A Value (citation) | Doc B Value (citation) | Genuine Conflict? | Governs Under Hierarchy | Confidence |
|------|--------------------------|--------------------------|--------------------|---------------------------|------------|
| Liability cap | "Liability shall not exceed fees paid in the preceding 12 months" — MSA §13.2 | "Notwithstanding Section 13.2 of the Agreement, liability for breach of Section 7 (Special Terms) shall not exceed 2x fees paid" — Order Form §7 | Yes | **[NEEDS REVIEW: precedence clauses conflict — MSA §15.6 vs. Order Form §9]** | Low |
| Data breach notification | "Processor shall notify Customer without undue delay, and in no event later than 72 hours" — DPA §8.3 | Not addressed | No — only stated in one document | DPA §8.3 (uncontested) | High |
| Confidentiality duration | "Confidentiality obligations survive for 3 years post-termination" — MSA §10.1 | Not addressed | No — only stated in one document | MSA §10.1 (uncontested) | High |

(Genuine Conflict? values used above: Yes; No — only stated in one document. A fourth value,
"Yes — validly modified under {doc, §#}", applies instead of a plain conflict when the
governing precedence clause carries its own exception qualifier and the overriding document's
text satisfies it — e.g., a different deal's MSA states "this Agreement governs, except where
an Order Form expressly amends a numbered Section of this Agreement by citing it," and that
deal's Order Form says "Pursuant to Section 9.4 of the Agreement, the data deletion deadline
is shortened to 15 days." Because the Order Form met the exact mechanism the MSA's own
exception required, that term would be reported "Yes — validly modified under Order Form §X"
rather than sent to [NEEDS REVIEW]. Only use that value when the overriding text actually
meets the stated mechanism; otherwise flag [NEEDS REVIEW: exception mechanism unclear].)

## Needs Review
- SLA (Exhibit C) has no precedence clause of its own — relies entirely on the MSA's
  incorporation language in §11.1.
- MSA §15.6 and Order Form §9 state contradictory overall precedence; the liability cap
  conflict cannot be resolved from the documents as supplied.

## Scope Note
This output identifies which document's language governs under the hierarchy stated in
the documents themselves. It is not a legal opinion on enforceability or how a court would
resolve the unresolved conflict — that remains for counsel's independent judgment.
```

## Tips

- Paste precedence and entire-agreement clauses verbatim, not paraphrased — the citation trail is only as reliable as the text you hand over, and a paraphrase before handoff defeats the audit trail this skill exists to produce.
- If an order form contains "notwithstanding the MSA" language, always include the full order form text, not just the pricing table — that override language is exactly where silently-lost protections hide.
- Run this at signature, not just at renewal — a precedence conflict caught before countersignature is a redline; the same conflict caught at a dispute eighteen months later is a liability question.
