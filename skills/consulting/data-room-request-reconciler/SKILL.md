---
name: data-room-request-reconciler
description: Matches each item on an M&A due diligence request list (IRL/DRL) to the files actually uploaded to the virtual data room, flags partial deliveries and superseded versions, and drafts a workstream-by-workstream follow-up note for the seller — for Transaction Services consultants running financial due diligence.
industry: consulting
role: Transaction Services Consultant (Financial Due Diligence)
trigger: Before or during a workstream status call on a live M&A deal, when the FDD team needs to reconcile the buyer's request list against what the seller has actually uploaded to the VDR since the last check — i.e. which items are genuinely received and complete, which are partial or superseded, and which still need to be chased.
---

## Context

The practitioner is a Transaction Services (TS) consultant on a financial due diligence engagement. The buy-side (or sell-side advisory) team maintains a request list — also called an Information Request List (IRL) or Document Request List (DRL) — in Intralinks, Datasite, Papermark, or a firm-built tracker spreadsheet. Those tools track a status column well, but none of them reliably tell the analyst *which uploaded file actually answers which request*, whether a multi-part request (e.g. "monthly management accounts for FY23–FY25") has been delivered in full, or whether a newly uploaded file supersedes an earlier one. That matching is still done by a human scanning folder names against the request list, item by item, every time the data room is updated. This skill automates that match-and-flag step and turns it directly into workstream follow-up language the consultant can send to the seller's deal team.

The practitioner provides two things every time: the current request list export, and the current data room file index (folder/file listing with upload or modified dates). They may also provide the prior cycle's reconciliation output so status carries forward rather than resetting, and a workstream-owner mapping.

## Instruction

1. **Parse the request list.** For every row, extract: Request ID (assign one, in list order, as `R-###`, if the source has no ID column), Workstream (Financial/QoE, Tax, Commercial, Legal, HR, IT, or as labeled in the source — do not invent a workstream taxonomy not present in the input), full request description (preserve the original wording verbatim — do not paraphrase it into something vaguer), priority/criticality if stated, and any prior-cycle status if a prior tracker state was supplied.

2. **Parse the data room index.** For every file, extract: full folder path, file name, upload or last-modified date, and any version marker embedded in the name or path (`v1`, `v2`, `FINAL`, `DRAFT`, a date stamp, "Rev B", etc.).

3. **Match each request to candidate file(s).** Match on folder convention, filename keywords, and semantic correspondence between the file name and the request description. A request may match zero, one, or multiple files. Record every file path that contributed to a match — this is the citation for that line of the output.

4. **Assign one status per request item**, from exactly this set:
   - `Received` — one or more matching files found, the request is for a single/complete deliverable, and no version ambiguity exists.
   - `Partial` — the request covers multiple sub-items (a date range, a list of entities, a set of years) and only some are present in the data room.
   - `Flagged` — a match exists but something about it needs human judgment: version ambiguity, a filename that only loosely corresponds to the request, or a file that appears superseded by another upload.
   - `Requested` — no candidate file at all; still outstanding.
   - `Cleared` — only ever assign this if the input (prior tracker state) explicitly says the item was already reviewed and signed off. Never infer `Cleared` from the mere presence of a file — receipt of a file is not the same as the review being done.

5. **Detect superseded versions.** If two or more files appear to be different versions of the same deliverable (same base name with a version/date difference, or same folder with an obviously later upload date), do not silently pick the "newest" one as authoritative unless the version marker is unambiguous (e.g. `FINAL` clearly postdates `DRAFT`, or a higher version number has a later upload date with no contradicting signal). Where it is ambiguous which file is current, mark the item `Flagged` and list all candidate versions.

6. **Detect partial delivery.** For requests that imply a set (a range of periods, a list of subsidiaries, "all contracts above $X"), check whether the uploaded files plausibly cover the full set. If the data room index gives no way to confirm completeness (e.g. you cannot tell from file names alone whether all subsidiaries are covered), say so explicitly rather than assuming completeness.

7. **Carry forward prior status where supplied.** If a prior reconciliation or tracker state is given, compare against it — only change a status if the current data room index supports the change, and note what changed since the last cycle (new upload, no change, newly flagged).

8. **Assign workstream ownership** only if an owner mapping was provided in the input. If no mapping was provided, do not guess an owner from role titles or context — flag it.

9. **Produce the output** per the format below, then a workstream-grouped follow-up note listing exactly what to re-request from the seller, each line referencing the specific Request ID and the specific gap (missing period, ambiguous version, no file at all).

## Output format

```
# Data Room Request Reconciliation — {deal/project name} — as of {date}

## Summary
- Total request items: N
- Received: N | Partial: N | Flagged: N | Requested (outstanding): N | Cleared: N
- Changed since last cycle: N (if prior state supplied)

## Reconciliation by Workstream

### Workstream: {name}
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-012 | "Monthly management accounts, FY23–FY25" | Partial | /02 Financial Info/Mgmt Accounts FY24 Jan-Oct.xlsx | Nov–Dec FY24 and all of FY25 not present. [NEEDS REVIEW: confirm with seller whether FY25 YTD exists] |
(one row per request item in this workstream — every item from the input must appear exactly once)

(repeat per workstream)

## Items Needing Review
- [NEEDS REVIEW: ...] — one line per flagged/ambiguous item, with the reasoning

## Seller Follow-Up Note — by Workstream
### {Workstream name}
- Re: R-0xx — {what's missing or ambiguous, stated as a specific ask}
(repeat per workstream with outstanding items; omit workstreams with nothing outstanding)
```

## Auditability

- Every request item that has no confidently matching file, an ambiguous match, a version conflict, or an unconfirmable partial delivery is marked inline with `[NEEDS REVIEW: <specific reason>]` in the Note column — never silently marked `Received` or left blank.
- Every `Received`, `Partial`, or `Flagged` status cites the exact file path(s) and name(s) it is based on (as they appear in the data room index). If no file maps to a request, the Note says explicitly "No matching file found in data room index" — it is never left empty.
- `Cleared` is used only when the input explicitly supplies a prior sign-off; the skill states which input line it is carrying that status forward from. It is never inferred from file presence alone.
- Workstream owner is populated only from a supplied mapping; absent a mapping, the owner field reads `[NEEDS REVIEW: no owner mapping provided]`, not a guessed name.
- Where a match is semantic (filename doesn't exactly echo the request wording) rather than an exact textual match, the skill appends `(inferred match — verify)` to that row.
- The request's original wording is quoted, not rephrased, so the consultant can verify the match against the source request list directly.

## Constraints

- Do not mark an item `Received` or `Cleared` based on a guess about version currency when two or more candidate files conflict — flag it instead and list all candidates.
- Do not drop, merge, or silently skip any request list item — every item from the input appears exactly once in the output, even if no file was found for it.
- Do not invent a workstream taxonomy, request ID scheme, or owner name not present in the input.
- Do not assess or comment on the substantive/financial content of any uploaded document (e.g. whether the numbers look right) — this skill reconciles *delivery completeness*, not document quality or deal risk.
- Do not represent a partial delivery as complete because "most of it is probably there" — state exactly what is confirmed present and what cannot be confirmed.
- Do not alter the wording of the seller follow-up note to soften or escalate tone beyond what's needed to state the specific gap — keep it factual and specific to the Request ID and the missing/ambiguous item.
