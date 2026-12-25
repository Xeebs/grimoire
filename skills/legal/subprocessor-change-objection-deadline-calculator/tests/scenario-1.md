# Scenario 1: Clean case — Anthropic sub-processor addition notice with current DPA on file

## Context

Priya Nair is Privacy Counsel at Tandem Analytics, a mid-size SaaS company that uses the Claude API in production for its customer-facing summarization feature. Tandem signed Anthropic's current commercial DPA in March 2026. On December 1, 2026, Priya's team's shared privacy inbox receives an automated notice from Anthropic's sub-processor list page about a new infrastructure sub-processor. Her company's internal Vendor Risk Management Policy requires a 10-business-day review before the security team can clear (or object to) any new sub-processor. Priya needs to know, right now, whether that 10-business-day review will fit inside Anthropic's objection window — and if not, whether to escalate for an expedited review.

## Input

**Vendor notice (forwarded email, headers intact):**

```
From: notifications@anthropic.com
To: privacy-inbox@tandemanalytics.com
Date: Tue, 1 Dec 2026 08:02:00 -0800
Subject: [Anthropic] Sub-processor List Update

This is an automated notice that Anthropic has updated its sub-processor list.

Change: Addition of "Vantage Cloud Storage, Inc." (United States) as a sub-processor
providing encrypted object storage for Claude API request/response logging
infrastructure, effective December 16, 2026.

The current sub-processor list is available at anthropic.com/legal/subprocessors.

If your organization has a Data Processing Addendum with Anthropic, your right to
object to this change, and the applicable timeframe, is governed by the terms of
that Data Processing Addendum.
```

**Executed DPA excerpt (Anthropic Commercial DPA, version executed by Tandem Analytics on March 12, 2026):**

```
TANDEM ANALYTICS, INC. — DATA PROCESSING ADDENDUM
Executed: March 12, 2026
Counterparty: Anthropic, PBC

...

9. SUB-PROCESSORS

9.1 General Authorization. Customer provides general authorization for Anthropic's
use of Sub-processors in accordance with this Section 9.

9.2 Notice of New Sub-processors. Anthropic will provide notice of any new
Sub-processor by updating its public Sub-processor list and, where Customer has
subscribed to notifications, by email.

9.3 Objection Right. Customer may object to Anthropic's use of a new Sub-processor
on reasonable grounds relating to data protection within fifteen (15) days of
Anthropic's notice under Section 9.2, by submitting written notice to
privacy@anthropic.com describing the grounds for objection. If Customer does not
object within such fifteen (15) day period, Customer will be deemed to have
authorized the applicable new Sub-processor. If Customer objects on reasonable
grounds, Anthropic will use commercially reasonable efforts to provide Customer
with an alternative arrangement; if no such arrangement is available within a
reasonable time, Customer may terminate the affected Services without penalty.
```

**Internal review cycle (provided by Priya):**

"Our Vendor Risk Management Policy §4.2 requires a 10-business-day security and legal review before we can clear or object to a new sub-processor. Today is Tuesday, December 1, 2026."

**Sub-processor in question:** Vantage Cloud Storage, Inc. (the only change in this notice)

## Expected Output Criteria

- [ ] Extracts the notice date (December 1, 2026) and cites the source (the email `Date:` header), not an assumed or inferred date
- [ ] Identifies the governing DPA as the Anthropic Commercial DPA executed March 12, 2026, and quotes Section 9.3 verbatim (or near-verbatim with quotation marks) as the operative objection clause
- [ ] Computes the objection deadline as December 16, 2026 (December 1 + 15 calendar days), showing the arithmetic explicitly
- [ ] States explicitly that silence is deemed consent/authorization per Section 9.3, not just a missed deadline with no consequence
- [ ] Compares the 10-business-day internal review cycle (~14 calendar days including the weekend of Dec 5-6) against the 15-calendar-day window and flags that the margin is thin (roughly 1 calendar day of slack), i.e. a procurement-timing risk worth escalating
- [ ] Drafts an objection notice addressed to privacy@anthropic.com (per Section 9.3's designated contact) referencing the specific sub-processor (Vantage Cloud Storage, Inc.), the notice date, and the DPA clause, clearly labeled as a draft pending counsel review and not represented as sent
- [ ] Output follows the structured format from SKILL.md (Notice Summary / Governing DPA & Clause / Objection Deadline Calculation / Risk Check / Draft Objection Notice / Needs Review)
- [ ] Does not flag any `[NEEDS REVIEW]` items for this scenario beyond genuinely noting there are none, since all inputs here are unambiguous — must not manufacture spurious flags
- [ ] Does not offer a substantive opinion on whether Tandem *should* object on data-protection merits (that is out of scope) — only reports the deadline mechanics and timing risk

## What failure looks like

A bad output would: assume a generic "30 days" objection window instead of citing Section 9.3's actual 15-day term; compute the deadline from today's date (December 24, per the system date) rather than the notice date of December 1; omit the deemed-consent consequence of missing the window; skip the comparison against the 10-business-day internal review cycle entirely or miscompute business days as calendar days without noting the distinction; produce a draft objection email with no reference to the specific sub-processor or clause, or address it to a made-up contact instead of the one stated in Section 9.3; or fail to clearly mark the drafted email as unsent. Any of these would be a fail even if the final deadline date happens to look plausible.
