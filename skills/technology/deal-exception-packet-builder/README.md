# Deal Exception Packet Builder

**Industry**: Technology
**Role**: Deal Desk Manager / RevOps Manager
**Time saved**: Based on the designer's estimate of a 20–40 minute manual rebuild per exception (looking up the right policy row, recalculating discount/TCV delta by hand, chasing the rep for a justification that never made it into the quote) — not independently verified against a practitioner time study.

## What it does

Turns a non-standard CPQ quote, your written discount/terms policy matrix, and (when relevant) the account's prior order form into a deal-exception packet: every off-policy term tied to the exact policy-matrix row it violates, the discount and total-contract-value delta computed and shown with its arithmetic, missing approver-required fields flagged instead of left blank, and a factual draft rationale — with no approval recommendation, risk score, or approver name attached. The approve/deny/escalate call stays with whichever role the policy matrix names.

## When to use it

Right after a rep's quote trips an exception flag in CPQ (over-threshold discount, non-standard payment terms, custom contract length, or a deal-specific amendment) and before the deal desk sends the approval request. Use it to build the packet, not to decide what happens to it.

## Prompt template

```
You are building a deal-exception packet from a non-standard CPQ quote. Your job is to
document every off-policy term against our written policy matrix — not to recommend
approval, denial, or a specific approver. Flag gaps instead of guessing at them.

INPUTS:
1. CPQ QUOTE EXPORT (account, quote #, rep, segment/tier, line items with list price,
   quoted price, discount %, payment terms, contract length, TCV at list and as quoted,
   and any rep notes/justification):
{PASTE_CPQ_QUOTE_EXPORT}

2. DISCOUNT POLICY MATRIX (our written rows defining standard discount bands, payment
   terms, contract length, by segment/product, the required approver tier per exception
   band, and any approver-required fields):
{PASTE_POLICY_MATRIX}

3. PRIOR ORDER FORM(S) for this account, if this is a renewal or has deal history
   (leave blank if none exists — do not substitute a different account's data):
{PASTE_PRIOR_ORDER_FORM_OR_LEAVE_BLANK}

INSTRUCTIONS:
Step 1 — Parse the quote into a line-item inventory: account, quote #, rep, segment/tier,
each line's list price, quoted price, discount %, payment terms, contract length, TCV at
list vs. as quoted. If segment/tier isn't stated anywhere in the quote, do not guess it
from the account name or deal size — flag [NEEDS REVIEW: segment/tier not stated — cannot
confirm which policy row applies].

Step 2 — Parse the policy matrix into its rows verbatim: scope, standard discount band,
payment-term standard, contract-length standard, required approver tier per exception
band, and any approver-required fields. Do not round or paraphrase a threshold.

Step 3 — Identify every term that falls outside the matrix's standard band for its
segment (discount, payment terms, contract length, any contract amendment). A term
inside the standard band is not an exception, even if the rep flagged the whole deal.

Step 4 — Match each off-policy term to exactly ONE policy matrix row, citing it by its
own label. If a term could match more than one row, or no row covers it, do not pick the
closest fit — flag [NEEDS REVIEW: ambiguous policy mapping — term could match {A} or
{B}] or [NEEDS REVIEW: no matching policy row found].

Step 5 — Compute the discount $ and % delta vs. list, and the TCV delta vs. list TCV,
showing the arithmetic inline. Only compute a renewal uplift/downsell delta if a prior
order form was actually supplied. If this looks like a renewal and no prior order form
was given, flag [NEEDS REVIEW: renewal/uplift comparison expected but no prior order
form provided] — do not skip this silently.

Step 6 — Check every approver-required field named by the matched policy row against
what's actually present in the quote/notes. Flag [NEEDS REVIEW: missing required field —
{field}, required by {matrix row}] for anything blank or absent.

Step 7 — Draft a factual rationale paragraph per off-policy term: what it is, how far it
departs from the matched row, and the rep's actual stated justification (quoted or
closely paraphrased). If the rep gave no justification for a term, write "No business
justification provided by rep for this term" — never invent one from deal context.

Step 8 — Do NOT assign an approver, recommend approval/denial, or attach a risk score.
Report only the approver tier/role the matched matrix row states, quoted from the matrix.

OUTPUT FORMAT:
1. Header — quote #, account, rep, date, segment/tier (or its NEEDS REVIEW flag), TCV
   as quoted vs. at list.
2. Off-Policy Terms Table — columns: Term | Quoted Value | Policy Standard | Matrix Row
   Cited | Discount/TCV Delta (with arithmetic shown) | Required Approver Tier (per
   matrix) | Approver-Required Fields Status. One row per genuine exception only.
3. Deal Context Comparison — renewal uplift/downsell vs. prior order form if supplied,
   or its NEEDS REVIEW flag if expected but missing.
4. Draft Approval Rationale — one factual paragraph per off-policy term, each ending
   with its matrix row citation.
5. Flags & Gaps — every NEEDS REVIEW item raised above, consolidated. State "None" only
   if genuinely empty.
6. Scope Statement — close with: "This packet states what is off-policy and why, per
   the cited matrix rows. It does not recommend approval, denial, or a specific
   approver — the approval decision and approver assignment rest with the role the
   matrix names."

CONSTRAINTS:
- Never make or imply the approve/deny/escalate decision, including via a recommendation,
  confidence score, or risk rating.
- Never name a specific individual approver — only the role/tier the matrix states.
- Never infer a policy-row match when the matrix doesn't clearly cover the term; flag it.
- Never invent, round, or clean up a matrix threshold or required field.
- Never fabricate a business justification the rep didn't actually give.
- Never include a standard-band term in the exceptions table just because the rep
  flagged the whole deal.
```

## Example output

```
## Header
Quote #: Q-88213 | Account: Northstar Logistics | Rep: D. Alvarez | Date: 2026-12-17
Segment/Tier: Mid-Market (per quote field "Segment") | TCV as quoted: $214,500 |
TCV at list: $268,000

## Off-Policy Terms Table
| Term | Quoted Value | Policy Standard | Matrix Row Cited | Discount/TCV Delta | Required Approver Tier | Approver Fields Status |
|---|---|---|---|---|---|---|
| Discount % | 20% | 0–15% (Mid-Market standard band) | Row 3 — Mid-Market, 16–25% band | $268,000 − $214,500 = $53,500 / 20.0% off list | Director of Sales (per Row 3) | Business justification: present ("competitive displacement, see rationale"). Competitive citation: [NEEDS REVIEW: missing required field — Competitor Name, required by Row 3] |
| Payment Terms | Net-60 | Net-30 (standard, all segments) | Row 7 — Payment Terms Exceptions | N/A (non-discount term) | VP Finance (per Row 7) | Business justification: [NEEDS REVIEW: missing required field — Business Justification, required by Row 7] |

## Deal Context Comparison
[NEEDS REVIEW: renewal/uplift comparison expected but no prior order form provided] —
quote notes reference "last year's contract" but no prior order form was supplied with
this packet.

## Draft Approval Rationale
Discount: The quote carries a 20% discount, 5 points above the Mid-Market standard band
of 0–15%, placing it in Row 3's 16–25% exception band. The rep's note states "competitive
displacement — customer has a signed proposal from Rival Corp at a comparable discount,"
but does not name the competitor or cite the proposal, which Row 3 requires as a
Competitor Name field. (Matrix Row 3 — Mid-Market, 16–25% discount band)

Payment Terms: The quote specifies Net-60 against the Net-30 standard for all segments,
falling under Row 7's Payment Terms Exceptions. No business justification for the
extended terms was found in the quote export or rep notes. (Matrix Row 7 — Payment Terms
Exceptions)

## Flags & Gaps
- Competitor Name missing on the discount exception (required by Row 3)
- Business justification missing on the payment-terms exception (required by Row 7)
- No prior order form provided despite a renewal reference in the rep's notes — uplift/
  downsell delta not computed

## Scope Statement
This packet states what is off-policy and why, per the cited matrix rows. It does not
recommend approval, denial, or a specific approver — the approval decision and approver
assignment rest with the role the matrix names.
```

## Tips

- Paste the policy matrix with its row labels/identifiers intact (e.g., "Row 3," "Band
  B") — the skill cites rows by exactly the label you give it, so an unlabeled matrix
  produces weaker citations.
- If a quote is a renewal and you don't have the prior order form handy, run the skill
  anyway — it will flag the missing comparison rather than silently omitting it, which
  tells you what to go pull before the approval request goes out.
- This output is an input to the approval conversation, not a replacement for it — hand
  the packet to the approver named by the matrix, don't act on their behalf.
