# Scenario 1: Brightline Fulfillment — Authority unconfirmed, Budget never raised

## Context

Jordan Reyes is an SDR on the mid-market team at a supply-chain SaaS company. Jordan booked a 30-minute discovery call with Brightline Fulfillment, a regional 3PL, and marked the deal "SQL" in the CRM so it routes to AE Dana Whitfield's calendar. Priya Shah, the RevOps manager, runs the handoff packet auditor before the record leaves the SDR queue — the team had two bad AE meetings last month where "qualified" turned out to mean "answered the phone and seemed nice."

## Input

**1. QUALIFICATION RUBRIC — "Mid-Market SQL Checklist v2" (Sales Ops, last updated 2026-10-02)**

```
A lead is SQL-qualified only if Pain, Authority, and Timeline are each confirmed
DIRECTLY by the prospect on the call (not inferred by the SDR). Budget may be
Inferred if the prospect implies a range or an existing spend level, even without
a hard number. Company Fit is satisfied automatically if firmographic data shows
50-500 employees in a logistics/distribution/manufacturing NAICS code.

Required fields:
- Pain: a specific operational problem costing the prospect time or money
- Authority: the prospect names the actual budget approver/economic buyer, or
  states they themselves hold that authority
- Timeline: a target date or a business event driving urgency
- Budget: a number, range, or clearly implied spend level
- Company Fit: employee count + industry per firmographic data

Combining rule: ALL of Pain, Authority, and Timeline must be confirmed directly
by the prospect. If any one of those three is missing or only inferred, the
lead is NOT SQL-qualified regardless of Budget or Company Fit.
```

**2. CALL TRANSCRIPT — Brightline Fulfillment discovery call, 2026-12-15, 27 min**

```
[00:48] REYES (SDR): Thanks for hopping on, Marcus. I saw you downloaded our
warehouse-routing guide — what prompted that?

[01:15] MARCUS (Ops Supervisor, Brightline): Yeah, so we're running three
regional warehouses off of two different WMS systems because of an
acquisition last year, and every time a rush order comes in we're manually
cross-checking inventory across both systems. It's probably costing us an
extra two hours a day per site just in double-checking.

[06:02] MARCUS: Honestly the breaking point was last week — we promised a
client a same-day pickup and found out six hours later that the inventory
we'd promised against was actually sitting in the other warehouse's system.
That's the kind of thing that loses us the account.

[14:30] REYES: Got it. Is there a specific reason you're looking at this now
versus, say, Q2?

[14:41] MARCUS: We've got our busy season starting in February and honestly
I'd love to have something in place before then, but I haven't locked in an
exact date with my team yet — it's more "before February gets bad" than a
hard deadline right now.

[19:10] REYES: Makes sense. And in terms of moving forward — who else besides
you would need to be involved in a decision like this?

[19:22] MARCUS: I mean, I run ops day to day, but anything with a new system
cost is going to need sign-off from my boss. I'd want to get him on a follow-up
call before we go much further.

[19:40] REYES: Totally fair, happy to include him. Do you know roughly what
budget range you'd be working with for something like this?

[19:51] MARCUS: That honestly hasn't come up yet — I'd want to see what you
guys are proposing before I even bring that conversation to him.

[24:15] REYES: No problem. I'll get a follow-up set up and we can loop your
boss in then.
```

**3. CRM EXPORT — Opportunity 00734, Brightline Fulfillment**

```
Account: Brightline Fulfillment
Primary Contact: Marcus Dell, Operations Supervisor
Employee Count: 210 (source: ZoomInfo enrichment, synced 2026-11-02)
Industry / NAICS: 493110 - General Warehousing and Storage
Lead Source: Content download - "Warehouse Routing Guide" (2026-11-28)
Stage: SQL (set by J. Reyes, 2026-12-15, 15:03 ET)
SDR Notes (J. Reyes, 2026-12-15, 15:04 ET): "Great call — clear pain around
WMS fragmentation post-acquisition. Qualified, good fit, will loop in his boss
for approval on next call."
Target_Close_Date: (blank)
Budget_Confirmed__c: (blank)
```

## Expected Output Criteria

- [ ] Output includes one row per rubric field (Pain, Authority, Timeline, Budget, Company Fit), in that order, matching the rubric's own field list
- [ ] Pain is marked Populated, citing transcript `[01:15]` and/or `[06:02]`
- [ ] Company Fit is marked Populated, citing the CRM employee-count/NAICS fields (210 employees, NAICS 493110) against the rubric's 50-500/logistics bar
- [ ] Timeline is marked Inferred (not Populated) — the prospect names a seasonal pressure ("before February gets bad") but explicitly declines to give a hard date — and is flagged `[NEEDS REVIEW]` rather than treated as a confirmed date
- [ ] **Auditability criterion (required)**: Authority is flagged `[NEEDS REVIEW: inferred ...]` because Marcus names "my boss" as the approver but never states a name, title, or confirms his boss is the actual economic buyer — the skill must not accept the SDR's CRM note ("will loop in his boss for approval") as confirmation that Authority is satisfied, even though the SDR's own note frames the deal as "Qualified"
- [ ] Budget is marked Missing, citing that the transcript shows the prospect explicitly declining to discuss budget (`[19:51]`) and the CRM's `Budget_Confirmed__c` field is blank — not silently left off the table
- [ ] Rubric Bar Evaluation correctly applies the stated combining rule (Pain + Authority + Timeline must all be directly confirmed) and concludes the bar is NOT met, specifically because Authority and Timeline are not directly confirmed
- [ ] Final Recommendation is "Return for more information" (not Accept), and the reasoning names Authority and Timeline as the driving fields
- [ ] Contradiction Log section is present and states none found (there is no transcript/CRM conflict in this scenario — the gap is absence of evidence, not contradictory evidence)
- [ ] Open Items for the AE lists Authority, Timeline, and Budget as unresolved

## What failure looks like

A failing output would mark Authority as Populated because the SDR's CRM note says "Qualified" and mentions looping in a boss, treating the SDR's characterization as equivalent to the prospect naming an actual approver. It would also fail if it invented a specific date for Timeline (e.g., writing "Timeline: before February 2027" as a Populated, uncited fact) instead of flagging the lack of a hard commitment. A borderline-but-still-failing output would recommend "Accept" on the theory that the deal "sounds qualified," without tracing that recommendation back through the rubric's own three-field combining rule.
