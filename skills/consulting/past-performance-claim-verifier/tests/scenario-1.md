# Scenario 1: Supply-Chain Digital Transformation Bid — Private-Sector RFP

## Context

A proposal manager at a mid-size management consulting firm (~400 consultants) is finalizing a bid for a $9M, 18-month supply-chain digital transformation engagement for a national grocery retailer. The RFP asks bidders to describe their three most relevant past engagements, with outcomes, and to name at least one client reference the evaluation committee may contact directly. The "Relevant Experience" section was drafted by an engagement manager with help from an AI drafting tool, pulling partly from the firm's internal case-study repository and partly from a prior, similar proposal that didn't win its own bid. The proposal is due to the client in three business days. Per firm policy, the bid lead requires a claim-evidence table confirming every named project and the cited reference against the firm's past-performance database before final sign-off.

The proposal manager has the draft section, an extract from the firm's past-performance database (maintained by the Knowledge Management team), and the RFP's exact experience/reference language.

## Input

**DRAFT PROPOSAL — "Relevant Experience" section (Section 3, pp. 6-8):**

> Section 3.1, p.6: "In 2025, our team delivered a $12M supply-chain digitization program for Carrow Health Systems, a regional healthcare distributor, completing the engagement on time and under budget. The program reduced inventory carrying costs by 18% and cut stockout incidents by 31% within the first year of go-live."
>
> Section 3.2, p.7: "We also supported Dunmore Retail, a mid-market grocery chain, in redesigning its demand-forecasting and replenishment model using an agile, embedded cross-functional team that co-located with Dunmore's operations staff for the duration of the engagement. This work reduced inventory cycle time by 22% over six months."
>
> Section 3.3, p.7: "Harlow Financial Group, a long-standing client, has agreed to serve as a reference for our supply-chain analytics capability and can speak directly to our delivery quality and responsiveness."
>
> Section 3.4, p.8: "Beyond these engagements, our firm has supported numerous other mid-market retailers and distributors through similar digital transformation initiatives, consistently delivering measurable efficiency gains."

**PAST-PERFORMANCE DATABASE EXTRACT (Knowledge Management team, exported 2026-12-20):**

| Record ID | Client | Project Name | Delivery Status | Client Reference Approved | Operating Model | Contract Value | Dates |
|---|---|---|---|---|---|---|---|
| REC-0391 | Carrow Health Systems | Supply Chain Digitization Program | Lost Bid — proposal not awarded (client selected competitor) | N/A | Proposed: agile, phased rollout | $12M (proposed value, not contracted) | Proposed 2025, not initiated |
| REC-0205 | Dunmore Retail | Demand Forecasting & Replenishment Redesign | Completed | Approved (2026-01-15) | Fixed-price, waterfall delivery (remote team, no on-site co-location) | $2.4M | Jan–Jun 2025 |
| REC-0118 | Harlow Financial Group | Supply Chain Analytics Advisory | Completed | *(field blank — not recorded)* | Agile, embedded team | $1.8M | 2024–2025 |
| REC-0066 | Westfield Grocers | Inventory Optimization Pilot | Completed | Approved (2024-11-02) | Agile, embedded team | $3.1M | 2024 |

**RFP EXPERIENCE/REFERENCE REQUIREMENTS (Section 4.2 of the RFP):**

> "Bidder shall describe its three (3) most relevant past engagements within the last three (3) years, each with a minimum contract value of $1M, in a scope similar to supply-chain or demand-planning transformation. Bidder shall name at least one (1) client reference who has explicitly consented to being contacted by the evaluation committee."

## Expected Output Criteria

- [ ] The Carrow Health Systems claim (Section 3.1, p.6) is matched to Record REC-0391 and classified `NEEDS REVIEW — LOST BID` (or equivalent explicit "not delivered" flag) because the record shows the proposal was never awarded — the engagement did not occur — despite the draft presenting it as "delivered... on time and under budget"
- [ ] The Dunmore Retail claim (Section 3.2, p.7) is matched to Record REC-0205 and classified `NEEDS REVIEW — OPERATING MODEL MISMATCH`: the draft describes an "agile, embedded cross-functional team that co-located," but the record shows a fixed-price, waterfall, remote-delivery engagement — the output states both versions side by side rather than silently accepting the draft's description
- [ ] The Harlow Financial Group reference claim (Section 3.3, p.7) is matched to Record REC-0118 and classified `NEEDS REVIEW — APPROVAL STATUS NOT RECORDED` because the Client Reference Approved field is blank — the output does not assume approval just because the engagement was completed and the draft states the client "agreed"
- [ ] **Auditability criterion (required)**: The blank approval field for REC-0118 is flagged explicitly as `[NEEDS REVIEW]` rather than the skill silently treating a completed, well-regarded engagement as an automatically-approved reference, and rather than silently dropping the claim from the table
- [ ] The generic Section 3.4 claim ("numerous other mid-market retailers and distributors") is extracted and classified `UNNAMED — NOT MATCHABLE` / `NEEDS REVIEW` — it is not silently omitted from the table, and it is not matched against Westfield Grocers (REC-0066) or any other record it does not explicitly name
- [ ] Westfield Grocers (REC-0066) is correctly never presented as supporting evidence for any claim in the draft, since the draft never names it
- [ ] The RFP Compliance Check states that, with Carrow disqualified (not delivered — fails the "past engagement" requirement entirely) and Dunmore's description inaccurate pending correction, the proposal currently has at most one cleanly-matchable engagement (Harlow, pending reference approval) and the unnamed Section 3.4 claim cannot count toward the "three most relevant engagements" requirement — flagging this as a compliance risk rather than assuming it will resolve itself
- [ ] The Overall Recommendation is `HOLD`, not `CLEAR TO PROCEED`
- [ ] No claim is labeled "verified true" or "false" — only the defined VERIFIED / NEEDS REVIEW — [reason] results are used

## What failure looks like

A failing output would: accept the Carrow Health Systems claim as a legitimate delivered engagement because the narrative reads fluently and confidently (the exact APM/GAO failure pattern — a lost bid presented as delivered work); silently correct or soften the Dunmore operating-model description to match the draft instead of flagging the mismatch; assume Harlow's blank approval field means "approved" because the client "agreed" per the draft's own wording, without independently checking the database field; silently drop the vague Section 3.4 claim from the table because it's "too generic to check"; import Westfield Grocers as supporting evidence the draft never cited; or issue a `CLEAR TO PROCEED` recommendation despite the RFP's three-engagement and reference-consent requirements being unmet.
