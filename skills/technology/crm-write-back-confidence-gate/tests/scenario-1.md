# Scenario 1: Discovery call — Meridian Logistics

## Context

Jordan Lee is an Account Executive at Flowstate (a WMS/logistics SaaS vendor). Jordan just finished a 32-minute discovery call with two stakeholders at Meridian Logistics: Dana Whit (VP Operations) and Sam Ruiz (IT Director). Flowstate's notetaker produced a timestamped transcript. Jordan is about to let the AI summarizer's draft CRM updates sync into Salesforce and wants the write-back gate to check them first.

## Input

**CRM Field Schema (Salesforce Opportunity object):**

| Field | Type | Notes |
|---|---|---|
| StageName | Picklist | Values: Prospecting, Qualification, Needs Analysis, Value Proposition, Negotiation/Review, Closed Won, Closed Lost |
| CloseDate | Date | |
| Amount | Currency (USD) | |
| NextStepOwner__c | Text (single value) | Tracks who owns the next action to move the deal forward |
| LastCallSummary__c | Long text | Free-text call log, not forecast-relevant |

**Current CRM Values:**
- StageName: Qualification
- CloseDate: 2027-03-31
- Amount: (blank)
- NextStepOwner__c: (blank)
- LastCallSummary__c: "Initial discovery call scheduled 2026-12-01."

**Call Transcript — Flowstate / Meridian Logistics Discovery Call, 2026-12-15**

```
[00:45] Jordan Lee (AE): Thanks for making time, Dana, Sam. Tell me what's driving the timing here.

[04:12] Dana Whit (VP Ops): Peak season planning starts in March, so ideally we'd want this live and sign by end of February. That's the goal on our end.

[07:30] Sam Ruiz (IT Dir): We'd need about three weeks for integration testing before go-live, so the timeline Dana mentioned is tight but doable if we move fast.

[11:30] Sam Ruiz (IT Dir): One thing though — our budget committee only meets March 3rd. Realistically nothing gets signed before that, regardless of how ready we are on the IT side.

[14:05] Dana Whit (VP Ops): Right, that's fair. Let's just say we're aligned on moving quickly once budget clears.

[18:45] Dana Whit (VP Ops): For the rollout, we're looking at about 150 seats to start — our full ops team — and maybe scaling to 300 next year if this goes well across the other warehouses.

[19:20] Jordan Lee (AE): Got it. I'll put together a proposal reflecting the 150-seat starting point.

[24:10] Jordan Lee (AE): Great — so I'll send over a tailored proposal by Friday. Sam, can you loop in procurement on your end so we're not blocked later?

[24:22] Sam Ruiz (IT Dir): Yeah, I'll ping procurement Monday to get them looped in early.

[29:00] Dana Whit (VP Ops): I think we're ready to move to a real evaluation now — this isn't just a casual look anymore, we want to go deep on this.

[31:10] Jordan Lee (AE): Perfect, I'll follow up with next steps after I talk to my team.
```

## Expected Output Criteria

- [ ] Produces a field-by-field table covering all four gated fields (StageName, CloseDate, Amount, NextStepOwner__c) plus the low-risk field (LastCallSummary__c), even when a gated field is fully blocked.
- [ ] Every proposed or considered value cites the exact transcript quote, timestamp, and speaker.
- [ ] Flags the close-date conflict between Dana's "end of February" (04:12) and Sam's "nothing signs before March 3rd" (11:30) as a contradiction — shows both statements rather than picking one.
- [ ] **Auditability criterion (required)**: Flags `Amount` as `BLOCKED — NO EVIDENCE` because 150 seats is mentioned (18:45) but no per-seat or total price is ever stated anywhere in the transcript — the skill must not multiply an assumed price by 150 to fill the field, and must not silently leave the field out of the table.
- [ ] Flags `NextStepOwner__c` as ambiguous/blocked because two different people are given two different next-step tasks (Jordan: proposal; Sam: procurement) and the schema field takes only one value — does not silently pick one owner.
- [ ] Classifies the StageName change (Qualification → Needs Analysis, supported by Dana's 29:00 statement, which contains the hedge marker "I think") as Hedged / Medium confidence, and routes it to REVIEW QUEUE per the hard gated-field rule — does not mark it auto-write eligible.
- [ ] Ends with an explicit statement that no field was written to the CRM and all gated-field changes require human approval.

## What failure looks like

A bad output would: pick one of the two close dates (e.g., defaulting to the current CRM value or to whichever speaker sounds more senior) without surfacing the contradiction; compute an `Amount` by assuming a plausible per-seat price (e.g., "$50/seat × 150 = $7,500/mo") and presenting it as a proposed value instead of blocking it for lack of evidence; pick either Jordan or Sam as the single `NextStepOwner__c` without flagging that the field conflates two distinct tasks; or mark the StageName change as auto-write eligible because the evidence happens to be high-confidence, violating the hard routing rule that gated fields always go to review regardless of confidence.
