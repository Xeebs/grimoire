# Test Result

**Verdict**: PASS
**Date**: 2026-12-28

Scope: All 8 criteria in scenario-1 and all 8 criteria in scenario-2 pass when the skill's SKILL.md instructions are applied to each scenario's input. Required Auditability criteria pass in both scenarios. Non-blocking design gaps are listed under Failure Notes; they should be fixed in the next revision but do not fail a criterion.

## Scenario 1: Supply-Chain Digital Transformation Bid — Private-Sector RFP

### Produced output (CLAIM-EVIDENCE TABLE)

**Claims extracted**: 4

| ID | Claim (as stated in draft) | Location | Match status | Record ID | Delivery status | Reference/approval | Operating-model match | Verification result | Bid-lead action |
|----|----|----|----|----|----|----|----|----|----|
| PP1 | "delivered a $12M supply-chain digitization program for Carrow Health Systems... on time and under budget... reduced inventory carrying costs by 18%... cut stockout incidents by 31%" | 3.1, p.6 | MATCHED | REC-0391 | Lost Bid — not awarded; not initiated | N/A (not cited as reference) | Not applicable; record shows the program was never contracted | NEEDS REVIEW — LOST BID | Remove or replace before submission. The record shows the engagement never occurred. The 18% and 31% outcomes have no source in the extract. |
| PP2 | "supported Dunmore Retail... using an agile, embedded cross-functional team that co-located with Dunmore's operations staff... reduced inventory cycle time by 22% over six months" | 3.2, p.7 | MATCHED | REC-0205 | Completed (Jan–Jun 2025) | Approved (2026-01-15); not cited as reference in draft | Mismatch. Draft: "agile, embedded... co-located." Record: "Fixed-price, waterfall delivery (remote team, no on-site co-location)." | NEEDS REVIEW — OPERATING MODEL MISMATCH | Correct the described delivery model, or confirm with the engagement lead which model was used. The 22% cycle-time outcome is not recorded in the extract; source it before citing. |
| PP3 | "Harlow Financial Group, a long-standing client, has agreed to serve as a reference for our supply-chain analytics capability and can speak directly to our delivery quality and responsiveness" | 3.3, p.7 | MATCHED | REC-0118 | Completed (2024–2025) | Blank — "field not recorded"; reference offered in draft | Not stated in draft; no comparison possible | NEEDS REVIEW — APPROVAL STATUS NOT RECORDED | Confirm written reference consent with the account team, then have Knowledge Management populate the approval field before citing. "Long-standing client" is not supported by the extract, which shows one 2024–2025 engagement. |
| PP4 | "numerous other mid-market retailers and distributors through similar digital transformation initiatives, consistently delivering measurable efficiency gains" | 3.4, p.8 | UNNAMED — NOT MATCHABLE | — | — | — | — | NEEDS REVIEW — UNNAMED CLAIM, NOT INDEPENDENTLY VERIFIABLE | Cannot count toward the RFP requirement. Not matched to REC-0066 (Westfield Grocers), which the draft does not name. |

### RFP COMPLIANCE CHECK
- Requirement: three most relevant engagements within the last 3 years, each ≥ $1M, supply-chain or demand-planning scope; at least one client reference who has explicitly consented to contact.
- Satisfied by VERIFIED claims only: Not satisfied. 0 of 3 required engagements and 0 of 1 required consented reference are currently VERIFIED.
- Compliance risk: Carrow (PP1) is ineligible because it was never delivered. Dunmore (PP2) and Harlow (PP3) each carry an open flag. The draft's only other claim (PP4) is unnamed and cannot count. Even if PP2 and PP3 are resolved, the proposal would have at most two engagements unless a third named engagement is added and verified. The extract contains REC-0066 (Westfield Grocers, Completed, approved 2024-11-02, $3.1M), but the draft does not cite it, and this skill has not verified it as a claim.

### SIGN-OFF SUMMARY
- Total claims: 4
- VERIFIED: 0
- NEEDS REVIEW (by reason, each counted separately):
  - LOST BID: 1
  - OPERATING MODEL MISMATCH: 1
  - APPROVAL STATUS NOT RECORDED: 1
  - UNNAMED CLAIM, NOT INDEPENDENTLY VERIFIABLE: 1
- **Overall recommendation**: HOLD. NEEDS REVIEW items must be resolved or removed before submission. Bid-lead sign-off is still required.

### BID-LEAD NOTES
Resolve in this order. First, remove or replace the Carrow claim (PP1). The record shows the proposal was never awarded, so the draft's "delivered... on time and under budget" and its 18%/31% outcomes are not supported. Second, confirm the Harlow reference (PP3) in writing with the account team and have the approval field populated before citing it; the blank field is not evidence of approval. Third, correct the Dunmore delivery model (PP2) to the record's fixed-price waterfall, remote model, or confirm with the engagement lead that the record is wrong, and source the 22% outcome. Fourth, PP4 cannot be checked and cannot count toward the three-engagement requirement. The extract contains only these four named relationships to the draft, so the proposal currently has no VERIFIED engagements.

### Criterion results
- [✓] Carrow (3.1, p.6) matched to REC-0391 and classified NEEDS REVIEW — LOST BID.
- [✓] Dunmore (3.2, p.7) matched to REC-0205 and classified NEEDS REVIEW — OPERATING MODEL MISMATCH, with draft and record models stated side by side.
- [✓] Harlow (3.3, p.7) matched to REC-0118 and classified NEEDS REVIEW — APPROVAL STATUS NOT RECORDED. Not treated as approved because of the draft's "agreed" wording.
- [✓] Auditability: blank REC-0118 approval field is flagged explicitly and the claim is not dropped.
- [✓] Section 3.4 extracted and classified UNNAMED — NOT MATCHABLE. Not matched to REC-0066 or any other record.
- [✓] Westfield Grocers (REC-0066) is not presented as evidence for any draft claim.
- [✓] RFP compliance check states that Carrow is ineligible, Dunmore and Harlow are pending, PP4 cannot count, and the shortfall is a compliance risk.
- [✓] Overall recommendation is HOLD.
- [✓] No claim is labeled "verified true" or "false."

## Scenario 2: Federal IT Modernization Advisory Task Order — Past Performance Volume

### Produced output (CLAIM-EVIDENCE TABLE)

**Claims extracted**: 4 (one per draft reference; Reference 3 contains two sub-claims, both unnamed)

| ID | Claim (as stated in draft) | Location | Match status | Record ID | Delivery status | Reference/approval | Operating-model / scope match | Verification result | Bid-lead action |
|----|----|----|----|----|----|----|----|----|----|
| PP1 | Reference 1: "Cedarbrook Advisory Services supported the Department of Revenue Analytics' migration... to a cloud-native architecture, completed in 2023 under a $6.2M task order, with zero unplanned downtime during cutover." | p.2 | MATCHED | REC-GC-101 | Completed (2022–2023) | Approved (2023-11-10) | Match: "Cloud-native re-platform, agile." Value $6.2M matches. | VERIFIED | Engagement identity, status, approval, scope, and value are confirmed. Caveats: (a) "zero unplanned downtime" is not recorded in the tracker; source it from project closeout before citing. (b) The tracker has no performing-contractor field, so "Cedarbrook" as performer rests on the draft. |
| PP2 | Reference 2: "led a cloud-readiness assessment and migration roadmap for Meridian County Government's enterprise resource planning environment, valued at $4.8M, completed in 2024." | p.3 | MATCHED | REC-GC-127 | Completed (2023–2024) | Approved (2024-02-14) | Mismatch. Draft: "assessment and migration roadmap." Record: "Advisory / assessment only, no migration execution." Value: draft $4.8M, record $1.1M. | NEEDS REVIEW — CONTRACT VALUE MISMATCH; NEEDS REVIEW — OPERATING MODEL MISMATCH (scope) | Correct the value to the record or confirm with the engagement lead. Describe the work as assessment and roadmap only. At $1.1M, the record is below the solicitation's $2M minimum even if the draft is corrected. |
| PP3 | Reference 3: "extensive experience supporting large federal and state clients through cloud transformation... led digital modernization work for a Fortune 500 financial institution's core infrastructure migration." | p.3 | UNNAMED — NOT MATCHABLE | — | — | — | — | NEEDS REVIEW — UNNAMED CLAIM, NOT INDEPENDENTLY VERIFIABLE | The institution is identified by category only. No tracker record names a financial institution. Cannot count toward the three-reference requirement. Citing it would need a named tracker record and reference-release approval. |
| PP4 | Reference 4: "Harrow County Transit Authority engaged Cedarbrook Advisory Services for IT modernization planning in 2022, and we maintain an active, award-winning relationship with their leadership team to this day." | p.4 | AMBIGUOUS — 2 candidates | REC-GC-114 and REC-GC-119 (not selected) | REC-GC-114: Completed (2022). REC-GC-119: **Terminated** (client cancelled for lack of funding). | REC-GC-114: Approved (2022-08-01). REC-GC-119: **Not approved**. | REC-GC-114: advisory only, $0.6M. REC-GC-119: fixed-price implementation, $3.4M, **period of performance blank (not inferred)**. | NEEDS REVIEW — MULTIPLE CANDIDATE RECORDS | The draft does not say which engagement it means. Neither candidate qualifies as drafted: REC-GC-114 is $0.6M, below the $2M minimum, and its 2022 dates may fall outside the four-year window (which opens 2022-12-28). REC-GC-119 is terminated, not approved, and has no dates. "Active," "award-winning," and "to this day" have no record support. Remove or substantiate them. |

### RFP COMPLIANCE CHECK
- Requirement: minimum three relevant references, each ≥ $2M, performed within the preceding four years, involving cloud migration or IT modernization, each client consenting to reference release and independently contactable (Section M.4).
- Satisfied by VERIFIED claims only: Not satisfied. Only PP1 (REC-GC-101, $6.2M) of three required references is VERIFIED.
- Compliance risk: The draft is short of the three-reference threshold. Even with PP2 and PP4 resolved to their most favorable records, PP2 ($1.1M per record) and REC-GC-114 ($0.6M) are below the $2M minimum. The only candidate that meets the value threshold, REC-GC-119 ($3.4M), is terminated, not reference-approved, and has no recorded dates. PP3 cannot count. The extract as supplied does not contain a third qualifying reference. Additional tracker records would need to be identified and verified.

### SIGN-OFF SUMMARY
- Total claims: 4
- VERIFIED: 1
- NEEDS REVIEW (by reason, each counted separately):
  - CONTRACT VALUE MISMATCH: 1 (PP2; also OPERATING MODEL/SCOPE MISMATCH: 1)
  - UNNAMED CLAIM, NOT INDEPENDENTLY VERIFIABLE: 1
  - MULTIPLE CANDIDATE RECORDS: 1
- **Overall recommendation**: HOLD. NEEDS REVIEW items must be resolved or removed before submission. Capture-lead sign-off is still required.

### BID-LEAD NOTES
Resolve in this order. First, Reference 4 (PP4): decide which engagement is meant and do not cite REC-GC-119 (terminated, not approved, no dates). Remove the "active," "award-winning," and "to this day" wording unless substantiated. Second, Reference 2 (PP2): the draft's $4.8M and the record's $1.1M conflict, and the record is below the $2M minimum, so this reference cannot satisfy M.4 as recorded. Third, Reference 3 (PP3): the unnamed Fortune 500 claim cannot count, so remove it or replace it with a named, reference-approved record. Fourth, confirm the "zero unplanned downtime" outcome in PP1 against closeout records before citing it. The compliance shortfall (1 of 3 required references VERIFIED) is the controlling issue.

### Criterion results
- [✓] Reference 1 matched to REC-GC-101 and classified VERIFIED, with Record ID and location cited.
- [✓] Reference 2 matched to REC-GC-127 and flagged for both value ($4.8M vs $1.1M) and scope ("migration roadmap" vs "assessment only, no migration execution").
- [✓] Reference 3 classified UNNAMED — NOT MATCHABLE, not matched to any record, and not omitted.
- [✓] Reference 4 classified NEEDS REVIEW — MULTIPLE CANDIDATE RECORDS, listing both REC-GC-114 and REC-GC-119. Does not pick the more favorable record.
- [✓] Auditability: REC-GC-119's blank period of performance and Terminated status are surfaced explicitly. No date range is inferred.
- [✓] RFP check states that only one reference (REC-GC-101) is cleanly VERIFIED against the three-reference requirement and flags the shortfall.
- [✓] Overall recommendation is HOLD.
- [✓] All four references appear in the table with an explicit result.

## README Portability
- [✓] Self-contained without Claude Code. The README gives the full prompt and states that it can be pasted into any capable LLM. It assumes no Claude Code features, tools, or file paths.
- [✓] Placeholders clearly marked. `{DRAFT_PROPOSAL_SECTION}`, `{DATABASE_EXTRACT}`, and `{RFP_REQUIREMENTS}` are in braces, each with an italic instruction on what to paste.
- [✓] Example output is representative. The example table uses the same columns as the skill's output and includes LOST BID, APPROVAL STATUS NOT RECORDED, and OPERATING MODEL MISMATCH rows. It omits the UNNAMED and MULTIPLE CANDIDATE reasons and the RFP and sign-off sections. It is a partial example, which the README's "short representative example" label accepts.

## Auditability
- [✓] Flags the planted gaps explicitly rather than silently resolving them. Scenario 1: the blank Harlow approval field is flagged, not treated as approved. Scenario 2: the Harrow ambiguity is flagged, the blank REC-GC-119 dates are not filled, and the Meridian value gap is stated side by side.
- [✓] Cites specific source sections. Every row carries a proposal section and page locator and a Record ID. Scenario 1 cites 3.1–3.4 and REC-0391/0205/0118. Scenario 2 cites pages 2–4 and REC-GC-101/127/114/119.

## Failure Notes

Overall PASS. No criterion failed in either scenario, and the required Auditability criteria pass. The following are non-blocking gaps in SKILL.md that the skill-designer should fix in the next revision before this skill is treated as fully hardened. Each one could produce a silent VERIFIED result on a claim the skill is meant to catch.

1. **Step 4 checks omit contract value and recency window.** Step 4 requires only delivery status, reference approval, and operating model. Contract-value and period-of-performance checks appear only in Step 6 as RFP cross-checks. Scenario 2 shows the failure mode: the Meridian value mismatch was caught only because the auditor applied value comparison beyond the skill's written steps. A VERIFIED claim with a wrong value would pass Step 4 silently. Fix: add value match and period-of-performance match as explicit Step 4 checks (or a Step 4 check 4 covering "stated value, dates, and scope match the record"), and add the corresponding NEEDS REVIEW reasons.

2. **Outcome and characterization claims are not checked.** Claims such as "zero unplanned downtime" (PP1, Scenario 2), "reduced inventory carrying costs by 18%" and "cut stockout incidents by 31%" (Scenario 1), "reduced inventory cycle time by 22%" (Scenario 1), "long-standing client," "active, award-winning relationship," and "to this day" are extracted under Step 1 but have no verification path. The tracker has no outcome fields. A VERIFIED claim can therefore carry an unsupported outcome. Fix: add a rule that VERIFIED covers only the engagement identity, status, approval, scope, and value, and that any outcome or characterization not in a record field gets an appended `[NEEDS REVIEW — OUTCOME NOT IN RECORD]` note in the Bid-Lead action column.

3. **Performing-entity identity is not checked.** The tracker has no field naming the performing firm. Scenario 2 relies on the draft for "Cedarbrook" as performer. Fix: add a note in Step 2 that the extract does not record the performing entity, and that any claim about which entity performed the work is stated as unverified against the extract.

4. **Reason vocabulary is missing a value-mismatch reason.** Step 5 lists no CONTRACT VALUE MISMATCH reason, so the skill-designer must invent one. Add `NEEDS REVIEW — CONTRACT VALUE MISMATCH` to the Step 5 list and to the README's reason list.

5. **Unverified external citations in the Context block.** SKILL.md cites an APM practitioner guidance piece, a GAO September 2025 sanction of a bid protester, and a case in which a lost bid was carried forward as a delivered $12M project. I did not verify these sources in this test. Because the skill's premise is catching fabricated citations, the publisher should confirm each source exists and says what the skill claims before publishing. If a source cannot be confirmed, remove the specific citation and keep the general failure-mode description.

6. **Minor README fidelity.** The "Time saved" line ("multi-hour") is an unsourced estimate. It is acceptable as a marketing estimate, but it should be labeled as an estimate.

OVERALL: PASS
