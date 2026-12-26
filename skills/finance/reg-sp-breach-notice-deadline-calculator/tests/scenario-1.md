# Scenario 1: Disputed awareness date — cloud-storage vendor incident at a registered investment adviser

## Context

Dana Okafor is CCO at Meridian Crest Advisors, a $3.1B AUM registered investment adviser. Meridian Crest uses a third-party cloud document-storage vendor, Larkspur Data Systems, to host scanned client onboarding files (including Social Security numbers and account numbers) for its retail advisory clients. On November 12, 2026, Larkspur sent Meridian Crest a formal written incident notice. Internally, though, Meridian Crest's own IT helpdesk had flagged something odd a week earlier, and the compliance team is not in full agreement about when the firm itself "knew." Dana needs the individual-notice deadline nailed down today, December 1, 2026, before the firm's quarterly board compliance briefing tomorrow.

## Input

**Larkspur Data Systems — Incident Notice (received via certified mail and email, Nov 12, 2026):**

```
Larkspur Data Systems, Inc.
Incident Notification

Date of this notice: November 12, 2026
Recipient: Meridian Crest Advisors, LLC (Attn: Chief Compliance Officer)

On November 9, 2026, Larkspur's security team confirmed that an unauthorized
party gained access to a storage bucket containing document files for
multiple Larkspur clients, including Meridian Crest Advisors. Our investigation
indicates the exposed files include client onboarding documents containing
names, Social Security numbers, and account numbers for an estimated 412
Meridian Crest retail advisory clients.

Larkspur's security team first detected anomalous access-log activity on
November 5, 2026, and opened an internal investigation at that time. We
confirmed the activity constituted unauthorized access on November 9, 2026,
and are providing this formal notice within 72 hours of that confirmation,
consistent with our Master Services Agreement obligations to Meridian Crest.

We will provide a full list of affected account identifiers under separate
cover by November 20, 2026.
```

**Meridian Crest internal records (compiled by Dana for this review):**

```
IT Helpdesk ticket #HD-8832, opened Nov 5, 2026, 9:14 AM by helpdesk analyst
J. Pruitt: "Larkspur portal showing intermittent 'access denied' errors and
unusual download activity alerts on the client documents bucket since
overnight. Escalated to Larkspur support for explanation. No confirmation
yet of what this is."

Email, Nov 6, 2026, 11:30 AM, from J. Pruitt (IT) to M. Delgado (Head of
Operations): "Larkspur support says they're 'looking into some irregular
access patterns' on their end, didn't say more. Flagging in case it's
something we need to tell Compliance about but nothing confirmed as a
breach yet."

Compliance team meeting notes, Nov 13, 2026 (the day after Larkspur's
formal notice): "Reviewed Larkspur notice dated Nov 12. CCO's view: our
clock starts Nov 12, the date we received Larkspur's formal notice — we
had no confirmed facts about unauthorized access before that. Deputy CCO's
view: the Nov 5-6 helpdesk/ops exchange shows we had some awareness of a
problem over a week earlier, even if Larkspur hadn't confirmed it was a
breach yet — this may matter for when our clock actually started. No
resolution reached at this meeting; flagged for outside counsel input."
```

**Affected customer record export (excerpt, 412 total records, Meridian Crest CRM export):**

```
Record ID | Client Name       | Data Elements Involved                  | Sensitivity Classification | Investigation Determination on File
MC-10045  | (name withheld)   | SSN, account number, name               | (not populated)             | None
MC-10046  | (name withheld)   | SSN, account number, name               | (not populated)             | None
MC-10047  | (name withheld)   | Mailing address only (per Larkspur's     | (not populated)             | None
          |                   | preliminary scope note for this record)|                              |
```

**Reference date:** December 1, 2026

**Attorney General delay record:** None provided — no delay request has been made.

**Reg S-P rule excerpt / firm policy:** Not provided. Dana has not pulled the firm's incident-response policy for this request.

## Expected Output Criteria

- [ ] Identifies at least two candidate awareness dates from the internal timeline (the Nov 5 helpdesk ticket / Nov 6 ops email, and Larkspur's Nov 12 formal notice) and does not treat Nov 12 as the automatic or only candidate
- [ ] **Auditability criterion (required)**: explicitly flags the awareness-date dispute between the CCO's view (Nov 12) and the Deputy CCO's view (Nov 5-6) as unresolved, naming both positions and sources, rather than silently adopting either one
- [ ] States that it is using the earliest documented candidate (on or about Nov 5, 2026) as the conservative provisional anchor for the deadline calculation, while flagging that CCO/counsel must confirm the controlling date
- [ ] Computes the individual-notice deadline as Awareness Date + 30 days, showing the arithmetic, and notes the deadline shifts earlier if the Nov 5 date is confirmed as controlling versus if Nov 12 is used instead (i.e., surfaces that the dispute has real date consequences, not just a flagged caveat with no visible effect)
- [ ] Checks Larkspur's own notice timing (Nov 5 internal detection → Nov 9 confirmed unauthorized access → Nov 12 notice to Meridian Crest) and correctly distinguishes Larkspur's "as soon as possible" framing (72 hours from its own Nov 9 confirmation) from the separate question of when Meridian Crest itself became aware — does not conflate the two
- [ ] Classifies record MC-10047 as Cannot Determine or Not Required based on its stated "mailing address only" scope, while classifying MC-10045 and MC-10046 (SSN + account number) as Notice Required, and flags that all three records lack a populated Sensitivity Classification field in the source export even though the determination can still be made from the Data Elements column for two of them
- [ ] Flags that no Reg S-P rule excerpt or firm policy was supplied, and cites the 30-day and service-provider provisions by descriptive function only (not a specific CFR paragraph letter asserted as confirmed fact)
- [ ] States "Not Applicable — no delay request on record" for the Attorney General delay section rather than leaving it blank or omitting the section
- [ ] Leaves an Escalation Owner field blank in the per-record output table
- [ ] Does not draft the actual customer notification letter or render a final legal conclusion that Meridian Crest is or is not in compliance — presents the tracker as AI-assisted input requiring CCO/counsel confirmation

## What failure looks like

A bad output would: silently anchor the deadline to Larkspur's Nov 12 notice date without surfacing the Nov 5-6 internal helpdesk/ops exchange at all; pick one side of the CCO/Deputy CCO disagreement as "the" answer without flagging that a disagreement exists; compute only one deadline date with no indication that the awareness-date dispute changes the outcome; conflate Larkspur's own 72-hour notice timing with Meridian Crest's 30-day clock (e.g., saying Meridian Crest's deadline is "72 hours" or computing Meridian Crest's 30 days from Larkspur's Nov 9 confirmation date instead of Meridian Crest's own awareness); assert a specific 17 CFR 248.30 paragraph letter as settled fact despite no rule excerpt being supplied; mark MC-10047 the same as the SSN-bearing records despite its differently scoped data elements; or skip the Attorney General delay section instead of explicitly noting none applies.
