---
name: subprocessor-change-objection-deadline-calculator
description: Given an AI vendor's sub-processor change notice and the executed DPA that governs it, computes the exact objection deadline, checks it against the practitioner's internal review cycle, and drafts a deadline-safe objection notice — for Privacy Counsel and Vendor Contracts Managers tracking AI-vendor DPA notices.
industry: legal
role: Privacy Counsel / Vendor Contracts Manager
trigger: A Privacy Counsel or Vendor Contracts Manager receives (or is forwarded) an AI vendor's sub-processor change notice — email, portal alert, or RSS/changelog entry — and must determine, before the objection window closes, whether and by when the organization must respond under the governing DPA.
---

## Context

AI vendors (Anthropic, OpenAI, DocuSign, Adyen, PeopleForce, and similar) notify customers when they add, remove, or replace a sub-processor. The objection mechanism and window length live in the **executed DPA**, not the notice itself, and differ by vendor and by DPA version/amendment (e.g., a vendor's current DPA may give 15 days from notice with silence deemed consent, while an older signed version gave 10 days). Practitioners currently reconcile this by hand across vendor notice emails, RSS feeds, and whichever signed DPA PDF they can locate — a process prone to missing the window entirely, especially when the window is shorter than the organization's own internal security/legal review cycle. This skill is invoked at the moment a notice lands, not during initial DPA negotiation or renewal review.

## Required Inputs

The practitioner must supply:
1. **The sub-processor change notice** — the full text of the vendor's notice (email with headers, portal/changelog text, or RSS entry), including whatever date information it carries.
2. **The governing DPA** — the executed DPA text, or at minimum the sub-processor notification/objection clause section(s), with enough context to identify which version/amendment is in force (signature date, effective date, or amendment history).
3. **The internal review cycle length** (optional but strongly recommended) — e.g., "our vendor risk review takes 10 business days per Policy §4.2." If omitted, the skill still computes the deadline but cannot perform the risk comparison and must say so.
4. **The specific sub-processor/vendor name in question**, if the notice covers multiple additions/removals and the practitioner only needs one tracked.

## Instructions

1. **Extract the notice date.** Pull the exact date the notice was sent or posted, citing where it came from (e.g., email `Date:` header, portal "last updated" timestamp, RSS `<pubDate>`). If no reliable date is present — a forwarded email with stripped headers, an undated portal snapshot — do not substitute today's date or any assumed date. Mark `[NEEDS REVIEW: notice date not found/ambiguous — state why]` and compute no deadline from it.

2. **Identify the governing DPA version.** Match the vendor and effective/signature date of the supplied DPA against the notice. If more than one DPA or amendment is supplied and it is not clear which is currently in force (e.g., no signature date, conflicting effective dates, an "effective upon posting" clause with no posting date), do not default to the newest or oldest version. Mark `[NEEDS REVIEW: cannot determine which DPA version governs — state the conflicting candidates]`.

3. **Locate and quote the objection clause.** Cite the exact section/clause number and quote (or closely paraphrase with quotation marks around operative language) the sentence(s) that set: the window length, whether it runs in calendar or business days, the starting trigger (date of notice vs. date of receipt), and what happens on silence (deemed consent vs. no default stated).

4. **Compute the objection deadline.** Deadline = notice date + window length from step 3, using the day-counting convention (calendar/business) stated in the clause. Show the arithmetic (e.g., "Notice: 2026-11-30 + 15 calendar days = 2026-12-15"). If the clause's day-counting convention is itself ambiguous (says "days" with no qualifier and the DPA has no governing default elsewhere), state the ambiguity and compute both calendar- and business-day readings rather than picking one silently.

5. **Check against the internal review cycle.** If an internal review cycle length was provided, compare it to the time remaining between notice date and deadline. Flag explicitly when the review cycle meets or exceeds the objection window (procurement risk) and state the margin in days.

6. **Draft the objection notice, if requested or if the window check flags risk.** Check the notice and DPA for a required objection format or channel (designated contact address, subject-line convention, portal submission form). If one is specified, follow it exactly and cite where it came from. If none is specified, use a professional default (see Output Format) and label it as a default, not a vendor requirement. The draft is always a **draft for counsel review** — never represent it as sent.

7. **Surface conflicts, do not resolve them unilaterally.** If the notice doesn't clearly state which sub-processor or which product/service line it applies to, or if two supplied DPA excerpts contradict each other, present both readings and mark the ambiguity rather than picking the more conservative or more convenient one.

## Output Format

```
## Notice Summary
- Vendor: {name}
- Sub-processor change: {added/removed/replaced — name, function}
- Notice date: {date} — Source: {quoted line/header the date came from, or [NEEDS REVIEW]}

## Governing DPA & Clause
- DPA version/effective date: {identified version, or [NEEDS REVIEW: ...]}
- Clause cited: {Section #} — "{quoted operative text}"
- Window: {N} {calendar|business} days from {trigger event}
- Silence outcome: {deemed consent / no default stated / NEEDS REVIEW}

## Objection Deadline Calculation
{notice date} + {N} {calendar|business} days = **{computed deadline date}**
(Show business-day calculation explicitly if applicable, noting any holidays assumed or flagged as unknown.)

## Risk Check vs. Internal Review Cycle
- Internal review cycle: {N days, or "not provided — risk check skipped"}
- Margin: {days of slack or shortfall} — {flag if review cycle ≥ window}

## Draft Objection Notice
[DRAFT — FOR COUNSEL REVIEW, NOT SENT]
To: {per DPA/notice-specified contact, or "[NEEDS REVIEW: no designated contact found]"}
Subject: {per required convention, or sensible default}
Body: {objection text referencing the specific sub-processor, notice date, and DPA clause}

## Needs Review
- {bulleted list of every flag raised above, or "None — all inputs were unambiguous."}
```

## Auditability

- Every computed date and window length must carry an inline citation to its source: the DPA section number and quoted clause text for the window/trigger/silence rule, and the specific notice line/header for the notice date. A deadline with no citation attached is not acceptable output.
- Any gap or ambiguity — missing notice date, unclear governing DPA version, undefined day-counting convention, no designated objection contact, notice silent on which sub-processor/product it covers — is marked inline with `[NEEDS REVIEW: ...]` stating precisely what is missing or conflicting. The skill never substitutes a default window, a default date, or "today" to fill the gap.
- When a genuine ambiguity exists (e.g., two DPA versions both plausibly in force), the skill presents both readings side by side rather than silently choosing one, and states why it cannot resolve the conflict from the supplied documents.
- The skill does not represent any computed deadline as legal advice on whether to object — it reports the mechanical deadline and the procurement-timing risk only; the decision to object is left to the practitioner.

## Constraints

- Do not assume a default objection window (e.g., "most DPAs give 30 days") when the clause cannot be located in the supplied DPA text — flag it instead.
- Do not pick a DPA version to apply when multiple versions are supplied and precedence is unclear — flag it instead of guessing based on recency.
- Do not treat an undated notice as dated "today" or as dated by whatever metadata is most convenient (e.g., email arrival time in a client with stripped headers) without flagging the uncertainty.
- Do not send, submit, or represent the drafted objection notice as sent. It is always output as a draft pending counsel sign-off.
- Do not advise on whether the organization *should* object on substantive grounds (security posture of the new sub-processor, data transfer mechanism adequacy, etc.) — that is outside this skill's scope; flag it as a separate substantive-review question if the input raises it.
- Do not silently merge or average conflicting day-counts (e.g., averaging a 10-day and 15-day clause) — always resolve via citation or flag.
