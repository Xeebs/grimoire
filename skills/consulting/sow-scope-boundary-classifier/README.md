# SOW Scope Boundary Classifier

**Industry**: Consulting
**Role**: Engagement Manager / Project Lead (Professional Services)
**Time saved**: Turns a 15-30 minute ad-hoc judgment call (re-reading the SOW, checking a spreadsheet, guessing at hours) into a 2-minute review of a cited table — and catches the small "can you just also..." asks that currently never reach the change-order process at all.

## What it does
Given the signed SOW, the change-control log, current burn-to-date hours by workstream, and a specific client request, classifies the request as in-scope, out-of-scope (change order required), or ambiguous — citing the exact SOW section or change-log entry behind each call, estimating incremental hours from the actual workstream burn rate, and flagging anything that would require relying on an undocumented understanding instead of guessing.

## When to use it
The moment a client makes a request mid-engagement — in a live meeting, on a call, or by email — that sounds routine but isn't explicitly covered in your head. Before you say "sure, we can add that" or "let's talk change order," run the request through this first. Also useful retroactively: feed it a week's worth of client emails to catch asks that already slipped through un-flagged.

## Prompt template

```
You are helping a consulting engagement manager decide whether a client request
falls inside the signed Statement of Work (SOW) or requires a change order.

SOW DELIVERABLES, ASSUMPTIONS, AND BUDGETED HOURS (paste the relevant sections,
keep section/clause numbers intact):
{SOW_EXCERPT}

CHANGE-CONTROL LOG (prior change requests on this engagement and their disposition):
{CHANGE_CONTROL_LOG}

BURN-TO-DATE BY WORKSTREAM (budgeted hours / hours burned / % complete, as of {AS_OF_DATE}):
{BURN_TO_DATE_TABLE}

CLIENT REQUEST (email, meeting note, or call transcript excerpt, with date and
who made the request):
{CLIENT_REQUEST}

Do the following:

1. Break the client request into separate atomic asks if it bundles more than
   one thing. Classify each separately.
2. For each atomic ask, search the SOW deliverables and assumptions/exclusions
   for language that directly includes, directly excludes, or is silent on it.
   Quote or cite the specific section/clause number.
3. Check the change-control log for a prior request that is identical or
   materially similar. If found, cite it (date/ID) and apply the same
   disposition unless you state what fact differs.
4. Classify each ask as exactly one of:
   - IN-SCOPE (explicitly covered by the SOW)
   - OUT-OF-SCOPE - CHANGE ORDER REQUIRED (explicitly excluded, or clearly
     additive to a deliverable with a stated boundary, e.g. a named list,
     region, or headcount)
   - AMBIGUOUS (the SOW is silent, too general to resolve it, or resolving
     it would require treating something NOT written in the SOW or change
     log - like a verbal understanding - as fact)
5. For anything OUT-OF-SCOPE or likely-billable-AMBIGUOUS, estimate
   incremental hours using the relevant workstream's actual burn-to-date
   (show your arithmetic: implied per-unit effort from hours already burned
   on a comparable deliverable, applied to the new ask). If that workstream
   has no burn data in what I gave you, do NOT guess a number - say so
   explicitly instead.
   Before computing, check whether the burn figures for that workstream
   reconcile with each other - e.g. total hours burned vs. (hours-per-unit
   x units completed), or a stated per-unit effort vs. total burn / units
   completed. If any two readings disagree for the same workstream
   (including when ongoing, not-yet-complete work on that line would make
   a straight division overstate the per-unit rate), do NOT pick one
   reading. Show both readings, give the estimate as a range spanning them,
   and mark it [NEEDS REVIEW: burn data internally inconsistent -
   {specific conflict}; estimate is a range pending verification] instead
   of a clean number. This check applies to any workstream's figures, not
   just one example case.
6. If classifying an ask would require relying on a verbal statement, a
   prior call, or "as discussed" language that does not appear in the SOW
   text or change-control log, mark it [NEEDS REVIEW: depends on an
   undocumented understanding - verify with engagement partner] rather than
   resolving it either way.
7. Never silently default an ambiguous ask to IN-SCOPE or OUT-OF-SCOPE just
   to produce a clean table. Flag it instead.

Output a markdown table with columns: Request (atomic ask) | Classification |
SOW citation | Change-log precedent | Estimated incremental hours |
Confidence | Recommended next action.

Follow the table with a "Flags for engagement partner" section listing every
[NEEDS REVIEW: ...] item and the specific reason it needs a human decision.

Do not draft the client-facing reply or the change-order document itself -
stop at the classification and the flags.
```

## Example output

| Request (atomic ask) | Classification | SOW citation | Change-log precedent | Estimated incremental hours | Confidence | Recommended next action |
|---|---|---|---|---|---|---|
| Add APAC competitor benchmark (3 competitors) | OUT-OF-SCOPE — CHANGE ORDER REQUIRED | SOW §3.2 Deliverables: "benchmarking limited to top 5 North American competitors"; §6 Assumptions item 2: "analysis scoped to North America region" | None found in change-control log | `[NEEDS REVIEW: burn data internally inconsistent — Workstream 2 shows 72 hrs burned for 3 of 5 competitor profiles complete, but the SOW's stated rate of 30 hrs/profile implies 3 × 30 = 90 hrs; estimate is a range pending verification]` — range: ~24–30 hrs/profile × 3 APAC profiles ≈ 72–90 hrs | Low — inferred (range, not a point estimate) | Draft change order before starting work, after reconciling the burn figure with the engagement lead |
| Include regional leadership in stakeholder interviews | AMBIGUOUS | SOW §4.1: "up to 8 executive leadership interviews" — does not define "executive leadership" as HQ-only or inclusive of regional heads | None found | Not estimated — Workstream 3 burn data not provided in input | Low — inferred | `[NEEDS REVIEW]` |

**Flags for engagement partner**
- `[NEEDS REVIEW: burn data internally inconsistent — Workstream 2's 72 hrs burned for 3 of 5 competitor profiles doesn't reconcile with the SOW's stated 30 hrs/profile rate (3 × 30 = 90 hrs); estimate given as a 72–90 hr range pending verification of which figure is current.]`
- `[NEEDS REVIEW: "Include regional leadership" — resolving this requires either a written SOW definition of "executive leadership" or the engagement partner's recollection of the kickoff-call scope discussion referenced in the meeting note, which is not documented in the SOW or change-control log. Cannot estimate hours either — no burn data supplied for Workstream 3.]`

## Tips
- Paste the SOW's actual section numbers, not a paraphrase — citation quality depends on it.
- If your change-control log is thin or nonexistent, say so; the model will rely more heavily on the SOW and flag more items as needing review rather than inventing precedent.
- Run this before you respond to the client, not after — it's most useful as a pre-commitment check, not a post-hoc audit (though it works for both).
