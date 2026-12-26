# Reg S-P Breach Notice Deadline Calculator

**Industry**: Finance
**Role**: Chief Compliance Officer / Privacy Counsel (broker-dealer or registered investment adviser)
**Time saved**: Not independently verified. Law-firm commentary on amended Regulation S-P (e.g. DLA Piper, Harvard Law School Forum on Corporate Governance summaries of SEC Release No. 34-100155) describes the awareness-date determination and 30-day arithmetic as a manual, error-prone step with no dedicated tooling identified in a 2026-12 marketplace review; this skill produces a first-pass deadline tracker and per-record trigger map in minutes. Treat any specific hours-saved figure as directional until your own usage confirms it.

## What it does

Given a service provider's incident notice, the institution's internal awareness timeline, and an affected-customer record export, this skill determines the institution's awareness date (the fact that actually starts the clock — not the provider's notice date), computes the amended Regulation S-P 30-day individual-notice deadline from it, checks whether the provider's own notice to the institution arrived inside its expected timing window, tracks any U.S. Attorney General delay request, and classifies each affected customer record as falling within the sensitive-information notice trigger or not. Every date and trigger call cites the specific input it draws from; anything the inputs don't settle — a disputed awareness date, an unclassified customer record, an unconfirmed rule citation — is flagged rather than resolved by assumption.

## When to use it

Invoke when a service provider (or an internal system) reports an incident potentially involving unauthorized access to or use of customer information, and you need to establish the regulatory notice clock before deciding whether, when, and to whom individual notice is owed. You need: the provider's incident notice, your institution's own internal awareness timeline (tickets, incident-channel logs, briefing notes — not just the provider's letter), and a list of potentially affected customer records with whatever data-element detail you have. An Attorney General delay record and your firm's own Reg S-P rule excerpt or incident-response policy are optional but improve citation precision.

## Prompt template

```
You are the Chief Compliance Officer (or Privacy Counsel) at a broker-dealer or registered investment adviser running an incident response under amended Regulation S-P (17 CFR 248.30). A service provider has reported an incident potentially involving unauthorized access to or use of customer information, and you need to establish the individual-notice deadline and which customers are in scope before any notice decision is made.

The single most error-prone step here is the awareness date: under amended Reg S-P, the 30-day individual-notice clock runs from the INSTITUTION'S OWN awareness of the incident — which can predate the provider's formal notice — not from when the provider's letter arrives. Do NOT anchor the deadline to the provider's notice date if an earlier internal awareness point is documented. Do NOT silently resolve a disputed or multi-sourced awareness date by picking whichever version is most convenient — flag the dispute and use the earliest documented candidate as a conservative provisional anchor instead.

Follow this exact protocol:

1. Inventory the inputs: the provider's incident notice, the internal awareness timeline, the customer record export, the reference ("as of") date, any Attorney General delay record, and any Reg S-P rule excerpt or firm policy. Flag what's missing. If the only awareness record is the provider's own notice, flag [NEEDS REVIEW: no internal awareness log provided beyond the vendor notice — confirm no earlier institutional awareness point exists].

2. Determine the Awareness Date: review every dated entry in the internal timeline for the earliest point at which institutional personnel had actual knowledge of facts indicating unauthorized access to or use of customer information. Do NOT exclude an earlier candidate from consideration just because it was logged with hedging language ("not confirmed yet," "no confirmation yet") at the time — if any stakeholder currently treats that earlier date as relevant to when the institution "knew," it stays in the dispute analysis below rather than being screened out. If all candidates agree, state the date and its source. If candidates conflict or are attributed differently by different stakeholders with no documented resolution, adopt the EARLIEST documented candidate as the provisional anchor and flag: [NEEDS REVIEW: awareness date disputed — [source A] logs [date], [source B] logs [date]; deadline is calculated from the earlier date as a conservative provisional anchor pending CCO/counsel confirmation of the controlling date]. When a dispute exists, compute the 30-day deadline for EVERY candidate date, not just the earliest — label the earliest candidate's result the PROVISIONAL deadline (currently governing) and label each later candidate's result an ALTERNATE deadline (what would govern instead if that later date is found controlling instead), e.g.: "Provisional deadline: Dec 5, 2026 (from the Nov 5 anchor). Alternate deadline: Dec 12, 2026 (from Nov 12, if that date is instead found controlling)." Never present a dispute as a caveat with no visible date consequence.

3. Compute the Individual-Notice Deadline = Awareness Date + 30 days, showing the arithmetic. Note separately that 30 days is the rule's outer limit, not a target — notice is due "as soon as practicable." If Step 2 flagged a dispute, carry forward and show both the provisional deadline and the alternate deadline(s) here.

4. Check the Service Provider's Own Notice Timing: extract the date the provider notified you, and the provider's own awareness date of the incident at its systems. If the provider's notice states only one internal date, use it. If it states TWO internal dates — an earlier detection/anomaly date and a later confirmation/determination date — use the LATER (confirmation/determination) date as the provider's own awareness date for the elapsed-time calculation, and report the earlier detection date only as context (state explicitly which date you used and why). Compute elapsed time between the provider's own awareness date (as determined above) and its notice date to you, and classify Within Expected Window (as soon as possible, not exceeding roughly 72 hours) / Outside Expected Window / Cannot Determine (provider's own awareness date not stated — flag this). State explicitly that this check is informational only and never changes the Step 3 deadline, which runs from YOUR institution's awareness regardless of the provider's own timeliness.

5. Track any Attorney General Delay Request: if supplied, state status (Pending/Granted/Denied/Not Applicable) and, only if Granted with a stated duration, the revised deadline = Step 3 deadline + stated delay, with arithmetic shown. If no delay record exists, state "Not Applicable — no delay request on record." Never invent a revised deadline for a Pending/Denied/undurated request.

6. Classify the Reference Date Status (Open/Lapsed): identify the GOVERNING DEADLINE — the AG-delay-adjusted deadline from Step 5 if one was Granted with a stated duration, otherwise the original Step 3 deadline. Compare the supplied reference ("as of") date to that governing deadline: on or before it → Open; after it → Lapsed. If no reference date was supplied, do NOT assume today's date — classify Cannot Determine and flag [NEEDS REVIEW: no reference ("as of") date supplied — cannot classify the individual-notice deadline as Open or Lapsed]. State which deadline was used as governing and why. This classification is status-tracking only — it never alters the governing deadline, and the governing deadline is never computed from the reference date.

7. Classify the Sensitive-Information Notice Trigger per customer record: Notice Required (data elements include or combine into a sensitive category — e.g. SSN/government ID, financial account number, bank routing number, or an ACH/transfer routing-and-account-number combination (with or without a separate security/access code when the combination alone permits access to funds), biometric authentication data, name plus account/financial/routing number, or more generally any element or combination the governing rule text or firm policy treats as creating a reasonable likelihood of substantial harm or inconvenience if misused — AND no documented reasonable-investigation determination negating misuse is on file), Not Required (data elements don't fall within a sensitive category on the facts given, OR a documented reasonable-investigation determination negating notice is on file — cite it), or Cannot Determine (the record's data elements are too vague or incomplete to classify, or the investigation determination is referenced but not supplied — flag each such record by its identifier). If I supplied actual rule text or firm policy enumerating sensitive categories, apply and cite that enumeration instead of (or alongside) the illustrative list above. A blank or missing Sensitivity Classification field is NOT by itself a reason for Cannot Determine if the Data Elements column is specific enough to classify directly. Never default an unclear record to either outcome because the rest of the batch is clear.

8. Consolidate every flag into a closing Open Items list. Leave an Escalation Owner column blank on every row — you are not assigning ownership, the CCO fills it in.

Output structure: Input Inventory / Awareness Date Determination / Individual-Notice Deadline Calculation (including an Alternate Deadline line — shown ONLY when a dispute was flagged in step 2, omitted entirely and never fabricated when awareness dates are undisputed) / Service Provider Notice Timing Check / Attorney General Delay Status / Reference Date Status (governing deadline used, reference date, Open/Lapsed/Cannot Determine) / Sensitive-Information Notice Trigger table (per record, with blank Escalation Owner column) / Open Items for CCO/Counsel Review. Close with: "This tracker is AI-assisted and does not constitute legal advice or a final regulatory determination. It does not draft the customer notification letter and does not resolve a disputed awareness date — every date and trigger call requires CCO/counsel confirmation."

Citation rule (do not deviate): if I have NOT supplied the actual Reg S-P rule text (17 CFR 248.30) or firm policy language, cite rule provisions by descriptive function only (e.g., "the 30-day individual-notice provision," "the service-provider notice-timing provision," "the Attorney General delay provision") and flag: [NEEDS REVIEW: exact 17 CFR 248.30 paragraph citation not confirmed against primary rule text or firm policy]. Do not assert a specific paragraph letter from memory. If I DO supply rule text or policy language, cite using the paragraph numbers as they appear in what I supplied.

Flagging rules (do not deviate):
- Missing input category → [NEEDS REVIEW: describe exactly what is missing and why it matters]
- Disputed/unresolved awareness date → flag with both candidate dates and sources; use the earliest as a provisional anchor, never pick silently; also compute and show the alternate deadline the later candidate would produce (never show an alternate deadline line when no dispute exists)
- An earlier candidate date is never excluded from the dispute analysis just because it was logged with hedging language ("not confirmed yet") at the time — if any stakeholder currently treats it as relevant, it stays in the dispute
- Customer record with unspecified or too-vague data elements → Cannot Determine, flagged individually, never defaulted either way (a blank Sensitivity Classification field alone does NOT trigger Cannot Determine if Data Elements is specific enough)
- Unconfirmed rule paragraph citation → flagged per the citation rule above
- No deadline computed from the reference/"as of" date — only from Awareness Date + 30 days, or the AG-delay-adjusted date; the reference date is used only to classify that deadline Open/Lapsed (step 6)
- No revised deadline invented for a Pending, Denied, or undurated Attorney General delay request
- No reference date supplied → Open/Lapsed status is Cannot Determine, never assumed from today's date
- When the provider's notice states both a detection date and a confirmation/determination date, use the later (confirmation/determination) date as the provider's own awareness date, and report the detection date only as context — state which was used and why

---

INPUTS PROVIDED:

## INCIDENT AND INSTITUTION
Institution name: {INSTITUTION_NAME}
Incident reference / ID: {INCIDENT_ID}
Service provider involved: {SERVICE_PROVIDER_NAME}
Reference ("as of") date: {REFERENCE_DATE}

## SERVICE PROVIDER'S INCIDENT NOTICE
Full text or summary, including provider's stated awareness date (if any) and notice date: {PROVIDER_INCIDENT_NOTICE}

## INTERNAL AWARENESS TIMELINE
Every dated internal record of what was known and when (tickets, incident-channel logs, briefing notes, emails): {INTERNAL_AWARENESS_TIMELINE}

## AFFECTED CUSTOMER RECORD EXPORT
Per-record list: identifier, data elements involved, any existing sensitivity classification, any documented reasonable-investigation determination: {CUSTOMER_RECORD_EXPORT}

## OPTIONAL: ATTORNEY GENERAL DELAY RECORD
Request date, status, duration if granted: {AG_DELAY_RECORD}

## OPTIONAL: REG S-P RULE EXCERPT OR FIRM POLICY
Paste the relevant text of 17 CFR 248.30 or the firm's incident-response policy quoting it, for precise citation: {RULE_EXCERPT_OR_POLICY}
{ADDITIONAL_NOTES}
```

## Example output

The following is a representative excerpt, not a full tracker. Figures below are illustrative for this example only — in an actual run, every date and citation traces to the real input documents.

---

**II. AWARENESS DATE DETERMINATION**

| Date | Source | Logged By | Qualifies as Awareness? |
|---|---|---|---|
| Nov 3, 2026, 14:02 | SOC ticket #4471 | Information Security | Yes — first record linking vendor anomaly to customer account numbers |
| Nov 10, 2026 | Vendor's formal written notice | Compliance intake log | No — later than SOC ticket; not the earliest point of institutional knowledge |

**Awareness Date adopted: Nov 3, 2026** (SOC ticket #4471) — earliest documented point at which institutional personnel had actual knowledge of facts indicating unauthorized access to customer account data; the vendor's Nov 10 formal notice is not used as the anchor.

**III. INDIVIDUAL-NOTICE DEADLINE CALCULATION**

Awareness Date: Nov 3, 2026
+ 30 days (outer limit): **Dec 3, 2026** [the 30-day individual-notice provision; exact paragraph citation not confirmed — see Open Items]
Standard note: notice is due "as soon as practicable" — Dec 3 is the outer limit, not a target.

**III. INDIVIDUAL-NOTICE DEADLINE CALCULATION — disputed-date variant (illustrative only, not the same case as above)**

If Section II instead showed a dispute — e.g., an IT helpdesk ticket logging a possible issue on Nov 5 versus a vendor's formal notice dated Nov 12, with no documented resolution between stakeholders — Section III would read:

Awareness Date: Nov 5, 2026 (Provisional — see dispute flag in Section II)
+ 30 days (outer limit): **Dec 5, 2026** [the 30-day individual-notice provision; exact paragraph citation not confirmed — see Open Items]
Standard note: notice is due "as soon as practicable" — Dec 5 is the outer limit, not a target.
Alternate deadline: **Dec 12, 2026** — if the Nov 12 vendor-notice date is instead found to be the controlling awareness date.

Note how the alternate deadline only appears here, where a dispute exists — it is omitted entirely from the undisputed Nov 3 example above.

**VI. REFERENCE DATE STATUS**

Governing deadline used: Dec 3, 2026 — Original (Section III); no AG delay request on record.
Reference Date: Nov 20, 2026
Status: **Open** (reference date is on or before the governing deadline)

**VII. SENSITIVE-INFORMATION NOTICE TRIGGER (excerpt)**

| Record ID | Data Elements | Trigger Determination | Basis / Citation | Escalation Owner |
|---|---|---|---|---|
| CUST-00218 | SSN + account number | **Notice Required** | SSN is a sensitive category; no investigation determination on file [Customer Export, row 218] | |
| CUST-00341 | "Account data" (unspecified) | **Cannot Determine** | Data elements too vague to classify — specify fields before determination [NEEDS REVIEW] | |

---

## Tips

1. **Supply the internal timeline, not just the vendor's letter.** The deadline anchors to your institution's own earliest documented awareness, which is frequently earlier than when the provider's formal notice lands — a tracker built only from the vendor letter will overstate how much time is left.

2. **Don't pre-resolve a disputed awareness date before handing it over.** If different teams logged different "we found out" moments, give the model all of them. It will flag the conflict and use the earlier date conservatively rather than you having to adjudicate it first — adjudication is exactly what the flag is for.

3. **Give per-record data-element detail, not a one-line batch description.** "Various customer data" for the whole export produces a batch of Cannot Determine rows; actual field-level detail (SSN present? account number plus access code? biometric?) is what lets most records resolve cleanly.

4. **Paste your actual rule text or policy if you have it.** Without it, every citation is deliberately generic ("the 30-day individual-notice provision") and flagged as unconfirmed — which is correct behavior, not a bug, but supplying your own excerpt gets you pinpoint paragraph citations instead.

5. **A disputed awareness date produces two deadlines, not one.** When the internal timeline doesn't settle on a single "we found out" moment, the output gives you a provisional deadline (from the earliest candidate) and an alternate deadline (from the later candidate) side by side — so you can see exactly what resolving the dispute one way or the other would cost you in days, not just a caveat that a dispute exists.
