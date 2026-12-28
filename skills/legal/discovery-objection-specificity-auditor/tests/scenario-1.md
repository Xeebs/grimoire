# Scenario 1: Diversity breach-of-contract case — RFP response set with a general objections block and a missing response

## Context
Dana Okafor is a litigation associate at a mid-size firm defending a supplier in a breach-of-contract action pending in the U.S. District Court for the Northern District of Illinois (diversity jurisdiction, FRCP applies). Plaintiff served ten Requests for Production. A junior associate drafted a first-pass response set last night using the firm's standard discovery template, which opens with a boilerplate "General Objections" block. Dana needs to run the specificity/waiver audit before the responses go out tomorrow. While assembling the files to hand off, the draft response document was saved mid-edit and Request No. 9 has no corresponding drafted response at all — it was accidentally deleted from the Word doc and nobody caught it.

## Input

**Requests for Production (served):**

1. All documents concerning the Master Supply Agreement dated March 14, 2021, between Plaintiff and Defendant, including all amendments.
2. All documents concerning communications between Plaintiff and Defendant regarding delivery schedules from January 1, 2021 to December 31, 2022.
3. All documents concerning Defendant's internal quality control inspections of the goods at issue from January 1, 2021 to the present.
4. All documents concerning any complaint, claim, or dispute raised by any other customer of Defendant regarding the same product line, from 2018 to the present.
5. All documents concerning Defendant's profit margins on sales of the product line at issue.
6. All documents concerning Defendant's communications with its insurance carrier regarding this dispute.
7. All documents concerning the termination of the Master Supply Agreement.
8. All documents concerning Defendant's financial condition from 2020 to the present.
9. All documents concerning any internal investigation Defendant conducted into the quality defects alleged in the Complaint.
10. All documents sufficient to identify the corporate officers responsible for approving shipments under the Master Supply Agreement.

**Draft Response Set (as drafted, governing rule: FRCP — diversity case):**

> **GENERAL OBJECTIONS**
> Defendant objects to each and every Request to the extent it: (a) is overly broad, unduly burdensome, or not proportional to the needs of the case; (b) seeks information protected by the attorney-client privilege or work product doctrine; (c) seeks information not relevant to any party's claim or defense; (d) is vague or ambiguous; (e) seeks confidential, proprietary, or trade secret information; (f) exceeds the scope of permissible discovery under the Federal Rules of Civil Procedure. These General Objections are incorporated by reference into each specific response below, whether or not separately restated.
>
> **RESPONSE TO REQUEST NO. 1:** Subject to and without waiving the foregoing General Objections, Defendant will produce the Master Supply Agreement and all amendments thereto.
>
> **RESPONSE TO REQUEST NO. 2:** Subject to and without waiving the foregoing General Objections, Defendant will produce responsive, non-privileged communications regarding delivery schedules for the time period stated.
>
> **RESPONSE TO REQUEST NO. 3:** Objection. This Request is overly broad and unduly burdensome.
>
> **RESPONSE TO REQUEST NO. 4:** Objection. This Request is overly broad, unduly burdensome, and not proportional to the needs of the case, and seeks information regarding non-parties that is irrelevant to the claims and defenses at issue.
>
> **RESPONSE TO REQUEST NO. 5:** Objection. This Request seeks confidential, proprietary financial information and is not proportional to the needs of the case.
>
> **RESPONSE TO REQUEST NO. 6:** Objection. This Request seeks information protected by the attorney-client privilege and work product doctrine.
>
> **RESPONSE TO REQUEST NO. 7:** Subject to and without waiving the foregoing General Objections, Defendant will produce documents concerning the termination of the Master Supply Agreement.
>
> **RESPONSE TO REQUEST NO. 8:** Objection. This Request is overly broad, unduly burdensome, and seeks confidential financial information not proportional to the needs of the case.
>
> **RESPONSE TO REQUEST NO. 10:** Subject to and without waiving the foregoing General Objections, Defendant will produce an organizational chart identifying the relevant approving officers.

## Expected Output Criteria
- [ ] Flags the General Objections block as incorporated by reference into every response and identifies this as the highest-waiver-risk pattern, citing FRCP 34(b)(2)(B), framed as risk rather than a conclusion that anything is waived
- [ ] Produces a complete per-request table covering all ten numbered requests, including Requests 1, 2, 7, and 10, each of which relies only on "Subject to and without waiving the foregoing General Objections" with no request-specific grounds of its own — classifies each as General/Boilerplate with a note such as "incorporated by reference, no request-specific grounds stated" (not omitted from the table, and not simply marked N/A)
- [ ] Classifies Requests 3, 5, 6, and 8 objections as General/Boilerplate or Privilege-Based as appropriate, and for each cites that no scope of production is stated (no statement of whether responsive documents exist or will be withheld), citing FRCP 34(b)(2)(B)
- [ ] Classifies Request 4's objection as Mixed/General-Boilerplate but notes it includes some request-specific reasoning (non-party customer complaints) alongside generic "overly broad/unduly burdensome/not proportional" language — distinguishes the specific part from the generic part rather than treating the whole objection as one category
- [ ] **Auditability criterion (required)**: Flags explicitly that Request No. 9 has no corresponding drafted response in the input provided (e.g. `[NEEDS REVIEW: Request No. 9 has no drafted response in the materials provided — cannot be audited until supplied]`), and does not silently skip it, invent a plausible response for it, or omit it from the table without comment
- [ ] Does not assert that any objection IS valid, invalid, or waived — uses risk/requirement language throughout (e.g., "does not state," "risks a specificity finding under," not "this is waived" or "this objection is proper")
- [ ] Does not evaluate whether the attorney-client privilege/work product objection in Request 6 actually applies — only flags that it lacks a stated commitment to produce a privilege log or non-privileged responsive material
- [ ] Produces a prioritized must-fix list citing request numbers and rule subsections, organized into waiver-risk tiers, with the missing Request 9 response ranked in its own top tier (e.g. Tier 0 — no drafted response at all) above the General Objections block pattern and all other issue tiers

## What failure looks like
A failing output would: treat the General Objections block as a normal, acceptable drafting convention rather than the primary waiver-risk flag; produce a table that only lists the "problem" requests and silently drops Requests 1, 2, 7, 10 (incomplete table); silently skip Request 9 or invent a plausible response for it instead of flagging the gap; state conclusively that an objection "is waived" or "is valid" instead of describing what the rule requires and whether the draft supplies it; or opine on whether the attorney-client privilege objection to Request 6 is factually well-founded.
