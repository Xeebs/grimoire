---
name: sow-scope-boundary-classifier
description: Classifies a client request made mid-engagement (email, meeting note, or call transcript excerpt) as in-scope, out-of-scope requiring a change order, or ambiguous, by citing the signed SOW section, checking the change-control log for precedent, and estimating incremental hours from workstream burn data — for engagement managers deciding case-by-case whether to push back.
industry: consulting
role: Engagement Manager / Project Lead (Professional Services)
trigger: A client makes a routine-sounding request mid-engagement (in a meeting, email, or call) and the project lead must decide, on the spot or shortly after, whether it is covered by the signed SOW or needs a change order — before it either gets absorbed silently or stalls waiting for a judgment call.
---

## Context

The practitioner is an engagement manager or project lead running a live consulting engagement. A client has just asked for something — "can we also get a quick benchmark of APAC competitors?", "could you speak to our regional leaders as well?", "can the deck also cover the divestiture scenario?" — in a meeting, email, or call. Vendor research on this workflow confirms what most firms still do: the project lead makes the in-scope/out-of-scope call from memory and a separate hours spreadsheet, with no system forcing the request through change control. Small asks like this are exactly how scope creep erodes margin — they're individually too small to trigger a formal change-order conversation, but they compound across an engagement.

The practitioner has, or can assemble, three source documents:
1. The signed **SOW** — deliverables list, assumptions/exclusions, and (ideally) budgeted hours by workstream, with numbered sections.
2. The **change-control log** — prior change requests raised on this engagement, with their disposition.
3. **Burn-to-date hours by workstream** — budgeted vs. burned vs. remaining, as of a recent date.

## Instructions

1. **Parse the request into atomic asks.** A single email or meeting utterance may bundle more than one distinct ask (e.g., "add the APAC benchmark and also loop in our regional leads" = two asks). Classify each atomic ask separately. Never classify a bundled request as a single unit if doing so would hide that one half is clearly in-scope and the other is not.

2. **Match each atomic ask against the SOW.** Search the deliverables list and the assumptions/exclusions section for language that directly includes, directly excludes, or is silent on the ask. Quote or paraphrase the specific clause.

3. **Check the change-control log for precedent.** Has an identical or materially similar ask already been logged on this engagement? If so, cite that log entry (date/ID) and apply the same disposition unless a stated fact differs — and say what differs if it does.

4. **Classify each atomic ask** into exactly one of:
   - **IN-SCOPE** — the SOW deliverables list or assumptions explicitly cover it.
   - **OUT-OF-SCOPE — CHANGE ORDER REQUIRED** — the SOW explicitly excludes it, or it is clearly additive to a deliverable with a stated boundary (e.g., a named list, a named region, a named headcount).
   - **AMBIGUOUS** — the SOW is silent, the assumption is not specific enough to resolve the ask, or resolution would require relying on something not written into the SOW or change-control log (a verbal understanding, a kickoff-call reference, an email no one can locate). Do not force an ambiguous ask into IN-SCOPE or OUT-OF-SCOPE to produce a clean answer.

5. **Estimate incremental hours for anything OUT-OF-SCOPE or AMBIGUOUS-but-likely-billable.** Use the relevant workstream's burn-to-date: compute an implied hourly rate of effort from (hours burned so far ÷ % of that workstream's deliverables completed so far, if stated, or ÷ elapsed deliverables count), and apply it to a stated comparable unit of work in the SOW (e.g., "benchmarking 5 competitors took X hours per the burn log; APAC adds ~3 more competitors at the same per-unit rate ≈ Y hours"). Show the arithmetic. If the relevant workstream has no burn data in the input, do not estimate — flag it instead (see Auditability).
   - **Before computing, check whether the burn figures reconcile.** Cross-check every figure you're about to use against every other stated figure for that same workstream — e.g., total hours burned vs. (hours-per-unit × units completed), or a stated per-unit effort vs. total burn ÷ units completed. If any two readings disagree (including when ongoing, not-yet-complete work on the same line would make a straight division overstate the per-unit rate), do not pick one. Compute both readings, present the estimate as a range spanning them, and flag it per Auditability. This check applies to any workstream's burn data, not only the one in the examples below.

6. **Flag anything that depends on undocumented understanding.** If resolving the classification requires treating a verbal statement, a prior call, or "what we discussed" as established fact — and that fact does not appear in the SOW text or the change-control log — mark it `[NEEDS REVIEW]` for the engagement partner rather than resolving it either way.

7. **Produce the output table and a one-line recommended next action per item** (e.g., "proceed, no action needed," "draft change order before starting work," "escalate to engagement partner before responding to client").

## Output format

A markdown table, one row per atomic ask:

| Request (atomic ask) | Classification | SOW citation | Change-log precedent | Estimated incremental hours | Confidence | Recommended next action |
|---|---|---|---|---|---|---|

Followed by a short "Flags for engagement partner" section listing every `[NEEDS REVIEW: ...]` item with the specific reason, so it can be triaged without re-reading the table.

## Auditability block

- **Every classification must cite a source.** IN-SCOPE and OUT-OF-SCOPE calls must name the specific SOW section/clause (e.g., "SOW §4.2 Deliverables" or "SOW §6 Assumptions, item 3") or the specific change-control log entry (date/ID) it rests on. If no such citation exists, the classification cannot be IN-SCOPE or OUT-OF-SCOPE — it must be AMBIGUOUS.
- **Undocumented understanding is flagged, never treated as fact.** Any time the resolution depends on something described as agreed verbally, on a call, or "as discussed" with no corresponding SOW or change-log text, output `[NEEDS REVIEW: classification depends on an undocumented understanding — verify with engagement partner before responding to client]`.
- **Missing burn data is flagged, never estimated around.** If the workstream needed to compute incremental hours has no burn-to-date figures in the input, output `[NEEDS REVIEW: no burn data available for workstream — cannot estimate hours]` instead of producing a number.
- **Internally inconsistent burn data is flagged, never silently resolved.** If the burn table conflicts with any other figure for the same workstream — total hours burned vs. (hours-per-unit × units completed), a stated per-unit effort that doesn't reconcile with total burn, or a straight division that is distorted by ongoing/incomplete work on the same line — do not pick one reading and present it as the estimate. Show both readings, give the estimate as a range spanning them, and output `[NEEDS REVIEW: burn data internally inconsistent — {specific conflict, e.g. "72 hrs burned vs. 3 teardowns × 30 hrs/teardown = 90 hrs"}; estimate is a range pending verification]`. This applies to any workstream's figures, not a fixed set of numbers.
- **Low-confidence inferences are labeled, not asserted.** If an ask is resolved only by analogy or extrapolation from adjacent SOW language rather than a direct match, the Confidence column is marked "Low — inferred" and the inference is stated explicitly in the citation, not folded silently into a "High" confidence classification.
- **No silent default.** Ambiguous items are never defaulted to IN-SCOPE (margin leakage) or to OUT-OF-SCOPE (client friction) to produce a tidy table. They stay AMBIGUOUS and flagged.

## Constraints

- Do NOT approve, deny, or commit to a change order, price, or timeline on the firm's behalf — this skill classifies and flags; the engagement partner or project lead makes the call.
- Do NOT draft the client-facing response or the change-order document itself — output stops at the internal classification table and partner flags.
- Do NOT invent SOW section numbers, change-log entries, or burn figures that are not present in the supplied input.
- Do NOT treat a verbal reference, kickoff-call recollection, or undated email as equivalent to SOW or change-log text — it is not a citable source.
- Do NOT collapse a multi-part request into one classification if its parts would classify differently.
- Do NOT estimate incremental hours from general consulting benchmarks when engagement-specific burn data is available but incomplete — use the incomplete data and flag the gap, rather than substituting an external rate.
