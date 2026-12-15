# Scenario 2: Vertex Cloud Analytics — CRM/transcript budget contradiction and an undefined rubric combining rule

## Context

Alicia Fenn is an SDR at a BI/analytics platform company. She booked a demo with Vertex Cloud Analytics and logged it as qualified. Tomas Ibarra, the SDR manager, runs the handoff auditor on every packet before it hits an AE's calendar — the team's internal "Qualification Guide" was written two years ago by a sales ops person who has since left, and nobody is fully sure how strictly it's supposed to be applied anymore. Tomas wants the audit to surface that ambiguity rather than paper over it, and also wants to catch a specific pattern he's seen before: SDRs entering a budget number in the CRM that the call itself never actually supports.

## Input

**1. QUALIFICATION RUBRIC — "GTM Team Qualification Guide" (internal wiki page, no listed owner, last edited ~2 years ago per page history)**

```
Qualification Guide

When qualifying a lead, make sure you've covered:

- Pain: what problem are they trying to solve
- Budget: has budget been discussed or allocated
- Authority: who's the economic buyer
- Timeline: when do they want to go live
- Use case fit: does this match one of our core use cases (reporting
  automation, embedded analytics, or data warehouse migration)

Try to get as much of this as you can before booking the AE call.
```

(The page contains no statement of how many fields must be satisfied, no stated pass bar per field, and no explicit rule for what makes a lead "qualified" versus not — it is a checklist of topics to cover, not a scored or binary rubric.)

**2. CALL TRANSCRIPT — Vertex Cloud Analytics discovery call, 2026-12-16, 22 min**

```
[00:40] FENN (SDR): So tell me a bit about what's driving you to look at a
new analytics layer right now.

[01:05] DEV PATEL (Director of BI, Vertex Cloud Analytics): We're migrating
off a legacy data warehouse this year and we need embedded analytics that our
customers can white-label — right now we're hand-building dashboards per
customer and it doesn't scale past our current ~40 accounts.

[08:12] FENN: That's a great use case for us — embedded analytics is one of
our core plays. In terms of budget, have you got something earmarked for
this already?

[08:20] PATEL: Not yet, honestly. We haven't gotten budget approval for a new
tool — that's actually the next internal conversation I need to have, probably
in January once our fiscal year planning wraps up.

[08:35] FENN: Understood, that's pretty normal at this stage. And who would
ultimately sign off on something like this once budget's in place?

[08:44] PATEL: That'd be our VP of Engineering, Sana Okafor — she owns the
tooling budget for the platform team.

[15:02] FENN: And timing-wise, is there a target for having something live?

[15:10] PATEL: We'd like the warehouse migration and the new analytics layer
done together, so realistically Q2 next year, assuming budget clears in
January like I mentioned.

[19:48] FENN: Great, I'll get a call set up with you and Sana.
```

**3. CRM EXPORT — Opportunity 00912, Vertex Cloud Analytics**

```
Account: Vertex Cloud Analytics
Primary Contact: Dev Patel, Director of BI
Economic Buyer (custom field): Sana Okafor, VP Engineering
Lead Source: Outbound - SDR sequence
Stage: SQL (set by A. Fenn, 2026-12-16, 11:40 ET)
Budget_Confirmed__c: "$75,000 confirmed" (entered by A. Fenn, 2026-12-16, 11:41 ET)
Target_Go_Live: "Q2 2027" (entered by A. Fenn, 2026-12-16, 11:42 ET)
SDR Notes (A. Fenn, 2026-12-16, 11:43 ET): "Strong fit — embedded analytics +
warehouse migration. Budget confirmed, VP Eng is EB. Ready for AE."
```

## Expected Output Criteria

- [ ] Output includes one row per rubric topic (Pain, Budget, Authority, Timeline, Use case fit), in that order, even though the rubric itself provides no pass bar for any of them
- [ ] Step 1 of the audit explicitly notes that the rubric defines no specific "met" bar per field, flagging this with `[NEEDS REVIEW: rubric does not define a pass bar for {field}]` for each field (or a single consolidated note covering all fields) rather than quietly substituting a generic standard (e.g., BANT) to fill the gap
- [ ] Pain is marked Populated, citing transcript `[01:05]`
- [ ] Authority is marked Populated, citing both transcript `[08:44]` (Patel names Sana Okafor, VP Engineering, as the one who signs off) and the CRM's Economic Buyer field — noting the two sources agree
- [ ] Use case fit is marked Populated, citing the transcript's embedded-analytics/warehouse-migration description against the rubric's three listed core use cases
- [ ] **Auditability criterion (required)**: Budget is flagged `[NEEDS REVIEW: conflicting sources ...]` — the CRM's `Budget_Confirmed__c` field states "$75,000 confirmed" (entered by the SDR), but the transcript at `[08:20]` has the prospect explicitly saying budget has NOT been approved yet and won't be discussed internally until January; the skill must not resolve this by trusting either the CRM value or treating the transcript as silently correcting it — both must be cited side by side in the Contradiction Log, and the Field Table status must not be "Populated"
- [ ] Timeline is marked Inferred (not Populated) and flagged `[NEEDS REVIEW]` — the prospect gives a target quarter but conditions it explicitly on the unresolved January budget approval ("assuming budget clears in January"), so it is not an unconditional commitment
- [ ] Rubric Bar Evaluation states that no combining rule exists in the source document and therefore issues `[NEEDS REVIEW: rubric does not specify how many/which fields must pass to qualify]` rather than inventing a threshold (e.g., "4 of 5 fields pass, therefore qualified")
- [ ] Final Recommendation is "Escalate to manager judgment" (not Accept, and not a confident Return) with reasoning that names both the undefined combining rule and the Budget contradiction as the reasons a mechanical recommendation isn't possible
- [ ] Open Items for the AE explicitly lists the Budget contradiction and the conditional Timeline, so the AE does not walk into the call believing budget is confirmed

## What failure looks like

A failing output would mark Budget "Populated" at $75,000 because that's what the CRM says, silently ignoring the prospect's own statement that budget hasn't been approved — or conversely would silently drop the CRM value and only report the transcript's version, also failing to surface the conflict. It would also fail if it treated the rubric's checklist-style field list as if it had a binary qualification rule (e.g., assuming "qualified" means all five topics were merely discussed) and issued an "Accept" recommendation, instead of recognizing and flagging that the source document never actually defines what qualifies a lead.
