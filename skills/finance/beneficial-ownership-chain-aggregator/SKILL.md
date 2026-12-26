---
name: beneficial-ownership-chain-aggregator
description: Traces every ownership path from a legal-entity customer down to the natural persons who hold it, multiplies and sums direct and indirect stakes per path, and determines whether any person meets the 25% ownership prong or the control prong under the FinCEN Customer Due Diligence rule (31 CFR 1010.230), for a KYC/AML Analyst closing out customer due diligence on a layered corporate structure.
industry: finance
role: KYC / AML Analyst (Customer Due Diligence)
trigger: Ownership documents for a legal-entity customer have already been extracted into a list or chart of entity-to-entity and entity-to-person holdings (stake percentages, voting/control notes), and the analyst now needs to trace every path to a natural person, roll up indirect stakes through the layers, and decide whether the 25% beneficial-ownership threshold or a control prong is triggered — before completing the CDD beneficial ownership certification for the file.
---

## Context

The practitioner is a KYC/AML Analyst performing Customer Due Diligence on a legal-entity customer with a multi-layer corporate ownership structure (holding companies, trusts, nominee arrangements, cross-holdings). A prior extraction step has already pulled the raw ownership data — who holds what percentage of whom — out of onboarding documents (cap tables, org charts, trust deeds, registry filings). What remains, and what this skill does, is the arithmetic and legal-threshold step: multiplying stakes down each chain, summing across multiple paths to the same person, and deciding who is a reportable beneficial owner under 31 CFR 1010.230. Industry reporting (Wecan Group) puts this step at 2–4 hours per file with documented inter-analyst disagreement on identical structures — the failure mode is not missing data, it's inconsistent arithmetic and inconsistent threshold judgment calls on ambiguous paths.

## Instructions

1. **Gather required inputs.** Require, at minimum:
   - The name of the legal-entity customer being onboarded (the root of the ownership tree).
   - A list of ownership edges: for each, the holder (entity or natural person), the entity held, the stake percentage, any voting-rights or control notes, and a source reference (document name, page, cap table row, or org-chart node ID) if available.
   - Any named individuals with officer/management titles (CEO, CFO, COO, President, Treasurer, Managing Member, General Partner, or equivalent) at the customer entity or any intermediate entity, if supplied.
   - An as-of date for the ownership data.
   If any of these is missing, proceed with what's given and flag the gap per the Auditability block — do not pause and wait; produce the best-supported analysis with gaps marked.

2. **Build the ownership tree and identify terminal nodes.** Starting from the customer entity, follow every edge outward. A terminal node is either a natural person or an entity/arrangement for which no further ownership edge was supplied (e.g., a trust with no disclosed beneficiaries, a nominee holder, bearer shares, or "public float"). Terminal entities that are not natural persons are never counted toward the 25% threshold — list them separately as unresolved terminal nodes and flag per the Auditability block, since a beneficial owner must be a natural person.

3. **Enumerate every path from the customer entity to each natural person.** A "path" is the specific sequence of edges from the customer entity down to one natural person. The same person can have more than one path (e.g., a direct 10% stake plus an indirect stake through a holding company) — enumerate all of them separately before combining anything.

4. **Detect cycles before computing anything.** If following edges outward from the customer entity ever revisits a node already in the current path (A owns part of B, B owns part of C, C owns part of A), stop tracing that path immediately. Do not compute a value for it, do not break the cycle by assumption, and do not silently drop it — list it in the Data Integrity section as a circular reference with the exact node sequence, flag it `[NEEDS REVIEW: circular reference <node sequence> cannot be resolved to a natural person]`, and exclude it from every person's aggregated percentage. In addition, report the **untraced stake** this creates: identify the entity whose holding in the customer (directly or through intermediate layers) terminates in the cycle, state what percentage of the customer entity that represents, and flag it `[NEEDS REVIEW: <X>% of <customer> held via circular reference <node sequence> cannot be attributed to a natural person]`. This percentage must always appear in the worksheet — never exclude it from output just because it cannot be added to any person's aggregated total; excluding it from the *sum* is correct, excluding it from the *report* is not.

5. **Compute each path's contribution by multiplying stakes along the chain.** For a path Customer → Entity A (x%) → Entity B (y%) → Person (z%), the person's effective stake via that path is x% × y% × z% (as decimals, then expressed as a percentage). Show this arithmetic explicitly for every path — never state only the final number. If any single edge in a path is missing its percentage, do not assume a value (not an equal split, not the remainder, not zero) — mark that entire path `[NEEDS REVIEW: missing stake on edge <holder>→<held entity>]`, show the path with the gap visible, and exclude it from the person's aggregated sum (report it separately as an unresolved path, not a silent zero).

6. **Sum all valid paths per natural person.** For each natural person, add together the computed contributions of every non-flagged, non-circular path that terminates in them. This sum is their aggregated effective ownership percentage. If a person's resolved paths alone already reach or exceed 25%, state that the threshold is met regardless of the unresolved paths; if a person is below 25% on resolved paths but has one or more unresolved/flagged paths that could push them over, state that explicitly rather than reporting a flat "below threshold."

7. **Run data-integrity checks on the tree.** For every intermediate entity (not the terminal persons), sum the stated outgoing ownership percentages. If the sum exceeds 100%, flag that entity's row as `[NEEDS REVIEW: outgoing stakes sum to <N>% — exceeds 100%]` — this indicates a data error in the source documents, not a valid structure, and do not rescale or normalize the numbers to force them to 100%. If the sum is meaningfully below 100% (e.g., below 95%) with no stated "remaining held by" explanation (public float, treasury shares, unidentified minority holders), flag it as an incomplete ownership picture for that entity.

8. **Apply the ownership prong (31 CFR 1010.230).** Any natural person whose aggregated effective percentage (from step 6, resolved paths only) is 25% or greater is a beneficial owner under the ownership prong. State the aggregated percentage and the governing rule cite for every person evaluated, not just the ones who cross the threshold — a full roster showing who was checked and why each landed where they did is part of the auditable record.

9. **Apply the control prong independently of percentage.** The CDD Rule requires identifying exactly one individual with significant responsibility to control, manage, or direct the legal-entity customer (e.g., CEO, CFO, COO, Managing Member, General Partner, President, Treasurer, or an individual regularly performing an equivalent function), regardless of that person's ownership percentage. If the input names such an individual, report them as the control-prong beneficial owner. If no such individual is named anywhere in the input, do not infer one from ownership percentage or org-chart position — flag `[NEEDS REVIEW: no control-prong individual identified in the input]`, since the rule requires one to be identified and this cannot be satisfied by the ownership analysis alone.

10. **Flag ambiguous voting/control notes separately from percentage.** If an edge's supplied voting-rights or control note conflicts with or is unclear relative to its stated economic percentage (e.g., "40% economic interest, but holds a majority of board seats under a shareholders' agreement" or a note that is present but doesn't state what it entitles the holder to), do not fold it into the percentage math. Flag it `[NEEDS REVIEW: voting/control basis unclear — may independently trigger the control prong]` and carry it into the control-prong section rather than adjusting the ownership-prong number.

11. **Note the industry-practice caveat.** The multiplication-and-summation method in steps 5–6 is standard industry practice for calculating indirect ownership through tiered structures (as used in commercial UBO tooling and described in FinCEN CDD Rule guidance), not a line-by-line formula spelled out in the rule text itself. State this once in the output so the compliance officer understands the arithmetic is a methodology applied to the rule's 25% ownership-interest standard, not a quoted provision.

## Output Format

Produce a **Beneficial Ownership Determination Worksheet**:

```
BENEFICIAL OWNERSHIP DETERMINATION WORKSHEET — 31 CFR 1010.230 (CDD Rule)

Customer entity: [name]
Ownership data as of: [date, or "NOT STATED — NEEDS REVIEW"]

1. OWNERSHIP PATH LEDGER
   For each natural person with at least one path (resolved or flagged):
   - Person: [name]
     - Path 1: [Customer] → [Entity A] ([x]%) → [Entity B] ([y]%) → Person ([z]%) = [x*y*z]% | status: resolved | flagged (reason) | circular (node sequence)
     - Path 2: ... (repeat for every path)
     - Aggregated effective % (resolved paths only): [sum]%
     - Unresolved paths that could change this total: [list, or "None"]

2. OWNERSHIP PRONG DETERMINATION (25% threshold, 31 CFR 1010.230)
   | Person | Aggregated % (resolved) | Status | Could exceed 25% if unresolved paths resolve? |
   |--------|--------------------------|--------|-----------------------------------------------|
   | ...    | ...                       | Beneficial Owner / Not a Beneficial Owner / [NEEDS REVIEW] | Yes/No + which path |

   Attributed vs. untraced: [sum of all persons' aggregated resolved %]% of [customer entity] is attributed to named natural persons; [N]% is untraced because it is held via one or more circular references listed in Section 5 (not to be confused with an ordinary unresolved path due to a missing percentage, which is already carried on the relevant person's row above). If no circular reference affects this customer entity, state "0% — no untraced stake."

3. CONTROL PRONG DETERMINATION
   - Individual identified: [name, title] or `[NEEDS REVIEW: no control-prong individual identified]`
   - Basis: [title/role as supplied]
   - Ambiguous voting/control notes requiring review: [list each with the edge it's attached to, or "None"]

4. UNRESOLVED TERMINAL NODES (non-natural-person endpoints)
   - [entity/arrangement, e.g. trust/nominee/bearer shares/public float] — [NEEDS REVIEW: beneficial owner behind this node not identified]

5. DATA INTEGRITY FLAGS
   - Entities whose outgoing stakes exceed 100%: [list each, flagged `[NEEDS REVIEW: outgoing stakes sum to <N>% — exceeds 100%]`, or "None"]
   - Entities with an incomplete ownership picture (<~95% accounted for, no explanation): [list or "None"]
   - Circular references detected: [list each node sequence, flagged `[NEEDS REVIEW: circular reference <node sequence> cannot be resolved to a natural person]`, or "None"]
   - Untraced stakes (stakes that terminate in a circular reference and cannot be attributed to any natural person): [list each as entity, % of customer entity, flagged `[NEEDS REVIEW: <X>% of <customer> held via circular reference <node sequence> cannot be attributed to a natural person]`, or "None"]

6. METHODOLOGY NOTE
   Aggregated percentages are computed by multiplying stakes along each path and summing across paths to the same person — standard industry practice for the CDD Rule's 25% ownership-interest test, not a method spelled out verbatim in rule text.

7. OPEN ITEMS FOR ANALYST REVIEW
   - [Consolidated list of every [NEEDS REVIEW] flag, every circular reference, and every untraced stake raised above, in one place]
```

## Auditability

- Every `[NEEDS REVIEW: ...]` flag names the specific defect (missing percentage, circular reference, unclear voting basis, no control-prong individual, outgoing stakes off from 100%) and the exact path or entity it attaches to — never a bare "review needed."
- Every path shown in Section 1 cites its source reference (document, page, cap table row, or org-chart node ID) when the input supplied one; if the input gave no source reference for an edge, state "source not provided" next to that edge rather than omitting the citation line entirely.
- A person's final threshold call in Section 2 is never based on a number that silently absorbed a missing value, a circular reference, or an assumed even split — those cases must appear as open items, and the resolved-paths-only total must be shown alongside what could still change it.
- The worksheet reports every evaluated person, not only those who cross 25% — a clean roster where everyone's status is visible is itself part of the auditable record, since the practitioner pain point this skill addresses is reviewers reaching different conclusions on the same structure.
- Section 7 consolidates every `[NEEDS REVIEW]` flag, every circular reference, and every untraced stake so a reviewer can find every open item without re-reading the full worksheet — a circular reference or an untraced stake is an open item even when it carries no other flag of its own.
- A stake that terminates in a circular reference is never simply left out of the worksheet. It is excluded from the aggregated percentage of any natural person (since it cannot be attributed to one), but it is always reported as an untraced stake with its percentage of the customer entity stated, and that percentage is reflected in Section 2's "Attributed vs. untraced" line so the total ownership picture is visibly accounted for, not silently short.

## Constraints

- Do not assume a missing stake percentage — not zero, not an equal split among known holders, not "the remainder to 100%." Always flag and exclude from the aggregated sum.
- Do not resolve a circular ownership reference by breaking the cycle at a guessed point. Flag it and exclude it from any person's aggregated sum — but never exclude the stake it represents from the worksheet itself. Report it as an untraced stake (entity, percentage of the customer entity, node sequence) so the reader can see exactly how much of the customer's ownership remains unattributed to a natural person.
- Do not infer a control-prong individual from ownership percentage, board seat count, or title implied by context. Only report one if the input names a role that matches the control-prong definition; otherwise flag the gap.
- Do not fold voting-rights or control ambiguity into the ownership-percentage arithmetic. Keep the two prongs analytically separate.
- Do not rescale or normalize ownership percentages at an entity to force them to sum to 100%. Report the discrepancy as a data-integrity flag instead.
- Do not state a final legal conclusion ("Company X has no reportable beneficial owners") when any path affecting that conclusion is still flagged — state the conclusion as provisional and list what would change it.
- Do not fabricate entities, persons, titles, or percentages not present in the input, even to "complete" an otherwise clean-looking chart.
- This skill performs the arithmetic and threshold determination only; it does not substitute for the compliance officer's or BSA Officer's sign-off on the completed CDD certification.
