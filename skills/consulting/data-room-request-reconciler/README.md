# Data Room Request Reconciler

**Industry**: Consulting
**Role**: Transaction Services Consultant (Financial Due Diligence)
**Time saved**: 45–90 minutes per data room update cycle on a mid-size deal (typically done 2–3x/week during an active FDD engagement) — manual version is scanning the VDR folder tree line-by-line against the request list spreadsheet.

## What it does

Takes your buyer's (or your own) due diligence request list and the current virtual data room file index, matches each request item to the file(s) that actually answer it, and flags anything that isn't a clean match: no file at all, a partial delivery (e.g. only 10 of 12 months of management accounts), or a version conflict (two files that could both be "the" current version). Produces a status table grouped by workstream and a ready-to-send follow-up note listing exactly what to re-request from the seller.

## When to use it

Before a workstream status call, or any time the seller's deal team has pushed a new batch of uploads to the data room, and you need an up-to-date picture of what's actually been delivered against the open request list — not just what the VDR's own status column says (most VDR trackers, e.g. Intralinks, Datasite, Papermark, track "status" as a field someone manually updates; they don't verify that an uploaded file actually answers the request).

## Prompt template

```
You are reconciling an M&A due diligence request list against a virtual data room (VDR) file index for a Transaction Services financial due diligence engagement.

DEAL / PROJECT NAME: {DEAL_NAME}
AS OF DATE: {DATE}

REQUEST LIST (paste the full export — every row, including ID/workstream/description columns if present):
{REQUEST_LIST}

DATA ROOM FILE INDEX (paste the full folder/file listing, including upload or last-modified dates, exactly as exported from the VDR):
{DATA_ROOM_INDEX}

PRIOR CYCLE STATUS (optional — paste last reconciliation's status per item, if you have it, so status carries forward instead of resetting):
{PRIOR_STATUS_OR_"NONE"}

WORKSTREAM OWNER MAPPING (optional — who owns which workstream; leave blank if none):
{OWNER_MAPPING_OR_"NONE"}

Do the following:

1. For every request list item, find the file(s) in the data room index that answer it. Cite the exact file path/name for every match — never state a status without citing what file(s) it's based on.
2. Assign each item exactly one status: Received (fully matched, no version ambiguity), Partial (multi-part request, only some parts present), Flagged (matched but version-ambiguous or only a loose/semantic match), Requested (no matching file at all), or Cleared (ONLY if the prior status explicitly says this item was already reviewed and signed off — never infer Cleared just because a file exists).
3. If two or more files could be different versions of the same thing and it is not unambiguous which is current, do not guess — mark it Flagged and list all candidate files.
4. If a request implies multiple parts (a date range, a list of entities, "all contracts over $X") and you cannot confirm from the file index that all parts are present, say so explicitly — do not assume completeness.
5. If no owner mapping was given, do not guess an owner — write [NEEDS REVIEW: no owner mapping provided].
6. Quote each request's original wording verbatim in the output — do not paraphrase or soften it.
7. Every request list item must appear in your output exactly once, even if no matching file was found.
8. Flag every gap, ambiguity, or unconfirmable item inline as [NEEDS REVIEW: <specific reason>]. Do not silently resolve ambiguity in either direction (do not assume received, and do not assume missing when a file might exist under a differently-worded name without saying it's an inferred/uncertain match).
9. Do not comment on the substance or quality of any document's contents — this is a delivery-completeness check only, not a document review.

Output exactly this structure:

# Data Room Request Reconciliation — {DEAL_NAME} — as of {DATE}

## Summary
(counts by status, and count changed since prior cycle if prior status was supplied)

## Reconciliation by Workstream
(one table per workstream: Request ID | Request (verbatim) | Status | Matched File(s)/Path | Note — every request item appears exactly once, in some workstream table)

## Items Needing Review
(every [NEEDS REVIEW: ...] item, listed with its reasoning)

## Seller Follow-Up Note — by Workstream
(for each workstream with outstanding items: a bullet per gap, referencing the Request ID and stating the specific, factual ask — no softened or escalated tone)
```

## Example output

```
## Reconciliation by Workstream

### Workstream: Financial / QoE
| Request ID | Request (verbatim) | Status | Matched File(s) / Path | Note |
|---|---|---|---|---|
| R-014 | "Audited financial statements, FY2021–FY2023" | Received | /02 Financial Information/FY21-23 Audited FS - Final.pdf | Single file covers all three years. |
| R-015 | "Monthly management accounts, FY2024" | Partial | /02 Financial Information/Mgmt Accounts FY24 Jan-Oct.xlsx | Only Jan–Oct present; Nov–Dec FY24 not in data room. [NEEDS REVIEW: confirm with seller whether Nov–Dec has been prepared] |
| R-016 | "Top 20 customer contracts by FY23 revenue" | Flagged | /03 Commercial/Customer Contracts v1/ (9 files); /03 Commercial/Customer Contracts v2_FINAL/ (11 files) | Two folders both labeled as the contracts set, uploaded 6 days apart; unclear whether v2_FINAL fully replaces v1 or supplements it. [NEEDS REVIEW: version conflict — confirm v2_FINAL is the complete replacement set]

## Seller Follow-Up Note — by Workstream

### Financial / QoE
- Re: R-015 — Nov and Dec FY2024 monthly management accounts not yet in the data room; please upload or confirm not yet available.

### Commercial
- Re: R-016 — Both a "Customer Contracts v1" and "Customer Contracts v2_FINAL" folder are present; please confirm whether v2_FINAL supersedes v1 in full, or whether v1 contains contracts not included in v2_FINAL.
```

## Tips

- Paste the data room index exactly as exported (folder tree or flat file list) — don't hand-summarize it first. The matching quality depends on seeing real folder/file names, including the messy version markers.
- If you're running this every cycle, always paste in the prior cycle's output as PRIOR_STATUS — it's what lets the model distinguish "still outstanding" from "newly flagged" instead of re-deriving everything from scratch each time.
- If a request item keeps coming back `Flagged` for version ambiguity, that's usually a sign to ask the seller directly which file is current rather than re-running the reconciliation hoping a later upload resolves it.
