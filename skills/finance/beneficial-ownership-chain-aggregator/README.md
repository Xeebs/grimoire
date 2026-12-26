# Beneficial Ownership Chain Aggregator

**Industry**: Finance
**Role**: KYC / AML Analyst (Customer Due Diligence)
**Time saved**: Practitioner reports (e.g. Wecan Group, ["Automating UBO/Beneficial Ownership Verification"](https://wecangroup.ch/blog/automating-ubo-beneficial-ownership-verification)) put this roll-up step at 2–4 hours per file manually, with documented inter-analyst disagreement on identical structures; this template produces a consistent, auditable first pass in minutes, leaving the analyst to verify and sign off rather than re-derive the arithmetic from scratch.

## What it does

Takes an already-extracted list or chart of entity-to-entity and entity-to-person ownership holdings and traces every path from the legal-entity customer down to each natural person, multiplying stakes along each chain and summing across multiple paths to the same person, to determine who meets the 25% ownership prong or the control prong under the FinCEN Customer Due Diligence rule (31 CFR 1010.230).

## When to use it

Use this after ownership documents (cap tables, org charts, trust deeds, registry filings) have already been extracted into raw holder/held-entity/percentage data, and before you complete the beneficial-ownership certification for the file. This is the roll-up-and-threshold step, not the document-extraction step — feed it structured ownership data, not raw PDFs.

## Prompt template

```
You are assisting a KYC/AML Analyst with the beneficial ownership roll-up step of Customer Due
Diligence under the FinCEN Customer Due Diligence rule (31 CFR 1010.230). You will be given
already-extracted ownership data for a legal-entity customer with a multi-layer structure. Do the
arithmetic and threshold determination — do not re-extract or re-interpret source documents beyond
what is given.

CUSTOMER ENTITY: {CUSTOMER_ENTITY_NAME}
OWNERSHIP DATA AS OF: {AS_OF_DATE}

OWNERSHIP EDGES (one per holding — holder, entity held, stake %, voting/control notes, source
reference if available):
{OWNERSHIP_EDGES_LIST}

NAMED OFFICERS/MANAGERS (if any — name, title, entity):
{NAMED_OFFICERS_LIST}

Follow these steps:

1. Build the ownership tree from the customer entity outward. Identify every terminal node —
   either a natural person, or a non-person endpoint (trust with no disclosed beneficiaries,
   nominee, bearer shares, public float) with no further ownership edge supplied. List non-person
   terminal nodes separately and flag them — a beneficial owner must be a natural person.

2. Enumerate every distinct path from the customer entity to each natural person before combining
   anything. The same person may have more than one path (e.g. a direct stake plus an indirect
   stake through a holding company).

3. Before computing any path, check whether tracing it ever revisits a node already in that path
   (a cycle, e.g. A owns part of B, B owns part of C, C owns part of A). If so, stop tracing that
   path, do not compute a value for it, and list it as a circular reference with the exact node
   sequence, flagged NEEDS REVIEW — exclude it from every aggregated sum. Then separately report
   the "untraced stake" this creates: identify the entity whose holding in the customer terminates
   in the cycle, state what percentage of the customer entity that represents, and flag it NEEDS
   REVIEW as well. Never drop this percentage from the output just because it cannot be added to
   any person's total — excluding it from the sum is correct, excluding it from the report is not.

4. For every other path, compute its contribution by multiplying the stake percentages along the
   chain (e.g. 50% x 80% x 100% = 40%). Show this arithmetic explicitly for every path. If any
   single edge in a path is missing its percentage, do NOT assume a value — not zero, not an equal
   split, not "the remainder." Mark that path NEEDS REVIEW, show where the gap is, and exclude it
   from the person's aggregated sum (report it separately, not as a silent zero).

5. For each natural person, sum the contributions of every resolved, non-circular path that
   terminates in them. This is their aggregated effective ownership percentage. If a person is
   below 25% on resolved paths but has unresolved paths that could push them over, say so
   explicitly rather than reporting a flat "below threshold."

6. For every intermediate entity, sum its stated outgoing ownership percentages. If the sum
   exceeds 100%, flag it as a data error — do not rescale or normalize to force 100%. If the sum
   is meaningfully below 100% (e.g. below ~95%) with no stated explanation (public float, treasury
   shares, unidentified minority holders), flag it as an incomplete ownership picture.

7. Apply the ownership prong: any natural person whose aggregated percentage (resolved paths only)
   is 25% or greater is a beneficial owner under 31 CFR 1010.230. Report every person evaluated,
   not just those who cross the threshold.

8. Apply the control prong independently of percentage: the rule requires identifying exactly one
   individual with significant responsibility to control, manage, or direct the customer entity
   (CEO, CFO, COO, Managing Member, General Partner, President, Treasurer, or an equivalent role).
   If the input names such a person, report them. If no one is named anywhere in the input, do NOT
   infer one from ownership percentage or board-seat count — flag that no control-prong individual
   was identified, since the rule requires one regardless of ownership analysis.

9. If any edge's voting/control note conflicts with or is unclear relative to its stated economic
   percentage, do not fold it into the percentage math. Flag it separately as potentially
   triggering the control prong independently.

10. Note once, explicitly, that the multiply-and-sum method is standard industry practice for the
    CDD Rule's 25% ownership-interest test, not a method spelled out verbatim in the rule text.

FLAG EVERY GAP EXPLICITLY. Use the literal marker [NEEDS REVIEW: <specific reason>] for any missing
percentage, circular reference, untraced stake (a stake that terminates in a circular reference and
cannot be attributed to a natural person), unclear voting basis, missing control-prong individual, or
entity-level percentage discrepancy. Never silently assume a value to fill a gap, never drop an
untraced stake from the output just because it has no home in any person's total, and never state a
final determination ("no reportable beneficial owners") while a path or flag that could change it is
still open — state it as provisional and name exactly what would change it.

Produce output in this structure:

BENEFICIAL OWNERSHIP DETERMINATION WORKSHEET — 31 CFR 1010.230 (CDD Rule)

Customer entity: [name]
Ownership data as of: [date, or "NOT STATED — NEEDS REVIEW"]

1. OWNERSHIP PATH LEDGER
   Per natural person: every path shown as [Customer] -> [Entity] (x%) -> ... -> Person (z%) =
   result%, with status (resolved / flagged with reason / circular with node sequence), source
   reference per edge if given ("source not provided" if not), and the person's aggregated
   effective % from resolved paths plus a note on any unresolved paths that could change it.

2. OWNERSHIP PRONG DETERMINATION (25% threshold)
   Table: Person | Aggregated % (resolved) | Status (Beneficial Owner / Not a Beneficial Owner /
   NEEDS REVIEW) | Could exceed 25% if unresolved paths resolve? (Yes/No + which path)

   Then one line: "Attributed vs. untraced" — the sum of all persons' aggregated resolved
   percentages, and the percentage of the customer entity that is untraced specifically because it
   is held via a circular reference (see Section 5). This is distinct from an ordinary unresolved
   path caused by a missing percentage, which is already carried on that person's own row above —
   do not double-count it here. State "0% — no untraced stake" if no circular reference affects
   this customer entity.

3. CONTROL PRONG DETERMINATION
   Individual identified (name, title) or NEEDS REVIEW if none; basis; any ambiguous voting/control
   notes requiring review.

4. UNRESOLVED TERMINAL NODES
   Non-natural-person endpoints (trusts, nominees, bearer shares, public float) with NEEDS REVIEW.

5. DATA INTEGRITY FLAGS
   Entities whose outgoing stakes exceed 100% (each flagged NEEDS REVIEW — "outgoing stakes sum to
   <N>% — exceeds 100%"); entities with an incomplete ownership picture; circular references
   detected (each flagged NEEDS REVIEW with the node sequence); and untraced stakes — any stake
   that terminates in a circular reference and cannot be attributed to a natural person, listed as
   entity, percentage of the customer entity, and a NEEDS REVIEW flag naming the circular
   reference it came from.

6. METHODOLOGY NOTE
   One line noting the multiply-and-sum approach is industry practice, not quoted rule text.

7. OPEN ITEMS FOR ANALYST REVIEW
   Consolidated list of every NEEDS REVIEW flag, every circular reference, and every untraced
   stake raised above — a circular reference or untraced stake belongs here even if nothing else
   flagged it individually.
```

## Example output

```
BENEFICIAL OWNERSHIP DETERMINATION WORKSHEET — 31 CFR 1010.230 (CDD Rule)

Customer entity: Harrow Logistics LLC
Ownership data as of: 2026-11-30

1. OWNERSHIP PATH LEDGER
   Person: Maria Oduya
     - Path 1: Harrow Logistics LLC -> Oduya Family Holdings LLC (100%) -> Maria Oduya (60%)
       = 60% | status: resolved | source: Cap table p.2, row 4
     - Aggregated effective % (resolved paths only): 60%
     - Unresolved paths that could change this total: None

   Person: Tomas Reyes
     - Path 1: Harrow Logistics LLC -> Meridian Capital Partners LP (35%) -> Tomas Reyes (50%)
       = 17.5% | status: resolved | source: Org chart node C3
     - Path 2: Harrow Logistics LLC -> Meridian Capital Partners LP (35%) -> Vantage GP Ltd
       (stake not stated) -> Tomas Reyes | status: [NEEDS REVIEW: missing stake on edge
       Vantage GP Ltd -> Tomas Reyes]
     - Aggregated effective % (resolved paths only): 17.5%
     - Unresolved paths that could change this total: Path 2 — if Vantage GP Ltd's stake in
       Tomas Reyes is disclosed, his total could rise above 17.5%; cannot determine from input
       whether this would cross 25%.

2. OWNERSHIP PRONG DETERMINATION
   | Person        | Aggregated % | Status                  | Could exceed 25%? |
   |---------------|--------------|--------------------------|--------------------|
   | Maria Oduya   | 60%          | Beneficial Owner (Ownership Prong, 31 CFR 1010.230) | N/A — already above |
   | Tomas Reyes   | 17.5%        | [NEEDS REVIEW]           | Yes — Path 2 unresolved |

   Attributed vs. untraced: 0% — no untraced stake. (Tomas Reyes's unresolved Vantage GP Ltd path
   is a missing-percentage gap, not a circular reference, and is already carried on his row above.)

3. CONTROL PRONG DETERMINATION
   - Individual identified: Maria Oduya, Managing Member, Harrow Logistics LLC
   - Basis: Title supplied in org chart
   - Ambiguous voting/control notes requiring review: None

4. UNRESOLVED TERMINAL NODES
   - None

5. DATA INTEGRITY FLAGS
   - Entities whose outgoing stakes exceed 100%: Harrow Logistics LLC — outgoing stakes sum to
     135% (Oduya Family Holdings LLC 100% + Meridian Capital Partners LP 35%)
     [NEEDS REVIEW: outgoing stakes sum to 135% — exceeds 100%]. This is a data-error flag, not an
     incomplete-ownership-picture flag — do not rescale the percentages to force 100%; confirm
     whether these are meant to be separate interest classes with the source cap table and org
     chart before finalizing.
   - Incomplete ownership picture: None
   - Circular references detected: None
   - Untraced stakes: None

6. METHODOLOGY NOTE
   Aggregated percentages are computed by multiplying stakes along each path and summing across
   paths to the same person — standard industry practice for the CDD Rule's 25% ownership-interest
   test, not a method spelled out verbatim in rule text.

7. OPEN ITEMS FOR ANALYST REVIEW
   - Tomas Reyes: missing stake on Vantage GP Ltd -> Tomas Reyes edge; could cross 25% threshold.
   - Harrow Logistics LLC: [NEEDS REVIEW: outgoing stakes sum to 135% — exceeds 100%] — confirm
     interest classes and corrected percentages with source cap table/org chart before finalizing.
```

## Tips

- Feed it structured ownership data (a list of holder / held-entity / percentage / source rows), not a raw scanned org chart image or PDF — run document extraction first, then hand this skill the extracted rows.
- Always include a source reference (document, page, cap table row, org-chart node ID) per edge if you have one. The worksheet's citations are only as good as what you give it, and missing-source edges are called out rather than hidden.
- If two analysts have disagreed on a structure before, run this template on the same input both analysts used and compare the Open Items list — disagreements usually trace back to one analyst silently resolving a flagged path differently than the other, which this format is designed to surface.
