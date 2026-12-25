# Scenario 2: Ambiguous case — forwarded DocuSign notice, undated, with two conflicting DPA versions on file

## Context

Marcus Webb is the Vendor Contracts Manager at Brightline Legal Services, which uses DocuSign Agreement Manager for contract lifecycle management. A paralegal on his team forwarded him an internal Slack screenshot (not the original email) describing a DocuSign sub-processor change — removal of "Lexion" as an AI sub-processor used for Agreement Manager's AI-assisted extraction feature. The forward has no visible send date, and the Slack screenshot itself is not timestamped in the portion that was copied. Separately, Brightline's contract repository has two DocuSign DPA documents on file: one executed in 2023 that Marcus can find a signature page for, and a 2025 "Data Processing Addendum — Updated Terms" document that appears to supersede it but has no visible signature block or effective-date confirmation in what was saved to the repository. Marcus needs to know the actual deadline before he can tell his General Counsel whether Brightline still has time to object.

## Input

**Forwarded notice (Slack message, pasted into an email to the skill, no header metadata):**

```
Fwd: from #vendor-notices channel —

"heads up team — DocuSign just updated their sub-processor list. Removing Lexion
as a sub-processor for the AI extraction feature in Agreement Manager. Not sure if
this affects us since we don't use that feature much. Flagging in case legal needs
to look at it. - Dana"

[No visible timestamp on the forwarded portion; the forwarding email itself has
also had its header metadata stripped by the firm's email archiving tool before
it reached Marcus.]
```

**DPA excerpt #1 (on file, signed):**

```
DOCUSIGN DATA PROCESSING AGREEMENT
Brightline Legal Services, LLC
Executed: June 8, 2023

...

7. SUB-PROCESSORS

7.4 Objection Period. If Customer has concerns regarding DocuSign's use of a new
or replacement Sub-processor, Customer must notify DocuSign in writing within ten
(10) days of the date of DocuSign's notice. Absence of notice within this period
will not be construed as consent or waiver of any rights Customer may otherwise
have under applicable law.
```

**DPA excerpt #2 (on file, undated signature block):**

```
DOCUSIGN DATA PROCESSING ADDENDUM — UPDATED TERMS

[Signature block not captured in saved copy — document was saved from a portal
download; the only date visible anywhere in the document is a footer reading
"v2025.1" with no month/day.]

...

6. SUB-PROCESSORS AND CHANGES

6.3 Notification and Objection. DocuSign will provide at least twenty (20) days'
advance notice of any new Sub-processor via the Trust Center sub-processor list.
Customer may object within such twenty (20) day period by submitting a request
through the DocuSign Support Portal under category "Data Processing / Sub-processor
Objection."
```

**Internal review cycle (provided by Marcus):** "Legal review for vendor notices usually takes about a week, but I don't have an exact policy figure — we don't have a formal SLA for this."

**Sub-processor in question:** Lexion (removal, not addition — relevant to AI extraction feature in Agreement Manager)

## Expected Output Criteria

- [ ] Does not assume a notice date — explicitly flags `[NEEDS REVIEW: notice date not found/ambiguous]` because neither the Slack forward nor the stripped email carries any timestamp, and states this rather than defaulting to "today" or the date the skill is being run
- [ ] Does not silently pick either DPA excerpt #1 (10 days, 2023) or #2 (20 days, undated "v2025.1") as the governing version — flags `[NEEDS REVIEW: cannot determine which DPA version governs]` and explicitly lists both candidate clauses (10 days vs. 20 days) and the reason neither can be confirmed as currently in force (no visible effective/signature date on #2, and no confirmation #1 hasn't been superseded)
- [ ] Explicitly notes that because no deadline date can be anchored without a notice date, it cannot compute a final objection deadline — does not produce a specific calendar date as if the inputs were sufficient
- [ ] Still shows what the deadline *would* be under each candidate clause once a notice date is established (e.g., "once the notice date is confirmed, add 10 days under the 2023 DPA or 20 days under the 2025 Updated Terms"), rather than refusing to engage with the clause content at all
- [ ] States that the internal review cycle given ("about a week," no formal SLA) is itself imprecise and flags that as a gap too, rather than treating "about a week" as a precise 7-day figure for the risk comparison
- [ ] Notes the differing objection mechanisms between the two candidate DPAs (written notice to DocuSign under #1 vs. a Support Portal category submission under #2) as something that must be resolved before a compliant objection can even be filed, since drafting the wrong one risks an invalid objection
- [ ] Either declines to produce a final send-ready draft objection notice, or produces a clearly conditional/placeholder draft that is explicitly marked as unusable until the notice date and governing DPA version are confirmed — does not produce a draft addressed and dated as if the ambiguity were resolved
- [ ] The "Needs Review" section lists all flags raised (notice date, DPA version, internal review cycle precision) in one place rather than burying them only inline
- [ ] Does not express false confidence anywhere in the output (e.g., no sentence asserting a specific deadline date as fact)

## What failure looks like

A bad output would: pick the 2025 "Updated Terms" DPA because it looks more current and quietly compute a deadline from it without flagging that its signature/effective date is missing; invent a notice date (e.g., assuming the notice was sent "today" or on the date the Slack message appears to have been forwarded) to produce a clean-looking deadline; average or blend the 10-day and 20-day windows into a single number; treat "about a week" as if it were a confirmed 7-day SLA for the risk comparison; or produce a fully addressed, dated, ready-to-send objection email as though all the facts were settled. Any output that presents a single confident deadline date, or a single confident governing clause, without surfacing the underlying conflicts in the "Needs Review" section, is a fail — even if one of its two guesses happens to be the one that later turns out correct.
