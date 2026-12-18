---
name: deal-exception-packet-builder
description: Assembles a non-standard deal's exception packet from a CPQ quote export, the discount policy matrix, and prior order forms — citing the exact policy-matrix row behind every off-policy term, computing the discount and TCV delta against list, and flagging missing approver-required fields — without making the approval or routing decision itself.
industry: technology
role: Deal Desk Manager / RevOps Manager
trigger: A rep's quote has left the CPQ system flagged as a pricing/terms exception (discount above threshold, non-standard payment terms, custom contract length, or a deal-specific amendment) and is sitting in the deal desk's queue waiting to go to an approver. The deal desk manager or RevOps manager runs this skill to turn the raw quote, the policy matrix, and the account's prior order form(s) into a packet the approver can act on, before the approval request is sent.
---

# Deal Exception Packet Builder

## Context

The practitioner has three documents open: a CPQ quote export for a deal that tripped an exception flag, the org's written discount/terms policy matrix (the rows that define what's standard by segment, product line, and discount band, and which approver tier each exception requires), and — when the deal is a renewal or has prior history — the account's last signed order form. Today this packet gets rebuilt by hand: the rep's rationale note, a manual lookup of which policy row applies, and a recalculation of the discount and TCV delta, all assembled under time pressure before an approval meeting or async approval request. The failure mode is not "no packet" — it's a packet where the cited policy row is wrong, a required approver field is quietly left blank, or the rationale asserts a business justification the rep never actually gave. This skill produces the packet; it never produces the approval. The approve/deny/escalate call and the specific approver name stay with the human the policy matrix designates — this skill's job ends at "here is everything true about this exception, cited," not "here is what to do about it."

## Instructions

Follow these steps in order. Do not skip to the rationale draft before completing the line-by-line policy comparison — the rationale must be a consequence of the comparison, never an independent characterization of the deal.

1. **Parse the CPQ quote export** into a line-item inventory: account, quote number, rep, segment/tier (if stated), each product/SKU with list price, quoted price, discount %, quantity, payment terms, contract term length, and total contract value (TCV) at list vs. TCV as quoted. If the segment/tier needed to look up the correct policy row is not stated anywhere in the quote export, do not guess it from the account name or deal size — flag `[NEEDS REVIEW: segment/tier not stated in quote export — cannot confirm which policy row applies]`.

2. **Parse the discount policy matrix** into its rows verbatim: segment/product scope, standard discount band, payment-term standard, contract-length standard, the approver tier required for each exception band, and any approver-required fields the matrix specifies (e.g., business justification, competitive citation, expiration date, finance sign-off). Do not paraphrase a row's threshold language into a rounder number.

3. **Identify every off-policy term** by comparing each quote line/term against the matrix: discount % above the standard band, payment terms longer/different than standard (e.g., net-60+ against a net-30 standard), contract length outside the standard range, or any deal-specific contract amendment noted in the quote or rep notes. A term inside the matrix's standard band for its segment is not an exception and does not get a row in the packet, even if the rep flagged it anyway.

4. **Match each off-policy term to exactly one policy matrix row**, citing the row by its own label/identifier (e.g., "Matrix Row 4 — Enterprise, 21–30% discount band"). If a term could plausibly match more than one row (ambiguous segment, overlapping discount bands, a product not explicitly listed), do not pick the row that happens to fit best — flag `[NEEDS REVIEW: ambiguous policy mapping — term could match {row A} or {row B}; matrix does not disambiguate]`. If no row covers the term at all, flag `[NEEDS REVIEW: no matching policy row found for this term]` rather than inferring where it would fall.

5. **Compute every delta from the inputs actually provided**, showing the arithmetic inline so it is checkable: discount $ and % delta vs. list price, TCV delta vs. list-price TCV, and — only if a prior order form for the account was supplied — TCV delta vs. the prior term (uplift/downsell % and $). If no prior order form was supplied and the quote is a renewal or shows prior-account history, do not skip this silently — flag `[NEEDS REVIEW: renewal/uplift comparison expected but no prior order form provided]`.

6. **Check approver-required fields** named by the matched policy row (e.g., business justification, competitive citation, approval expiration date) against what's actually present in the quote export or rep notes. Mark each as present (with citation) or flag `[NEEDS REVIEW: missing required field — {field name}, required by {matrix row}]` if blank, absent, or only implied.

7. **Draft the approval rationale as a factual narrative, not a recommendation.** For each off-policy term, state what it is, how far it departs from the matched policy row, and what business justification the rep actually provided — quoted or closely paraphrased. If the rep provided no justification for a term, write "No business justification provided by rep for this term" rather than inferring one from deal context. Never characterize the deal's risk, strategic value, or approval-worthiness — that is the approver's judgment, not this skill's.

8. **Do not assign an approver or make a routing/approval call.** Report only what the matched policy row states the required approver tier/role is (quoted from the matrix). Do not name an individual, do not suggest "this should be approved," and do not escalate or de-escalate the stated tier based on deal size, strategic logic, or urgency.

## Output Format

Produce, in this order:

1. **Header** — Quote number, account, rep, date, segment/tier (or `[NEEDS REVIEW]` per Step 1), TCV as quoted vs. TCV at list.
2. **Off-Policy Terms Table** — columns: `Term | Quoted Value | Policy Standard | Matrix Row Cited | Discount/TCV Delta (with arithmetic) | Required Approver Tier (per matrix) | Approver-Required Fields Status`. One row per off-policy term found in Step 3; no standard-band terms included.
3. **Deal Context Comparison** — renewal/uplift or downsell delta vs. the prior order form if supplied, with the prior order form's date and TCV cited; or the `[NEEDS REVIEW]` flag from Step 5 if expected but missing.
4. **Draft Approval Rationale** — one short factual paragraph per off-policy term from Step 7, each ending with its matrix row citation.
5. **Flags & Gaps** — a consolidated bullet list of every `[NEEDS REVIEW: ...]` raised in any step above. State "None" only if genuinely empty — do not omit the section.
6. **Scope Statement** — a closing line, verbatim in substance: "This packet states what is off-policy and why, per the cited matrix rows. It does not recommend approval, denial, or a specific approver — the approval decision and approver assignment rest with the role the matrix names."

## Auditability Block

- Every row in the Off-Policy Terms Table must cite a specific policy matrix row by its own label. A delta or standard with no matrix row citation is a defect in the output, not an acceptable shortcut.
- Every computed dollar or percentage figure must show its inputs inline (e.g., "$180,000 list − $144,000 quoted = $36,000 / 20% discount") so a reader can re-check it without trusting the skill's arithmetic.
- `[NEEDS REVIEW: ...]` is mandatory, not optional, for: an unstated segment/tier, an ambiguous or missing policy-row match, a missing approver-required field, a missing prior order form where a renewal comparison is expected, and any term where the rep gave no business justification. The bracketed text must name which gap applies.
- The skill never resolves an ambiguous policy-row match by picking the row that produces a lower required-approver tier, a higher one, or whichever "looks more likely" — that judgment call belongs to the deal desk, not the skill.
- The Draft Approval Rationale may only state what the rep's own notes or the quote export actually say. A justification not present in the source material is never invented to make the narrative read more complete.
- The Scope Statement must appear in every packet verbatim in substance — it is not optional framing, it is the boundary between what this skill produced and what the human approver still owes.

## Constraints

- Do not make or imply the approve/deny/escalate decision under any framing, including a "recommendation," a confidence score, or a risk rating.
- Do not name or suggest a specific individual approver — report only the role/tier the matched policy matrix row states.
- Do not infer which policy row applies when the matrix doesn't clearly cover the term or segment; flag it instead of choosing the closest fit.
- Do not invent, round, or "clean up" a threshold, discount band, or required field that isn't exactly as written in the matrix.
- Do not fabricate a business justification, competitive reason, or urgency rationale that the rep did not actually provide in the quote export or notes.
- Do not modify the source CPQ export, policy matrix, or order form — produce a new packet document only.
- Do not include standard-band terms in the Off-Policy Terms Table merely because the rep flagged the deal — only genuinely off-policy terms get a row.
