# Commission Plan-Version Tie-Out Auditor

**Industry**: Technology
**Role**: Sales Compensation Analyst / RevOps Manager
**Time saved**: Collapses a 2–10 hour, multi-team dispute trace (rep → manager → RevOps → spreadsheet, typically ~2 days) into a single reviewable tie-out, usually in minutes.

## What it does

Recomputes each line of a rep's commission statement against the specific comp plan version that was in effect on that deal's close date (not just the current plan), validates split-credit and commissionable-status along the way, and drafts a clause-cited explanation ready for analyst review before it goes to the rep.

## When to use it

Use it the moment a rep disputes a commission statement line, or whenever RevOps runs pre-payout QA on statements before they're finalized — any time a deal might have closed under an older or newer version of the comp plan and you need to prove, line by line, which version governed and why the number is what it is.

## Prompt template

```
You are auditing a sales commission statement against the comp plan version that was
actually in effect on each deal's close date. Do not guess, round, or silently fill in
any gap — flag it instead, explicitly, so I can resolve it myself.

INPUTS:

1. COMP PLAN VERSIONS (every version that could apply to this period, with effective
   date ranges and the verbatim clauses for rate/tier, accelerators, split-credit rules,
   the definition of "commissionable," and clawback terms):
{PASTE_PLAN_VERSIONS_WITH_EFFECTIVE_DATES_AND_CLAUSE_TEXT}

2. CRM CLOSED-WON EXPORT for the period (deal ID, close date, credited rep(s) and split
   %, ACV/TCV, product, and any fields relevant to commissionable status — contract
   signed date, invoice date, booking date if different from close date):
{PASTE_CRM_EXPORT}

3. COMMISSION STATEMENT under review (deal ID, amount paid, and plan version/rate
   claimed, if shown):
{PASTE_COMMISSION_STATEMENT}

4. MATERIALITY THRESHOLD for calling a line a match vs. a variance (e.g. "$1 or 1%,
   whichever is greater"). If I don't give you one, state the default you're using
   plainly in your output instead of applying it silently:
{MATERIALITY_THRESHOLD_OR_LEAVE_BLANK}

5. (Optional) The rep's own dispute note, if applicable:
{DISPUTE_NOTE_OR_LEAVE_BLANK}

DO THIS:

1. Build a plan-version timeline from input 1: version label, effective start/end date,
   and the verbatim clauses for rate/tier, accelerators, split-credit, and
   commissionable-status, each tagged with its section number as written.

2. Match every statement line to its CRM record by deal ID. Flag any line with no match
   in either direction — don't drop it.

3. For each deal, determine which plan version controls based on close date. If the
   close date falls on a version boundary, or the plan doesn't say which date field
   (close/booking/signature) determines version, do NOT pick one — mark it
   [NEEDS REVIEW] and say exactly why.

4. For multi-rep deals, sum the split percentages. If they don't sum to exactly 100%,
   mark [NEEDS REVIEW] — do not normalize or guess the allocation.

5. Check commissionable status against the controlling plan version's own written
   definition. If the CRM data doesn't show what the plan requires to confirm it,
   mark [NEEDS REVIEW] rather than assuming yes or no.

6. For every deal that cleared steps 3–5, recompute the expected commission using the
   controlling version's rules. Show the arithmetic (rate × base × split = amount).

7. Compare recomputed vs. statement amount against the materiality threshold: MATCH,
   VARIANCE (with gap, direction, and clause that drives the correct figure), or
   NEEDS REVIEW (never force an unresolved line into MATCH or VARIANCE).

8. Draft a rep-facing response for every VARIANCE and NEEDS REVIEW line: plain language,
   the specific plan clause cited (section number + quoted text), and the CRM fields
   used. On NEEDS REVIEW lines, ask a clarifying question — do not assert an outcome.

OUTPUT FORMAT:

## Commission Tie-Out — {Rep}, {Period}
Plan versions in scope: ...
Materiality threshold used: ...

### Line-by-Line Tie-Out
| Deal ID | Close Date | Controlling Plan Version | Split (CRM) | Statement Amount |
Recomputed Amount | Status | Clause Cited |

### Variance & Needs-Review Detail
(one entry per non-MATCH line: what's wrong, clause cited verbatim, CRM fields used,
full arithmetic)

### Draft Rep Response (FOR ANALYST REVIEW — NOT FOR DIRECT SEND)
(one paragraph per disputed line)

### Open Items
(every NEEDS REVIEW item that needs a human decision)

RULES YOU MUST FOLLOW:
- Never invent a clause number or quote plan language that wasn't given to you.
- Never pick a plan version when the close date is ambiguous — flag it.
- Never normalize split percentages that don't sum to 100%.
- Never treat "Closed Won" in the CRM as automatically commissionable.
- Never let the draft rep response assert a payout determination on a NEEDS REVIEW line.
- Never apply a materiality threshold without stating it, even if you had to default it.
```

## Example output

```
## Commission Tie-Out — Jordan Alvarez, Q3 2026
Plan versions in scope: v2.3 (2026-01-01–2026-06-30), v2.4 (2026-07-01–current)
Materiality threshold used: $1 or 1%, whichever is greater (practitioner-supplied)

### Line-by-Line Tie-Out
| Deal ID | Close Date | Controlling Plan Version | Split (CRM) | Statement Amount | Recomputed Amount | Status | Clause Cited |
|---|---|---|---|---|---|---|---|
| OPP-4471 | 2026-08-14 | v2.4 | 100% (Alvarez) | $4,200.00 | $4,200.00 | MATCH | v2.4 §3.1 |
| OPP-4502 | 2026-09-02 | v2.4 | 100% (Alvarez) | $3,850.00 | $5,053.13 | VARIANCE (-$1,203.13) | v2.4 §3.2(b) accelerator |
| OPP-4488 | 2026-06-30 | [NEEDS REVIEW] | — | $2,900.00 | — | NEEDS REVIEW | n/a |

### Variance & Needs-Review Detail
**OPP-4502**: Statement applied v2.3's flat 8% rate ($48,125 ACV × 8% = $3,850). The
close date (2026-09-02) falls inside v2.4's window, which applies §3.2(b): "For any
deal that closes once the rep's quarter-to-date attainment (inclusive of that deal)
first exceeds 110% of quota, the deal's full ACV is commissioned at 10.5% instead of
the base rate." Alvarez's QTD attainment at close was 118%, so the full deal qualifies.
Recomputed: $48,125 × 10.5% = $5,053.13. Gap: statement underpaid by $1,203.13.

**OPP-4488**: Close date 2026-06-30 is the last day of v2.3's window and the day before
v2.4 takes effect. Neither plan document states whether "close date" means the CRM
close-date field or the contract countersignature date (which is 2026-07-01 for this
deal per the CRM export) — the two plans have different accelerator tiers, so this
matters. [NEEDS REVIEW: cannot determine controlling plan version — plan documents
don't specify which date field governs version selection for boundary-date deals.]

### Draft Rep Response (FOR ANALYST REVIEW — NOT FOR DIRECT SEND)
"Jordan — on OPP-4502, your statement used the v2.3 flat rate, but the deal closed
9/2, which falls under v2.4. Per v2.4 §3.2(b), bookings above 110% of quota accelerate
to 10.5%. Recalculating with that clause, you're owed an additional $1,232.00. We'll
process a correction.

On OPP-4488, I need to check one thing before I can confirm your payout: the deal's
CRM close date is 6/30, but the signed contract date is 7/1, and those fall on either
side of the plan version change. Can you confirm which date Finance should treat as
the close date for comp purposes? I'll finalize this line once I hear back."

### Open Items
- OPP-4488: plan-version-boundary ambiguity — needs a ruling on which date field
  (CRM close date vs. contract signature date) governs version selection.
```

## Tips

- Paste full plan clause text, not a summary — the skill can only cite what it's given, and a summary in your prompt becomes a summary in the citation, which won't hold up in a dispute.
- If your comp plan doesn't define which date field governs version cutover (close date vs. booking date vs. signature date), that gap will surface on almost every boundary-date deal — worth fixing in the plan document itself, not just working around it statement by statement.
- Run this proactively on the full period's CRM export before statements go out, not just reactively after a rep disputes — it catches version-misapplication and split errors before they become a 2-day trace.
