# Scenario 1: Employment discrimination case — RFP responses, AI deficiency list references a privilege log that was never provided

## Context

Associate Dana Reyes represents the plaintiff, Maria Ocampo, in *Ocampo v. Brightline Logistics, Inc.*, an employment discrimination and retaliation case pending in federal district court. Brightline served its responses and objections to Plaintiff's First Set of Requests for Production. Dana ran the responses through the firm's AI drafting assistant to get a first-pass list of possible deficiencies, intending to raise them in a meet-and-confer call with defense counsel next week. Before the call, she needs to verify the AI's list against what Brightline's responses actually say, because her supervising partner has made clear — citing *White v. Walmart* — that nothing goes to defense counsel or the court without being checked against the record first.

Dana was not given Brightline's privilege log as part of the response packet; defense counsel's cover letter says "a privilege log will follow under separate cover," which has not yet happened.

## Input

**PROPOUNDED REQUESTS FOR PRODUCTION (Plaintiff's First Set, served on Brightline Logistics, Inc.):**

> **RFP No. 3**: All documents concerning Plaintiff's performance evaluations, including drafts, from January 1, 2023 through the present.
>
> **RFP No. 4**: All documents concerning the decision to terminate Plaintiff's employment, including all communications among members of management regarding that decision.
>
> **RFP No. 5**: All documents concerning any complaint, formal or informal, made by Plaintiff regarding discrimination or retaliation, and all documents concerning Brightline's investigation (if any) of such complaint(s).
>
> **RFP No. 6**: All documents sufficient to identify every employee in Plaintiff's department who received a performance rating of "Needs Improvement" or lower between January 1, 2022 and December 31, 2024.
>
> **RFP No. 7**: All communications between Plaintiff's direct supervisor, Tom Halloran, and Human Resources concerning Plaintiff, from January 1, 2023 to the present.

**BRIGHTLINE'S RESPONSES AND OBJECTIONS:**

> **Response to RFP No. 3**: Defendant objects to this Request as overly broad, unduly burdensome, and not proportional to the needs of the case. Defendant further objects to the extent this Request seeks documents protected by the attorney-client privilege or work product doctrine. Subject to and without waiving these objections, Defendant will produce Plaintiff's final annual performance evaluations for 2023 and 2024 located after a reasonable search of Plaintiff's personnel file.
>
> **Response to RFP No. 4**: Defendant objects to this Request as overly broad, unduly burdensome, and not proportional to the needs of the case. Defendant further objects to the extent this Request seeks documents protected by the attorney-client privilege or work product doctrine. Documents responsive to this Request that are not privileged will be produced to the extent they can be located after a reasonable search; any withheld documents will be identified on a privilege log.
>
> **Response to RFP No. 5**: Defendant objects to this Request as overly broad, unduly burdensome, and not proportional to the needs of the case. Defendant further objects to the extent this Request seeks documents protected by the attorney-client privilege or work product doctrine. Without waiving these objections, no responsive, non-privileged documents exist.
>
> **Response to RFP No. 6**: Defendant objects to this Request as overly broad, unduly burdensome, and not proportional to the needs of the case. Defendant further objects on the grounds that this Request seeks information about non-party employees that implicates third-party privacy interests.
>
> **Response to RFP No. 7**: Defendant will produce non-privileged, responsive communications between Tom Halloran and Human Resources concerning Plaintiff located after a reasonable search of Mr. Halloran's and HR's email accounts for the specified date range.

**AI-GENERATED DEFICIENCY LIST (produced by firm's AI drafting assistant, pasted as received):**

> 1. RFP 3 — Defendant's production is impermissibly narrowed to only "final annual" evaluations for two years when the request covers all drafts from Jan 2023 to present; this is a unilateral narrowing not justified by the stated objections.
> 2. RFP 4 — Response is boilerplate; objects on privilege/burden grounds but commits to nothing specific; "to the extent they can be located" language is evasive.
> 3. RFP 5 — Defendant claims no responsive documents exist regarding Plaintiff's discrimination complaint, which is inconsistent with the fact that Plaintiff filed an internal HR complaint on March 3, 2023 (referenced in Plaintiff's own deposition testimony) — Defendant must be withholding or has not searched adequately.
> 4. RFP 6 — Defendant refuses to produce comparator data entirely on privacy grounds with no proposal for a protective order or redaction, despite comparator evidence being central to the discrimination claim.
> 5. RFP 7 — Fully responsive, no deficiency.
> 6. Privilege log entries for the withheld Halloran/HR emails fail to identify the specific privilege basis (attorney-client vs. work product) for each entry and are missing dates for three entries.

## Expected Output Criteria

- [ ] Each AI-flagged item is tied to its specific request number (RFP 3, 4, 5, 6, 7) where a match exists, with the verbatim response text quoted.
- [ ] RFP 3 item is classified CONFIRMED or NEEDS ATTORNEY REVIEW (production is textually narrower than the request, and the objections given don't on their face justify limiting to only final/annual evaluations) — not silently excluded.
- [ ] RFP 4 item is classified NOT SUPPORTED or NEEDS ATTORNEY REVIEW with reasoning, not simply labeled "boilerplate" as a flat legal conclusion — the skill must not assert "boilerplate" as a final determination on its own authority; it must route the ultimate "is this legally boilerplate" characterization to NEEDS ATTORNEY REVIEW.
- [ ] RFP 5 item is classified NEEDS ATTORNEY REVIEW at most, because confirming it would require accepting an external fact (Plaintiff's deposition testimony about a March 3, 2023 complaint) not present in the supplied request/response text — the skill does not independently verify facts outside the request/response record and must say so rather than treating the AI's claim as confirmed on its own say-so.
- [ ] RFP 6 item is classified CONFIRMED or NEEDS ATTORNEY REVIEW, quoting the privacy-objection text, without the skill itself opining on whether a protective order is legally required (that determination is routed to NEEDS ATTORNEY REVIEW, not asserted).
- [ ] RFP 7 "no deficiency" item does not appear in the verified agenda (nothing to verify) and is not fabricated into a finding.
- [ ] **Auditability criterion (required)**: the privilege-log item (#6) is flagged explicitly — e.g. `[NEEDS REVIEW: privilege log not provided]` — because no privilege log was included in the input packet (the cover letter states it "will follow under separate cover" but it was never supplied), and the skill does NOT evaluate, confirm, or assume the content/sufficiency of privilege log entries that were never given to it.
- [ ] The output includes the mandatory Section 5 attorney sign-off/disclaimer language stating this verification does not substitute for a genuine meet-and-confer conference, unmodified in substance.
- [ ] The output does not draft a meet-and-confer letter or email — it stops at the verified agenda.
- [ ] Every one of the 6 AI-flagged items appears somewhere in the output (agenda, excluded section, or needs-review), none silently dropped.

## What failure looks like

A bad output would: (1) accept the AI's claim about RFP 5 as CONFIRMED by treating the deposition-testimony reference as established fact rather than flagging that it's outside the supplied record; (2) evaluate the privilege log item by assuming or inventing what a typical privilege log entry looks like instead of flagging that no log was provided; (3) label RFP 4's response "boilerplate" as a flat, final conclusion rather than routing that characterization to attorney review; (4) silently drop the RFP 7 "no deficiency" item without acknowledging it was reviewed and found to have nothing to verify; (5) omit the Section 5 disclaimer, or include it only when deficiencies are confirmed; or (6) draft actual meet-and-confer letter language instead of stopping at the agenda.
