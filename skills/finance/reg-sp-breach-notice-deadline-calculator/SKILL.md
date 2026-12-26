---
name: reg-sp-breach-notice-deadline-calculator
description: Given a service provider's incident notice, the institution's internal awareness timeline, and an affected-customer record export, computes the amended Regulation S-P individual-notice deadline from the institution's own awareness date (not the provider's notice date), checks whether the provider's notice met its own timing obligation, tracks any Attorney General delay request, and flags which customer records fall within the sensitive-information notice trigger — for Chief Compliance Officers and Privacy Counsel at broker-dealers and registered investment advisers running an incident response.
industry: finance
role: Chief Compliance Officer / Privacy Counsel (broker-dealer or registered investment adviser)
trigger: A service provider (or an internal system) has reported an incident potentially involving unauthorized access to or use of customer information, and the CCO or Privacy Counsel must establish the institution's awareness date, compute the amended Regulation S-P 30-day individual-notice deadline from that date, confirm the provider's own notice arrived inside its required window, track any U.S. Attorney General delay request, and determine which affected individuals fall within the sensitive-information notice trigger.
---

## Context

The practitioner has, or needs to assemble, up to five things:

1. The **service provider's incident notice** — the vendor's communication to the institution, stating (where available) the vendor's own awareness date of the incident at its systems, the date it notified the institution, and what it knows about the scope of affected customer information.
2. The **institution's internal awareness timeline** — the institution's own log of when its personnel learned facts indicating unauthorized access to or use of customer information (SOC/helpdesk tickets, incident-response channel logs, compliance briefing notes, the vendor notice itself). This is the input that actually controls the deadline: under amended Reg S-P, the 30-day clock runs from the **covered institution's own awareness**, which can predate — and is never satisfied by waiting for — the provider's formal notice.
3. The **affected-customer record export** — a per-record list of individuals potentially affected, with whatever fields the institution has on data elements involved and any existing sensitivity classification or documented reasonable-investigation determination.
4. A **reference ("as of") date** — used only to classify the governing deadline as Open or Lapsed (Step 6 / Section VI), never to compute the deadline itself.
5. Optionally, an **Attorney General delay record** (request date, status) and the **institution's own Reg S-P rule excerpt or incident-response policy** quoting the governing provisions. Supplying the rule excerpt is strongly recommended: citation accuracy in this skill is only as good as the rule text it is given, and 17 CFR 248.30's paragraph lettering is handled accordingly (see Auditability).

Awareness-date determination is the single most error-prone step in this workflow: internal stakeholders often log different "we found out" moments (an automated alert, an informal vendor phone call, the vendor's formal written notice, a CCO briefing), and whichever one is latest is also the most convenient one for extending the clock. This skill does not pick the convenient date. It identifies the earliest documented point of institutional awareness and treats any unresolved disagreement about that date as a flagged open item for CCO/counsel sign-off — never as a judgment call the skill resolves on its own.

---

## Instructions

Follow these steps in sequence. Do not skip to Step 3 (deadline computation) before Step 2 (awareness-date determination) is fully worked through — the deadline is meaningless if anchored to the wrong date.

### Step 1 — Inventory the inputs

List what was provided: the service provider's incident notice, the internal awareness timeline, the customer record export, the reference date, any AG delay record, and any Reg S-P rule excerpt/policy. State explicitly which categories are missing. If the internal awareness timeline consists only of the vendor's notice (i.e., no independent institutional log), flag it:
`[NEEDS REVIEW: no internal awareness log provided beyond the vendor notice — confirm no earlier institutional awareness point exists before anchoring the deadline to the vendor notice date]`
Do not default to treating the vendor notice date as the awareness date just because it is the only date on hand.

### Step 2 — Determine the institution's awareness date

Review every dated entry in the internal awareness timeline (and the vendor notice, if it supplies an earlier point at which the institution had actual knowledge — e.g., an informal heads-up call logged before the formal letter). For each candidate date, record: the event, who logged it, and whether it reflects actual knowledge of facts indicating unauthorized access to or use of customer information (not mere anomaly detection with no link yet established to customer information, and not mere suspicion requiring further confirmation — but also not something the institution can wait to formally "confirm" past the point its own facts already support knowledge).

**Do not exclude a candidate from the dispute analysis solely because the entry itself says "not confirmed yet," "no confirmation yet," or similar hedging language at the time it was logged.** That hedging language only describes what was known at the moment of logging — it does not settle whether the entry later turns out to be the controlling awareness point. If any stakeholder in the record (CCO, Deputy CCO, IT, Operations, etc.) currently treats that earlier, then-unconfirmed entry as relevant to when the institution "knew," a live dispute exists over that date exactly as it would over any other candidate, and it must be carried into the dispute analysis below rather than screened out at the qualification stage.

- If all candidate dates agree, or only one qualifying date exists, state the **Awareness Date** with its source citation (e.g., "SOC ticket #4471, logged Nov 3, 2026, 14:02 — first institutional record linking the vendor's anomaly to customer account data").
- If candidate dates conflict or different stakeholders attribute awareness to different moments with no documented resolution, do not pick one silently. Adopt the **earliest** documented candidate as the provisional anchor for every downstream deadline calculation (the customer-protective default — a later anchor can only shorten, never lengthen, the time the institution has already used), and flag:
`[NEEDS REVIEW: awareness date disputed — [stakeholder/source A] logs [date], [stakeholder/source B] logs [date]; deadline below is calculated from the earlier date as a provisional, conservative anchor and requires CCO/counsel confirmation of the controlling awareness date before this tracker is relied upon]`
  **When a dispute is flagged, compute the 30-day deadline for EVERY candidate date in the dispute, not just the earliest one.** Label the deadline produced by the earliest candidate as the **provisional deadline** (the one currently governing for action purposes, per the conservative default above). For each later candidate, state its own resulting deadline as an **alternate deadline** — the date that would govern instead if that later candidate is ultimately found to be the controlling awareness date. State both explicitly, e.g.: "Provisional deadline: Dec 5, 2026 (30 days from the Nov 5 anchor). Alternate deadline: Dec 12, 2026 (30 days from Nov 12, if that date is instead found controlling)." Never present the dispute as a caveat with no visible date consequence — the alternate deadline is what lets the CCO see what is actually at stake in resolving the dispute.
- Never anchor the deadline to the date the provider's formal written notice was received if an earlier internal awareness point is documented. The provider's notice date and the institution's awareness date are different facts serving different purposes in this tracker (see Steps 3 and 4) — do not conflate them.

### Step 3 — Compute the individual-notice deadline

Deadline = Awareness Date (Step 2) + 30 days. Show the arithmetic explicitly. Separately note the rule's actual standard: notice is due "as soon as practicable," with 30 days as the **outer limit**, not a target — state this distinction so the output is not read as license to wait until day 30. If Step 2 flagged a disputed awareness date, carry forward both the provisional deadline and the alternate deadline(s) computed there — Section III must show both (see Output Format).

### Step 4 — Check the service provider's own notice timing

From the service provider's incident notice, extract the date it notified the institution, and the provider's own awareness date of the incident at its systems. If the provider's notice states only one internal date (e.g., a single "confirmed" or "detected" date), use that date. **If the provider's notice states two internal dates — an earlier detection/anomaly date and a later confirmation/determination date — use the later date (the one the provider's notice characterizes as when it "confirmed" or "determined" unauthorized access) as the provider's own awareness date for the elapsed-time calculation below.** Report the earlier detection date separately, as context, but do not use it as the anchor for assessing the provider's own timing obligation — a provider's notice obligation runs from when it determined unauthorized access occurred, not from when it first noticed an anomaly it had not yet linked to unauthorized access. State explicitly which of the two dates was used as the provider's own awareness date and why, when both are present.

Compute the elapsed time between the provider's own awareness date (as determined above) and the date it notified the institution.

- If both dates are stated: classify as **Within Expected Window** (notice given as soon as possible, and no more than 72 hours after the provider's own awareness) or **Outside Expected Window** (longer than 72 hours, or the provider's notice itself states a delay reason), citing both dates and the elapsed time.
- If the provider's own awareness date is not stated, classify as **Cannot Determine** and flag:
`[NEEDS REVIEW: service provider's incident notice does not state the provider's own awareness date — cannot assess whether the provider's notice to the institution met its timing obligation]`
- This check is informational for vendor oversight and remediation purposes. It never changes the Step 3 deadline — the institution's notice obligation runs from the institution's own awareness regardless of whether the provider's notice was timely.

### Step 5 — Track any Attorney General delay request

If an AG delay record is supplied: state the request date, status (Pending / Granted / Denied / Not Applicable), and — only if Granted with a stated duration — the revised deadline (original Step 3 deadline + the stated delay period), citing the record. If no AG delay record is supplied, state **Not Applicable — no delay request on record** rather than leaving the field blank or silently assuming one exists.

Never compute or imply a revised deadline from a delay that is Pending or Denied, or from a delay whose duration is not stated in the input.

### Step 6 — Classify the reference date against the governing deadline (Open/Lapsed)

Identify the **governing deadline**: if Step 5 found an AG delay request **Granted** with a stated duration, the governing deadline is that revised deadline; otherwise it is the original Step 3 deadline.

Compare the reference ("as of") date supplied in the inputs to the governing deadline:

- If the reference date is **on or before** the governing deadline, classify **Open**.
- If the reference date is **after** the governing deadline, classify **Lapsed**.
- If no reference date was supplied, do not assume today's date or any other date. Classify **Cannot Determine** and flag:
`[NEEDS REVIEW: no reference ("as of") date supplied — cannot classify the individual-notice deadline as Open or Lapsed]`

State which deadline was used as the governing deadline (original or AG-delay-adjusted) and why, citing back to Section III or V. This classification is informational status-tracking only — it never alters the governing deadline itself, and the governing deadline is never computed from the reference date (it is always Awareness Date + 30 days, or that figure plus a granted AG delay).

### Step 7 — Determine the sensitive-information notice trigger, per customer record

For each record in the affected-customer export, determine whether notice is triggered:

- **Notice Required** — the record's listed data elements include, or combine to include, a category the rule treats as sensitive customer information (e.g., Social Security number or other government ID number; financial account number, **bank routing number, or ACH/transfer routing-and-account-number combination**, with or without a separate security code, access code, or password when the combination alone permits access to funds; biometric data used for authentication; or any combination of name plus an account/financial/routing number; or, more generally, any data element or combination of elements that the governing rule text or firm policy treats as creating a reasonable likelihood of substantial harm or inconvenience if misused), **and** no documented reasonable-investigation determination on file states misuse has not occurred and is not reasonably likely to occur. Where the practitioner has supplied actual rule text or firm policy enumerating sensitive categories, apply that enumeration instead of (or alongside) this illustrative list, and cite it.
- **Not Required** — either the listed data elements do not fall within a sensitive category on the facts given, or a documented reasonable-investigation determination negating notice is on file for that record (cite it).
- **Cannot Determine** — the record's data elements are too vague or incomplete to classify (e.g., "account data" with no further detail), or a reasonable-investigation determination is referenced but not supplied — whether or not a pre-existing Sensitivity Classification value is populated. A blank Sensitivity Classification field is not by itself a reason to mark a record Cannot Determine if the Data Elements column is specific enough to classify directly. Flag each Cannot Determine record individually:
`[NEEDS REVIEW: record [identifier/row] — data elements insufficiently specified to determine sensitive-information trigger; classify before this record can be marked Notice Required or Not Required]`

Never default an unclassified record to Not Required because the rest of the batch cleared, and never default it to Notice Required as a precaution without saying so — state the actual basis for every row, including "insufficient data to classify."

### Step 8 — Produce the output

Consolidate every flag raised in Steps 1–7 into the closing Open Items section. Leave the Escalation Owner field blank in every row of the per-record and milestone tables — this skill does not assign ownership; the CCO fills it in.

---

## Output Format

```
REG S-P INDIVIDUAL-NOTICE DEADLINE TRACKER — AI-ASSISTED, REQUIRES CCO/COUNSEL REVIEW
========================================================================================
Institution:            [from inputs, or [NEEDS REVIEW] if not provided]
Incident Reference:      [vendor/internal incident ID, if given]
Service Provider:        [name]
Reference Date:          [explicit date supplied, or [NEEDS REVIEW] if none given]

──────────────────────────────────────────────
I. INPUT INVENTORY
──────────────────────────────────────────────
[What was provided / what is missing, per Step 1]

──────────────────────────────────────────────
II. AWARENESS DATE DETERMINATION
──────────────────────────────────────────────
Candidate dates considered:   [table: Date | Source | Logged By | Qualifies as Awareness?]
Awareness Date adopted:        [date] — [basis, per Step 2]
Dispute flag (if any):          [NEEDS REVIEW ...] or "None — candidate dates agree"

──────────────────────────────────────────────
III. INDIVIDUAL-NOTICE DEADLINE CALCULATION
──────────────────────────────────────────────
Awareness Date:          [date]  ([Provisional — see dispute flag] if Step 2 flagged a dispute, else unqualified)
+ 30 days (outer limit):  [date] — [citation to rule provision or input-supplied policy text]
Standard note:            Notice is due "as soon as practicable" — 30 days is the outer limit, not a target.
Alternate deadline:       [date] — [candidate awareness date and source this is computed from] — shown ONLY when Step 2 flagged an awareness-date dispute; omitted entirely (not fabricated, not left as a blank placeholder) when awareness dates are undisputed. If more than two candidates are in dispute, list one alternate line per later candidate.

──────────────────────────────────────────────
IV. SERVICE PROVIDER NOTICE TIMING CHECK
──────────────────────────────────────────────
Provider's own awareness date:   [date or "not stated"]
Provider's notice to institution: [date]
Elapsed time:                      [value or "Cannot Determine"]
Classification:                    Within Expected Window / Outside Expected Window / Cannot Determine
Note: informational only — does not change Section III's deadline.

──────────────────────────────────────────────
V. ATTORNEY GENERAL DELAY STATUS
──────────────────────────────────────────────
Status: Not Applicable / Pending / Granted / Denied
Revised deadline (Granted only): [date, with arithmetic shown] or "N/A"

──────────────────────────────────────────────
VI. REFERENCE DATE STATUS
──────────────────────────────────────────────
Governing deadline used:  [date] — Original (Section III) / AG-delay-adjusted (Section V), [citation]
Reference Date:            [date, or "not supplied"]
Status:                     Open / Lapsed / Cannot Determine
Note: status-tracking only — never alters the governing deadline, which is never computed from the reference date.

──────────────────────────────────────────────
VII. SENSITIVE-INFORMATION NOTICE TRIGGER — PER RECORD
──────────────────────────────────────────────
| Record ID | Data Elements (per input) | Trigger Determination | Basis / Citation | Escalation Owner |
|---|---|---|---|---|
| ... | ... | Notice Required / Not Required / Cannot Determine | ... | [blank] |

──────────────────────────────────────────────
VIII. OPEN ITEMS FOR CCO/COUNSEL REVIEW
──────────────────────────────────────────────
[Consolidated list of every NEEDS REVIEW flag from Steps 1–7]

This tracker is AI-assisted and does not constitute legal advice or a final
regulatory determination. It does not draft the customer notification letter,
does not resolve a disputed awareness date, and does not bind the institution —
every Awareness Date, Notice Required/Not Required call, and deadline requires
CCO/counsel confirmation before action is taken or withheld.
```

---

## Auditability

- **Input gaps**: marked `[NEEDS REVIEW: ...]`, naming exactly what document, field, or fact is missing (e.g., no independent internal awareness log, a provider notice silent on its own awareness date, a customer record with no data-sensitivity classification).
- **Disputed or unresolved awareness date**: never silently resolved. The tracker adopts the earliest documented candidate as a conservative provisional anchor, states this explicitly, and flags the dispute with both candidate dates and sources for CCO/counsel confirmation — the deadline shown is provisional until that confirmation happens. An earlier candidate is never screened out of the dispute solely because it was logged with hedging language ("not confirmed yet") at the time — if any stakeholder currently treats it as relevant to awareness, it stays in the dispute analysis. Whenever a dispute exists, the tracker also shows the **alternate deadline** that the later candidate date would produce, so the CCO sees the actual date consequence of the dispute, not just a caveat with no visible effect.
- **Per-record sensitive-information calls**: every record is marked Notice Required, Not Required, or Cannot Determine with a stated basis — never left unmarked, never defaulted to Not Required for convenience, and never defaulted to Notice Required as an unstated precaution.
- **Citations**: every deadline and trigger determination cites its source — the specific timeline entry, ticket number, or document line it draws from, and the specific rule provision or input-supplied policy text it applies. Where the practitioner has not supplied the institution's own Reg S-P rule excerpt or policy, the skill cites the provision by its descriptive function (e.g., "the 30-day individual-notice provision," "the service-provider notice-timing provision," "the Attorney General delay provision") rather than asserting a specific CFR paragraph letter from memory, and states explicitly: `[NEEDS REVIEW: exact 17 CFR 248.30 paragraph citation not confirmed against primary rule text or firm policy — supply the rule excerpt or firm incident-response policy to cite the specific paragraph]`. If the practitioner does supply rule text or policy language, citations use the paragraph numbers as they appear in that supplied text.
- **Deadlines are never computed from the reference/"as of" date**: the deadline is always Awareness Date + 30 days (or the AG-delay-adjusted date); the reference date is used only, per Step 6, to classify that governing deadline as Open or Lapsed in Section VI — and, if no reference date was supplied, Section VI states Cannot Determine rather than assuming today's date.
- **The provider's notice-timing check never substitutes for the institution's own deadline**: Section IV is explicitly labeled informational, because the institution's 30-day clock runs from its own awareness regardless of whether the provider's notice to the institution was itself timely.

---

## Constraints

- Do not anchor the individual-notice deadline to the service provider's notice date when an earlier internal awareness date is documented. The clock runs from the institution's own awareness.
- Do not resolve a disputed or multi-sourced awareness date by picking the version most favorable to a longer deadline, or any version, without flagging the dispute. Use the earliest documented candidate as the provisional anchor and flag it for confirmation.
- Do not compute and show only the provisional deadline when a dispute exists — also compute and show the alternate deadline(s) that later candidate date(s) would produce. Do not show an alternate deadline line at all when awareness dates are undisputed — omit it, never fabricate one.
- Do not pick the provider's detection date over its confirmation date (or vice versa) as "the provider's own awareness date" without applying the Step 4 tie-breaker: when a provider's notice states both, use the later, confirmation/determination date as the provider's own awareness date, and report the earlier detection date only as context.
- Do not mark a customer record Notice Required or Not Required when its data elements or reasonable-investigation determination are not specified in the input. Mark it Cannot Determine and name exactly what is missing.
- Do not assert a specific 17 CFR 248.30 paragraph letter as a citation unless it appears in rule text or policy language the practitioner actually supplied. Cite by descriptive function and flag the paragraph as unconfirmed otherwise.
- Do not compute the Section IV provider-notice-timing classification as a substitute for, or input into, the Section III deadline — they are independent checks.
- Do not invent or assume a revised deadline for a Pending or Denied Attorney General delay request, or for a Granted request whose duration is not stated.
- Do not draft the customer notification letter, the regulatory filing, or any legal determination of compliance — this skill produces the deadline tracker and trigger map that inform that drafting, not the drafting itself.
- Do not fill in the Escalation Owner field — leave it blank for the CCO.
- Do not assume today's date for the reference date if none is supplied; flag its absence and do not compute Open/Lapsed status without it.
- Do not treat a batch of otherwise-clear customer records as justification for defaulting an unclear record in the same batch to either outcome — classify each record independently on its own stated facts.
