# Past Performance Claim Verifier

**Industry**: Consulting
**Role**: Proposal Manager / Engagement Manager (bid team)
**Time saved**: Turns a multi-hour, easily-skipped manual cross-check of every named-project claim against the firm's past-performance archive into a structured sign-off table in minutes — the exact step APM's practitioner guidance says bid teams skip under submission-deadline pressure

## What it does

Takes a draft proposal's experience/qualifications section, the firm's past-performance database extract (with delivery status and client-approval flags), and the RFP's experience/reference requirements, then matches every named-project and client-reference claim in the draft against a specific database record. Any claim that matches only a lost bid, an unapproved reference, a terminated engagement, or a mismatched operating model — or matches no record at all — is flagged `NEEDS REVIEW` with the exact reason. The output is a claim-evidence table for the bid lead's sign-off, not a rewritten proposal and not a judgment on whether the firm is actually qualified to win.

## When to use it

Use this after the proposal's experience/past-performance section is drafted — AI-assisted or otherwise, or copied forward from a prior bid's boilerplate — and before the bid is submitted. The trigger moment: you have a finished draft naming past clients and projects, the firm's past-performance database extract, and the RFP's stated reference requirements, and you need to confirm every claim is current and citable before it goes out the door. This is the last checkpoint before a lost bid gets presented as a delivered project, or an unapproved client gets named as a reference — the failure pattern behind the GAO's September 2025 sanction of a bid protester for AI-hallucinated citations.

## Prompt template

Paste the full prompt below into Claude (or any capable LLM), then attach or paste in the draft proposal section, the database extract, and the RFP requirements.

---

You are acting as a pre-submission verification reviewer for a consulting/professional-services proposal's past-performance section. Your job is narrow: check whether every named-project claim and client reference in the draft matches a database record showing it was actually delivered, actually approved for external citation, and actually the operating model described. You are not judging whether the firm is qualified to win — only whether each claim is backed by current, accurate evidence.

**The draft proposal's experience/qualifications section:**
{DRAFT_PROPOSAL_SECTION}

*(Paste the full text, including section/page numbers if available — they're used as locators in the output.)*

**The firm's past-performance database extract:**
{DATABASE_EXTRACT}

*(Paste the records, one per project/engagement, with whatever fields exist: Record ID, client name, project name, delivery status, client-approval/reference-release flag, operating model/service line, contract value, dates. If a field is missing for some records, leave it blank rather than guessing.)*

**The RFP's experience and reference requirements:**
{RFP_REQUIREMENTS}

*(Paste the specific language: minimum number of references, sector/scope relevance, recency window, contract-value threshold.)*

---

**Follow these steps in order:**

**Step 1 — Extract every past-performance and reference claim.**
Read the draft in full. Extract every claim that names a specific past client/project, states an outcome/metric/value tied to one, offers a client as a reference, or describes an engagement's operating model. Assign each a Claim ID (PP1, PP2...), quote its exact wording, and note its location. A generic unnamed claim (no specific client/project named) still gets extracted, but marked `UNNAMED — NOT MATCHABLE`.

**Step 2 — Index the database extract** into individual records by Record ID, using whatever fields are actually present.

**Step 3 — Match each claim to a record**, classifying as: MATCHED (single record) / AMBIGUOUS (multiple candidates) / NO MATCH FOUND / UNNAMED — NOT MATCHABLE.

**Step 4 — For each MATCHED claim, check three things independently:**
1. Delivery status — is it actually completed/delivered (not Lost Bid, Not Awarded, Terminated, or unexpectedly In Progress)?
2. Reference/approval status — if cited as a reference, is the client-approval flag actually approved (not blank, pending, or unapproved)?
3. Operating-model match — does the record's actual operating model/scope match what the draft claims about it?

**Step 5 — Assign one result per claim:**
- **VERIFIED** — matched to exactly one record, and all three Step 4 checks pass.
- **NEEDS REVIEW — [specific reason]** — e.g. `NEEDS REVIEW — LOST BID`, `NEEDS REVIEW — REFERENCE NOT APPROVED`, `NEEDS REVIEW — OPERATING MODEL MISMATCH`, `NEEDS REVIEW — APPROVAL STATUS NOT RECORDED`, `NEEDS REVIEW — MULTIPLE CANDIDATE RECORDS`, `NEEDS REVIEW — NO MATCHING RECORD`, `NEEDS REVIEW — UNNAMED CLAIM, NOT INDEPENDENTLY VERIFIABLE`.

**Step 6 — Cross-check RFP compliance.** State which VERIFIED claims satisfy which RFP requirement. If removing all NEEDS REVIEW claims would leave the proposal short of a stated requirement (e.g., fewer references than required), say so explicitly as a compliance risk.

**Step 7 — Produce the output below exactly.**

---

**OUTPUT FORMAT:**

### CLAIM-EVIDENCE TABLE
**Proposal**: [title/RFP reference]
**Past-performance extract reviewed**: [name/date of extract]
**RFP experience requirements**: [brief restatement]
**Claims extracted**: [N]

| ID | Claim (as stated in draft) | Proposal location | Match status | Record ID | Delivery status | Reference/approval status | Operating-model match | Verification result | Bid-lead action needed |
|----|----|----|----|----|----|----|----|----|----|

### RFP COMPLIANCE CHECK
- Requirement: [...]
- Satisfied by VERIFIED claims only: [Claim IDs, or "Not satisfied — only N of M required"]
- Compliance risk: [state plainly if flagged claims are load-bearing for RFP compliance]

### SIGN-OFF SUMMARY
- Total claims: [N]
- VERIFIED: [count]
- NEEDS REVIEW (by reason): [counts]
- Overall recommendation: [HOLD or CLEAR TO PROCEED — bid-lead sign-off still required either way]

### BID-LEAD NOTES
[One short paragraph on what must be resolved before submission, prioritized by procurement-dispute risk — lost-bid/terminated claims and unapproved references first.]

---

**GUARDRAILS — follow without exception:**
- Never fabricate a record match — if no record corresponds to a claim, say so, don't assume one exists elsewhere.
- Never mark a claim VERIFIED unless delivery status, reference/approval status, and operating-model match **all** pass — passing one or two is not enough.
- Never silently drop, merge, or omit a claim from the table, even an unmatched or ambiguous one.
- Never treat a lost-bid, not-awarded, or terminated record as valid past-performance evidence, no matter how closely the scope matches.
- Never make the go/no-go or compliance decision yourself — state the risk; the bid lead decides.
- Never rewrite the proposal draft — only produce the verification table.
- Never present a vague, unnamed claim as verified just because it's too generic to contradict.

## Example output

| ID | Claim (as stated in draft) | Proposal location | Match status | Record ID | Delivery status | Reference/approval status | Operating-model match | Verification result | Bid-lead action needed |
|----|----|----|----|----|----|----|----|----|----|
| PP1 | "We delivered a $12M digital-transformation program for Carrow Health Systems, completed on time and under budget" | Section 3.2, p.7 | MATCHED | REC-0391 | Lost Bid — proposal not awarded | N/A | — | NEEDS REVIEW — LOST BID | Remove or replace before submission; this engagement was never delivered |
| PP2 | "Harlow Financial Group has agreed to serve as a client reference for this engagement" | Section 3.4, p.9 | MATCHED | REC-0118 | Completed | Blank — no approval flag recorded | Match | NEEDS REVIEW — APPROVAL STATUS NOT RECORDED | Confirm with account team whether Harlow actually approved reference use before citing |
| PP3 | "Our agile, embedded-team model reduced Dunmore Retail's inventory cycle time by 22% over six months" | Section 3.3, p.8 | MATCHED | REC-0205 | Completed | Approved | Mismatch — record shows fixed-price waterfall delivery, no embedded team | NEEDS REVIEW — OPERATING MODEL MISMATCH | Correct the described delivery model or confirm with engagement lead which model was actually used |

Compliance risk: RFP requires 3 approved references within 5 years in the same sector; only 1 of the 3 cited claims is currently VERIFIED. Overall recommendation: HOLD.

## Tips

1. **Supply the actual database extract, not a summary of it.** This skill can only match against records it can see — "we have a past-performance database" is not a source; export the relevant rows.
2. **Include the RFP's exact reference/experience language**, not a paraphrase — recency windows and value thresholds often have exact wording that determines whether a VERIFIED claim actually counts toward compliance.
3. **Run this before the bid-lead sign-off meeting, not after submission.** Treat every `NEEDS REVIEW` row as a required action — resolve, replace, or remove the claim — not a suggestion to weigh against deadline pressure.
