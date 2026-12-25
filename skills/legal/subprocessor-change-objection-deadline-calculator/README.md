# Sub-processor Change Objection-Deadline Calculator

**Industry**: Legal
**Role**: Privacy Counsel / Vendor Contracts Manager
**Time saved**: ~45-75 minutes per notice (locating the right signed DPA, re-reading the objection clause, hand-computing the deadline, checking it against internal review bandwidth, and drafting a compliant objection) condensed into one pass, versus the current manual process of cross-referencing vendor emails, RSS feeds, and signed PDFs by hand.

## What it does

Given an AI vendor's sub-processor change notice and your executed DPA with that vendor, this prompt computes the exact objection deadline (with citations to the DPA clause and the notice date), flags whether your internal review cycle is long enough to meet that deadline, and drafts a ready-to-review objection email — while explicitly flagging anything it cannot determine (missing notice date, ambiguous DPA version, undefined day-count convention) instead of guessing.

## When to use it

The moment you receive — or are forwarded — a sub-processor change notice from an AI vendor (e.g., "we are adding/removing [sub-processor] for [service]") and need to know, before the window closes, whether and by when you must respond under your signed DPA. Not for first-time DPA negotiation or review — this is specifically for reacting to a change notice against an *already-executed* agreement.

## Prompt template

```
You are helping me track an AI vendor's sub-processor change notice against my executed
Data Processing Agreement (DPA) with that vendor. Follow these steps precisely and do not
skip the flagging requirements.

VENDOR SUB-PROCESSOR CHANGE NOTICE:
{PASTE_FULL_NOTICE_TEXT_INCLUDING_HEADERS_OR_TIMESTAMPS}

EXECUTED DPA (full text, or the sub-processor notification/objection clause section):
{PASTE_DPA_TEXT_OR_RELEVANT_CLAUSE}

MY INTERNAL REVIEW CYCLE LENGTH (how long my organization's vendor risk/legal review takes
to assess a sub-processor change before we could respond) — optional, state "not provided"
if you don't have this:
{E.G. "10 BUSINESS DAYS PER OUR VENDOR RISK POLICY" OR "NOT PROVIDED"}

SPECIFIC SUB-PROCESSOR OR VENDOR NAME IN QUESTION (if the notice covers more than one change):
{NAME, OR "N/A — SINGLE CHANGE"}

Do the following, in order:

1. Extract the exact notice date and cite where you found it (email header, portal
   timestamp, RSS pubDate). If you cannot find a reliable date, do NOT assume today's date
   or any other date — output [NEEDS REVIEW: notice date not found/ambiguous] and explain why.

2. Identify which version of the DPA governs, matching vendor name and effective/signature
   date. If more than one version is supplied or the effective version is unclear, do NOT
   default to the newest or oldest — output [NEEDS REVIEW: cannot determine governing DPA
   version] and list the conflicting candidates.

3. Quote the exact clause (with section number) that sets the objection window length,
   whether it counts calendar or business days, what triggers the clock, and what happens
   if we stay silent (deemed consent, or no stated default).

4. Compute the objection deadline date, showing the arithmetic explicitly
   (notice date + N days = deadline). If the day-counting convention itself is ambiguous,
   show both calendar-day and business-day readings rather than picking one silently.

5. If I gave you my internal review cycle length, compare it to the time between notice
   date and deadline and tell me explicitly if my review cycle is too slow to meet the
   window (state the margin in days). If I didn't give you a review cycle, say the risk
   check was skipped rather than silently omitting it.

6. Draft an objection notice as a DRAFT FOR MY REVIEW (never represent it as sent). Check
   whether the vendor notice or DPA specifies a required contact, subject line, or
   submission format — if so, follow it and cite where you found it. If not, use a
   professional default and say explicitly that it's a default, not a vendor requirement.

7. List every [NEEDS REVIEW] flag you raised, in one place, at the end. If there were none,
   say so explicitly — do not just omit the section.

Do not invent a default objection window if you can't find the clause. Do not pick a DPA
version when it's ambiguous which one applies. Do not treat this as legal advice on whether
I should object on the merits — only compute the deadline and flag the timing risk.
```

## Example output

```
## Notice Summary
- Vendor: Acme AI Inc.
- Sub-processor change: Adding "DataVault Cloud" as a storage sub-processor for the
  Enterprise API product
- Notice date: 2026-11-30 — Source: email header "Date: Mon, 30 Nov 2026 09:14:00 -0800"

## Governing DPA & Clause
- DPA version: Acme AI DPA v3.1, executed 2026-03-12 (matches vendor and product named
  in notice)
- Clause cited: Section 9.3 — "Customer may object to a new Sub-processor within fifteen
  (15) days of notice under this Section. Failure to object within such period shall be
  deemed approval of the new Sub-processor."
- Window: 15 calendar days from notice date
- Silence outcome: deemed consent (approval) if no objection within window

## Objection Deadline Calculation
2026-11-30 + 15 calendar days = **2026-12-15**

## Risk Check vs. Internal Review Cycle
- Internal review cycle: 10 business days (~14 calendar days) per Vendor Risk Policy §4.2
- Margin: approximately 1 calendar day of slack — flagged as PROCUREMENT RISK: review
  cycle consumes nearly the entire objection window, leaving no buffer for escalation
  if the review surfaces concerns

## Draft Objection Notice
[DRAFT — FOR COUNSEL REVIEW, NOT SENT]
To: privacy@acmeai.com (per Section 9.3's designated contact)
Subject: Objection to Sub-processor Addition — DataVault Cloud — Notice dated 2026-11-30
Body: "We are submitting this objection under Section 9.3 of our Data Processing
Agreement (executed 2026-03-12) regarding the addition of DataVault Cloud as a
sub-processor, as notified on 2026-11-30. [Reason for objection to be inserted by
counsel.] Please confirm receipt of this objection within the timeframe specified in
Section 9.3."

## Needs Review
- None — all inputs were unambiguous in this example.
```

## Tips

- Paste the DPA's objection clause verbatim rather than paraphrasing it yourself — the model's citation is only as reliable as the text you give it, and paraphrasing before you hand it over defeats the audit trail.
- If you've received the same vendor's notice before under a different DPA version (e.g., after a renewal or amendment), paste both versions and let the model flag the version conflict rather than assuming you want the latest one applied.
- If your organization tracks these on a shared calendar or ticketing system, feed the computed deadline date straight into that system rather than re-deriving it — that closes the loop this skill exists to shorten.
