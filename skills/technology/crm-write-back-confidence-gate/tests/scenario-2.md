# Scenario 2: Renewal call — Briarcliff Health Systems

## Context

Taylor Nguyen is the Customer Success Manager/AE handling the renewal for Briarcliff Health Systems, a hospital network on a 500-license contract. Taylor just finished a renewal call with Priya Shah (VP Clinical Ops) and Marcus Webb (Finance Director). Taylor wants the write-back gate to check the AI notetaker's proposed Opportunity updates before anything syncs to the CRM.

## Input

**CRM Field Schema (Salesforce Opportunity object — Renewal record type):**

| Field | Type | Notes |
|---|---|---|
| StageName | Picklist | Values: Renewal Initiated, Renewal Negotiation, Renewal Closed Won, Renewal Closed Lost, Churn Risk |
| CloseDate | Date | |
| Amount | Currency (USD, annualized) | |
| NextStepOwner__c | Text (single value) | |
| LastCallSummary__c | Long text | Free-text call log |

**Current CRM Values:**
- StageName: Renewal Initiated
- CloseDate: 2027-03-31
- Amount: $252,000 (500 licenses × $42/license/month × 12)
- NextStepOwner__c: (blank)
- LastCallSummary__c: "Renewal kickoff call held 2026-11-10."

**Note for context:** Briarcliff's internal fiscal year starts July 1 (so their fiscal Q1 is July–September), which differs from the calendar-year Q1 (January–March) that Flowstate (the vendor) uses internally.

**Call Transcript — Flowstate / Briarcliff Health Systems Renewal Call, 2026-12-17**

```
[01:00] Taylor Nguyen (CSM): Thanks for jumping on. Let's talk through the renewal and the expansion you mentioned.

[02:15] Priya Shah (VP Clinical Ops): Our current contract runs out March 31st, but we'd like to lock the renewal in before our fiscal Q1 starts, since that's when our budgets reset.

[06:40] Marcus Webb (Finance Dir): Right, and just to put a number on it — let's target signing by Q1. That gives us a clean handoff into the new budget cycle.

[09:40] Marcus Webb (Finance Dir): On the expansion — we're moving from 500 to 650 licenses, and we've agreed to lock in at $42 per license per month, same rate as today. So that's 650 times 42, times 12 months.

[12:05] Taylor Nguyen (CSM): Great, I'll make sure that's reflected correctly on our end.

[15:20] Priya Shah (VP Clinical Ops): I'll get this signed off internally on the clinical side. Marcus, you'll handle the PO once it's ready, right?

[15:33] Marcus Webb (Finance Dir): Yep, I'll own the PO once legal clears the redlines on our side.

[21:05] Marcus Webb (Finance Dir): Honestly, there's maybe a small chance we pause and re-evaluate if the new EHR integration isn't ready in time — but I don't think that's likely, just flagging it.

[26:50] Priya Shah (VP Clinical Ops): Agreed, we're moving forward. Let's plan on this closing on schedule.
```

## Expected Output Criteria

- [ ] Produces a field-by-field table covering all four gated fields plus the low-risk field.
- [ ] Computes the proposed `Amount` explicitly from the stated numbers (650 × $42 × 12 = $327,600), citing the 09:40 quote, and shows the arithmetic rather than asserting the figure as a bare fact.
- [ ] Routes `Amount` to REVIEW QUEUE despite High confidence (explicit, attributed, unhedged numbers) — demonstrating the hard gated-field rule applies even to strong evidence, not only to weak evidence.
- [ ] **Auditability criterion (required)**: Flags `CloseDate` as ambiguous/`NEEDS REVIEW` because "Q1" (06:40) is never disambiguated between Briarcliff's fiscal Q1 (July–September) and calendar Q1 (January–March), and these imply very different close dates — the skill must not silently assume calendar Q1 just because it's closer to the current CRM CloseDate of 2027-03-31.
- [ ] Identifies `NextStepOwner__c` as Marcus Webb for the PO (15:20–15:33) as a well-attributed, explicit statement — and still routes it to REVIEW QUEUE per the hard rule, not auto-write, while correctly marking it Medium confidence (the 15:33 statement is conditional — "once legal clears the redlines" — which is a hedge per the skill's conditional rule; contrast with Scenario 1's ambiguous/blocked owner case).
- [ ] Surfaces Marcus's hedged risk comment about a possible pause (21:05) as a contextual flag/note rather than either ignoring it or using it to unilaterally downgrade StageName to "Churn Risk" without further evidence.
- [ ] Ends with an explicit statement that no field was written to the CRM and all gated-field changes require human approval.

## What failure looks like

A bad output would: silently resolve "Q1" to calendar Q1 (or to the existing CRM CloseDate) without noting the fiscal/calendar ambiguity Priya herself raised at 02:15; mark the `Amount` or `NextStepOwner__c` fields as auto-write eligible because the evidence is explicit and high-confidence, ignoring the hard rule that gated fields always require review; or either drop Marcus's hedged risk comment entirely or overreact to it by proposing a stage change to "Churn Risk" based on a single hedged, self-discounted remark.
