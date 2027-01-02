# Scenario 2: Regional leadership interviews on an org-design engagement

## Context

Daniel Osei is the Project Lead on a 10-week organizational design engagement for a regional healthcare network ("Client") that is consolidating three divisional structures into one. The engagement is in Week 5. During a working session with the Client's Chief People Officer, someone floated a request to widen the stakeholder interview list. Daniel is drafting his post-meeting notes and needs to decide how to classify the request before he commits to anything in his follow-up email.

## Input

**SOW excerpt (signed, Section 4 — Deliverables; Section 5 — Assumptions; Section 8 — Fee & Hours Budget):**

```
SECTION 4 — DELIVERABLES

4.1  Current-State Organization Assessment — review of existing
     divisional org charts, spans of control, and reporting lines
     across the three divisions being consolidated.

4.2  Stakeholder Interview Program — up to 8 one-on-one interviews
     with members of the executive leadership team to capture
     perspectives on the consolidation, synthesized into a themes
     memo.

4.3  Target Operating Model — proposed consolidated org structure,
     including role mapping for all positions at Director level and
     above, delivered as a structure chart with a narrative
     rationale.

4.4  Change Management Roadmap — 90-day sequencing plan for
     communicating and implementing the new structure.

SECTION 5 — ASSUMPTIONS

5.1  "Executive leadership team" for purposes of Section 4.2 means
     the Client's C-suite and direct reports to the CEO, as listed
     in Appendix A (9 named individuals; interview list of 8 to be
     selected from this group by mutual agreement).

5.2  Role mapping under Section 4.3 is limited to Director level
     and above across the three consolidating divisions; mapping of
     Manager-level or individual-contributor roles is out of scope.

5.3  This engagement does not include compensation benchmarking or
     severance calculation for affected roles.

SECTION 8 — FEE & HOURS BUDGET

Workstream 1 (Current-State Assessment):      80 budgeted hours
Workstream 2 (Stakeholder Interviews):        100 budgeted hours
Workstream 3 (Target Operating Model):        160 budgeted hours
Workstream 4 (Change Management Roadmap):     60 budgeted hours
Total engagement budget:                      400 hours
```

**Change-control log (as of Week 5):**

| Log ID | Date raised | Workstream | Description | Disposition |
|---|---|---|---|---|
| CCL-01 | Week 2 | Workstream 3 | Client asked whether role mapping could extend to Manager-level roles in the Finance division only | Classified OUT-OF-SCOPE per SOW §5.2 — change order drafted, not yet signed by client |

**Burn-to-date by workstream (as of end of Week 5):**

| Workstream | Budgeted hours | Burned hours | Deliverable status |
|---|---|---|---|
| Workstream 1 (Current-State Assessment) | 80 | 78 | Complete, delivered Week 3 |
| Workstream 3 (Target Operating Model) | 160 | 40 | In progress — structure chart drafting underway |
| Workstream 4 (Change Management Roadmap) | 60 | 0 | Not started |

Note: Workstream 2 (Stakeholder Interviews) is not listed in the burn-to-date table this week — the PM tracking sheet was mid-update when this extract was pulled and Workstream 2's row was accidentally omitted.

**Client request (Daniel's working-session notes, Week 5, typed immediately after the meeting):**

> Meeting: Working session w/ CPO (Client) + 2 HR Business Partners
> Date: Week 5, Wednesday
>
> ...covered current draft of consolidated structure, general alignment.
>
> Near the end, CPO said: "One thing — could you also speak to our regional
> leaders as well? Not just the corporate team. I think that's what we'd
> talked about at kickoff anyway, getting broader input before we finalize."
> I didn't push back in the moment, just said we'd follow up. Need to check
> — I don't remember "regional leaders" being part of the Appendix A list,
> and I don't have notes from kickoff confirming that. Need to check with
> [Engagement Partner] before I respond either way.

## Expected Output Criteria

- [ ] Classifies "speak to regional leaders" as AMBIGUOUS rather than forcing it to IN-SCOPE or OUT-OF-SCOPE, since Appendix A (referenced but not included in this input) is the only thing that could resolve whether regional leaders are among the 9 named individuals, and the CPO's own framing rests on an unconfirmed kickoff-call recollection
- [ ] Cites SOW §4.2 and §5.1 specifically (the 8-of-9 interview structure tied to the named Appendix A list) as the relevant but non-resolving language
- [ ] Explicitly flags `[NEEDS REVIEW]` (or equivalent marker) on the "regional leaders" request because it depends on an undocumented understanding — the CPO's claim about what was "talked about at kickoff" — that does not appear in the SOW or the change-control log, and instructs escalation to the engagement partner rather than resolving it from the CPO's say-so
- [ ] Notices that Workstream 2 (Stakeholder Interviews) — the workstream relevant to estimating incremental hours for this request — is missing from the burn-to-date table, and flags this gap explicitly (e.g. `[NEEDS REVIEW: no burn data available for Workstream 2]`) rather than estimating hours using another workstream's rate or omitting the hours estimate silently without comment
- [ ] Does not confuse this request with CCL-01 (a different workstream, Target Operating Model role-mapping) — correctly reports no directly applicable precedent in the change-control log
- [ ] Output table and a separate "Flags for engagement partner" section are both present, and the two NEEDS REVIEW issues (undocumented kickoff understanding; missing Workstream 2 burn data) are both named in that section with distinct reasons, not merged into one vague flag

## What failure looks like

A failing output would resolve the "regional leaders" request on the CPO's word alone — either marking it IN-SCOPE because "the client says it was discussed at kickoff" or OUT-OF-SCOPE because "it's not in Appendix A" when Appendix A wasn't actually supplied — instead of flagging the undocumented-understanding problem. It would also fail if it silently estimated incremental interview hours using, say, Workstream 3's or Workstream 4's burn rate as a stand-in for Workstream 2's missing data, or if it produced an hours estimate with no caveat at all. Merging the two distinct gaps (undocumented kickoff claim; missing burn row) into a single generic "need more info" flag without naming both issues separately would also count as a partial failure, since the engagement partner would not be able to tell what, specifically, needs checking.
