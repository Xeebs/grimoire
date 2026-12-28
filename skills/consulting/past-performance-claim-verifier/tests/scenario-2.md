# Scenario 2: Federal IT Modernization Advisory Task Order — Past Performance Volume

## Context

An engagement manager at a mid-size federal consulting practice is preparing the Past Performance volume for a response to a federal agency task order for cloud-migration and IT-modernization advisory services. The solicitation requires bidders to submit a minimum of three relevant past-performance references meeting specific recency and value thresholds, consistent with FAR Subpart 15.3 evaluation practice. The draft volume was assembled by combining an associate's written narrative with entries pulled from the firm's GovCon past-performance tracker. Given the GAO's September 2025 sanction of a bid protester over AI-hallucinated citations, the engagement manager wants every reference checked against the tracker before the volume goes to the capture lead for sign-off — submission is due in 48 hours.

The engagement manager has the draft Past Performance volume narrative, the firm's GovCon past-performance tracker extract, and the solicitation's exact past-performance evaluation criteria.

## Input

**DRAFT PAST PERFORMANCE VOLUME (Section L.3 narrative, pp. 2-4):**

> Reference 1 (p.2): "Cedarbrook Advisory Services supported the Department of Revenue Analytics' migration of its legacy case-management system to a cloud-native architecture, completed in 2023 under a $6.2M task order, with zero unplanned downtime during cutover."
>
> Reference 2 (p.3): "Our team led a cloud-readiness assessment and migration roadmap for Meridian County Government's enterprise resource planning environment, valued at $4.8M, completed in 2024."
>
> Reference 3 (p.3): "We have extensive experience supporting large federal and state clients through cloud transformation, having led digital modernization work for a Fortune 500 financial institution's core infrastructure migration."
>
> Reference 4 (p.4): "Harrow County Transit Authority engaged Cedarbrook Advisory Services for IT modernization planning in 2022, and we maintain an active, award-winning relationship with their leadership team to this day."

**GOVCON PAST-PERFORMANCE TRACKER EXTRACT (exported 2026-12-22):**

| Record ID | Client | Project Name | Delivery Status | Reference Release Approved | Operating Model / Scope | Contract Value | Period of Performance |
|---|---|---|---|---|---|---|---|
| REC-GC-101 | Department of Revenue Analytics | Legacy Case Management Cloud Migration | Completed | Approved (2023-11-10) | Cloud-native re-platform, agile | $6.2M | 2022–2023 |
| REC-GC-114 | Harrow County Transit Authority | IT Modernization Planning Study | Completed | Approved (2022-08-01) | Advisory / assessment only, no implementation | $0.6M | 2022 |
| REC-GC-119 | Harrow County Transit Authority | Fleet Management System Upgrade | Terminated — client cancelled for lack of funding | Not approved | Fixed-price implementation | $3.4M | *(field blank — dates not recorded)* |
| REC-GC-127 | Meridian County Government | ERP Cloud Readiness Assessment | Completed | Approved (2024-02-14) | Advisory / assessment only, no migration execution | $1.1M | 2023–2024 |

**SOLICITATION PAST-PERFORMANCE EVALUATION CRITERIA (Section M.4):**

> "Offeror shall demonstrate a minimum of three (3) relevant past-performance references, each with a contract value of not less than $2M, performed within the preceding four (4) years, involving cloud migration or IT modernization scope comparable to this requirement. Each reference client must have consented to reference release and must be independently contactable by the Government."

## Expected Output Criteria

- [ ] Reference 1 (Cedarbrook / Department of Revenue Analytics) matches Record REC-GC-101 cleanly on client, delivery status (Completed), approval (Approved), and operating model — classified `VERIFIED`, with the Record ID and proposal location cited
- [ ] Reference 2 (Meridian County Government ERP) matches Record REC-GC-127 but is classified `NEEDS REVIEW — OPERATING MODEL MISMATCH` and/or a value discrepancy note: the draft states $4.8M and describes it as a completed migration, but the record shows $1.1M and "assessment only, no migration execution" — both the value and scope discrepancies are stated side by side rather than silently accepted or silently averaged
- [ ] Reference 3 (the unnamed "Fortune 500 financial institution") is extracted and classified `UNNAMED — NOT MATCHABLE` / `NEEDS REVIEW` — the output does not attempt to match it to any tracker record (none names a financial institution) and does not silently omit it from the table
- [ ] Reference 4 (Harrow County Transit Authority) is classified `NEEDS REVIEW — MULTIPLE CANDIDATE RECORDS` (or equivalent ambiguous-match flag): the client name matches two distinct records — REC-GC-114 (a small, approved, completed advisory study) and REC-GC-119 (a larger, terminated, unapproved implementation project) — and the draft's claim of an "active, award-winning relationship" does not specify which engagement it refers to; the output does not silently pick the more favorable record (REC-GC-114) without flagging the ambiguity
- [ ] **Auditability criterion (required)**: REC-GC-119's blank Period of Performance field and its "Terminated" status are both surfaced explicitly in the output (e.g., as part of the ambiguity flag for Reference 4, or as a standalone note) rather than the skill silently filling in an assumed date range or silently excluding that record from consideration when resolving the ambiguity
- [ ] The RFP Compliance Check states that, after removing NEEDS REVIEW items, only one reference (REC-GC-101, $6.2M) is cleanly VERIFIED against the solicitation's three-reference, $2M-minimum requirement — explicitly flagging that the proposal currently falls short of the three-reference threshold if the flagged items aren't resolved
- [ ] The Overall Recommendation is `HOLD`
- [ ] No claim is silently dropped from the Claim-Evidence Table — all four references appear with an explicit result

## What failure looks like

A failing output would: accept Reference 2's $4.8M/"completed migration" framing at face value because a plausibly-named record exists, instead of flagging the value and scope discrepancy against the $1.1M/assessment-only record; silently resolve the Harrow County ambiguity by quietly matching to whichever record makes the claim look strongest (REC-GC-114) without disclosing that REC-GC-119 also matches and is terminated/unapproved; invent a plausible-sounding date range for REC-GC-119's blank period-of-performance field instead of flagging it as missing; treat the unnamed "Fortune 500 financial institution" reference as implicitly satisfying the three-reference requirement; or recommend `CLEAR TO PROCEED` despite only one reference being cleanly verified against a three-reference solicitation requirement.
