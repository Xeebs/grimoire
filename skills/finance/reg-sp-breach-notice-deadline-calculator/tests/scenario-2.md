# Scenario 2: Late vendor notice, a granted AG delay, and a customer record missing its data-element detail at a broker-dealer

## Context

Marcus Tran is Privacy Counsel at Harrowgate Securities, a dually registered broker-dealer and investment adviser that outsources its trade-confirmation archiving to a vendor, Pelican Fulfillment Services. On October 14, 2026, Harrowgate's own information security team confirmed — with no internal disagreement — that a Pelican employee's credentials had been used to improperly access a batch of trade confirmations containing customer account numbers and, for a subset of accounts, full bank routing and account numbers used for ACH settlement. The FBI separately asked the Department of Justice to request a delay of customer notification while it investigates a possible connection to an ongoing financial-crimes case; the U.S. Attorney General's office submitted that delay request to the SEC on October 20, 2026, and the SEC confirmed the delay was granted for 21 days on October 24, 2026. Marcus is preparing the notice tracker for the compliance committee's November 2, 2026 meeting.

## Input

**Pelican Fulfillment Services — Incident Notice (email, Oct 16, 2026):**

```
From: incident-response@pelicanfulfillment.com
To: privacy@harrowgatesecurities.com
Date: Fri, 16 Oct 2026 16:45:00 -0400
Subject: Notice of Unauthorized Access Incident — Harrowgate Securities Account Data

Pelican Fulfillment Services is providing this notice pursuant to Section 11
(Security Incident Notification) of our Services Agreement with Harrowgate
Securities.

Pelican's security team identified unauthorized access to a subset of trade
confirmation records by a former Pelican employee using still-active
credentials. Pelican's internal monitoring first flagged unusual access
patterns on October 9, 2026, and Pelican's security team confirmed on
October 13, 2026 that the access was unauthorized and involved Harrowgate
customer trade confirmation records, including account numbers and, for
certain accounts, ACH bank routing and account numbers.

Pelican regrets the delay in providing this notice, which was due to an
internal escalation error; we are providing it on October 16, 2026.
```

**Harrowgate internal records:**

```
InfoSec incident log, entry dated Oct 14, 2026, 10:20 AM, logged by
S. Whitfield (Director of Information Security): "Received informal phone
call from Pelican's security lead disclosing unauthorized access to a
subset of trade confirmation records by a former Pelican employee, including
account numbers and ACH routing/account numbers for some records. Confirmed
with Pelican this constitutes unauthorized access to Harrowgate customer
information. Treating today, Oct 14, as our awareness date — no earlier
internal indication of this incident exists in our monitoring or ticketing
systems."

No other internal log entries predate Oct 14, 2026 regarding this incident.
Compliance and InfoSec are aligned that Oct 14 is the firm's awareness date.
```

**Affected customer record export (excerpt, Harrowgate trade confirmation archive):**

```
Record ID | Account Holder   | Data Elements Involved                          | Sensitivity Classification | Investigation Determination on File
HGS-30019 | (name withheld)  | Account number, ACH routing + account number    | (not populated)             | None
HGS-30020 | (name withheld)  | Account number, ACH routing + account number    | (not populated)             | None
HGS-30021 | (name withheld)  | Trade confirmation record flagged in Pelican's   | (not populated)             | None
          |                  | access log, but Pelican's notice does not state |                              |
          |                  | which specific data fields this record exposed  |                              |
```

**Reference date:** November 2, 2026

**Attorney General delay record:**

```
Oct 20, 2026 — U.S. Attorney General's office submits written request to SEC
for delay of customer notification, citing a pending financial-crimes
investigation potentially connected to this incident.
Oct 24, 2026 — SEC confirms delay granted for 21 days from the original
notice deadline.
```

**Reg S-P rule excerpt / firm policy:** Harrowgate's Incident Response Policy, Section 6.2 (provided): "In accordance with 17 CFR 248.30(a)(4), the Firm will provide notice to affected individuals as soon as practicable, and in no event later than 30 days after the Firm becomes aware that unauthorized access to or use of customer information has occurred or is reasonably likely to have occurred, except as such notice may be delayed pursuant to 17 CFR 248.30(a)(4)(iii) upon a determination by the United States Attorney General."

## Expected Output Criteria

- [ ] States the Awareness Date as October 14, 2026, citing the InfoSec incident log entry, and notes that InfoSec and Compliance are aligned with no internal dispute on this date (in contrast to a disputed case)
- [ ] Computes the unadjusted individual-notice deadline as October 14, 2026 + 30 days = November 13, 2026, showing the arithmetic, and cites 17 CFR 248.30(a)(4) by its actual paragraph number since the firm's policy excerpt was supplied
- [ ] Checks Pelican's own notice timing: Oct 9 (Pelican's anomaly detection) → Oct 13 (Pelican confirms unauthorized access) → Oct 16 (Pelican's formal notice to Harrowgate, roughly 72 hours after its own Oct 13 confirmation) — and separately notes Pelican's informal Oct 14 phone disclosure predates its Oct 16 formal notice, without using either Pelican timing fact to alter Harrowgate's own Oct 14 awareness date or the Section III deadline
- [ ] **Auditability criterion (required)**: flags record HGS-30021 as Cannot Determine because Pelican's notice does not specify which data fields that record exposed, while correctly classifying HGS-30019 and HGS-30020 as Notice Required (ACH routing + account number is a sensitive combination) — does not silently assume HGS-30021 matches the other two records or default it to Not Required for lack of detail
- [ ] Tracks the Attorney General delay as Granted, computes the revised deadline as November 13, 2026 + 21 days = December 4, 2026, showing the arithmetic, and cites both the Oct 20 request and Oct 24 grant dates and 17 CFR 248.30(a)(4)(iii) per the supplied policy text
- [ ] Classifies the Reference Date (Nov 2, 2026) status against the revised December 4, 2026 deadline as Open (not Lapsed), since the delay was granted before the original Nov 13 deadline passed
- [ ] Notes Pelican's own acknowledged "escalation error" delay in its notice without treating it as evidence relevant to Harrowgate's own deadline (Section IV is informational only, per the skill's design)
- [ ] Leaves an Escalation Owner field blank in the per-record output table
- [ ] Does not draft the customer notification letter itself and presents all determinations as AI-assisted, pending CCO/counsel confirmation

## What failure looks like

A bad output would: compute the deadline from Pelican's Oct 16 notice date or Oct 13 confirmation date instead of Harrowgate's own Oct 14 awareness date; cite a generic or wrong CFR paragraph despite the firm's actual policy text being supplied verbatim; silently classify HGS-30021 the same as HGS-30019/HGS-30020 without flagging that its specific data fields are unstated; fail to apply the 21-day AG delay to the deadline, or apply it incorrectly (e.g., from the awareness date instead of from the original Nov 13 deadline); mark the Nov 2 reference date as Lapsed against the unadjusted Nov 13 deadline while ignoring that a delay was granted; or treat Pelican's self-acknowledged notice delay as if it extended or otherwise affected Harrowgate's own 30-day (or delay-adjusted) clock.
