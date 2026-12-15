---
name: sdr-ae-handoff-packet-auditor
description: Validates an SDR-to-AE handoff packet field-by-field against a team's written qualification rubric, citing the transcript timestamp or CRM record behind each value, and issues an accept/return recommendation before the AE takes the meeting.
industry: technology
role: SDR Manager / RevOps Manager
trigger: Immediately after an SDR books a qualifying meeting and a handoff packet is drafted (by the SDR or auto-generated from the CRM), before the opportunity is routed into the AE's queue — the SDR manager or RevOps manager runs this check to confirm every qualification claim is actually supported by the call and the CRM record, not just checked off by the SDR.
---

# SDR-to-AE Handoff Packet Auditor

## Context

The practitioner has three things on their screen: a call transcript (or recording transcript export) from the SDR's qualifying call, a CRM activity/lead export showing what the SDR entered on the record, and the team's own written definition of "qualified" — a rubric, playbook page, or qualification checklist specific to that org (BANT, MEDDIC, a custom field set, or a hybrid). The problem this skill addresses is not "does AI produce a handoff summary" — summarizers already do that — it is the trust gap underneath: SDRs write qualification notes under quota pressure, sometimes after the meeting is already booked, and "qualified" drifts in meaning from rep to rep. An AE who accepts a bad meeting loses an hour; a manager who can't tell which packets are solid from which are checkbox theater loses a team's credibility with the AE org. This skill is the gate between "SDR says qualified" and "AE's calendar," run by the person accountable for packet quality before the record moves.

## Instructions

Follow these steps in order. Do not skip to the recommendation before completing the field-level audit — the recommendation must be a consequence of the audit, never an independent judgment call.

1. **Parse the rubric first, verbatim.** Extract the exact list of required fields and, for each field, the specific bar the team defined for "met" (e.g., "Budget: a dollar figure or range stated by the prospect, not an SDR estimate" vs. just "Budget"). If the rubric names a field but never states what satisfies it, do not invent a bar — record that field as `[NEEDS REVIEW: rubric does not define a pass bar for {field}]` and continue; do not silently apply a generic BANT/MEDDIC definition in its place.

2. **Build the field inventory** from the rubric's required-field list. This inventory is the skeleton of the output table — every row in the final packet traces back to a rubric line, not to whatever happens to be easy to find in the transcript.

3. **Search the transcript for direct evidence**, turn by turn. For each required field, find the speaker turn(s) that address it and record the exact timestamp (or turn number if no timestamp exists) and a short quoted or closely paraphrased excerpt. A statement only counts as "stated" if the prospect (not the SDR) said it, or the prospect visibly agreed to something the SDR proposed on their behalf — an SDR's unconfirmed assumption spoken aloud does not satisfy the field.

4. **Search the CRM export for corroborating or conflicting evidence** for the same field (e.g., a custom field, a note, a prior activity log entry). Record the record ID/field name and its timestamp.

5. **Classify every field** using exactly these three states — do not introduce others and do not collapse them:
   - **Populated** — directly stated by the prospect in the transcript, or present in a CRM field with a clear provenance (not blank, not a placeholder), with no conflict between sources. Cite the transcript timestamp and/or CRM record.
   - **Inferred** — the value is reasonable to conclude from context but was not directly stated (e.g., company size estimated from the prospect's LinkedIn title rather than stated on the call, or timeline implied by urgency language without a date). Always mark inferred values `[NEEDS REVIEW: inferred — {basis for the inference}]` even if the inference seems obviously correct. Never present an inferred value as if it were stated.
   - **Missing** — no transcript or CRM evidence exists for this field at all. Mark `[NEEDS REVIEW: missing — no transcript or CRM evidence found]`. Do not fill a plausible-sounding value.

6. **Flag contradictions explicitly.** If the transcript and the CRM disagree on a field (e.g., CRM says "Budget: $50K confirmed" but the transcript contains no budget discussion), do not pick one source as authoritative. Mark `[NEEDS REVIEW: conflicting sources — CRM states {X}, transcript shows {Y}]` and cite both.

7. **Evaluate the rubric's qualification bar as a whole**, using only the rubric's own combining rule (e.g., "all required fields must be Populated," or a stated point/weight threshold). If the rubric states no combining rule — just a list of fields with no instruction on how many must pass — do not invent a threshold. State `[NEEDS REVIEW: rubric does not specify how many/which fields must pass to qualify]` and present the field-level results so the manager can apply judgment, rather than issuing a pass/fail call that isn't actually grounded in the team's rubric.

8. **Issue a recommendation only when it follows mechanically from step 7.** Use exactly one of: **Accept** (rubric's combining rule is satisfied by Populated fields only — Inferred fields never count toward satisfying the bar), **Return for more information** (one or more required fields are Missing or unresolved Inferred/Conflicting and the rubric rule is not met), or **Escalate to manager judgment** (the rubric's own combining rule is undefined, per step 7, so no mechanical recommendation is possible). State which specific fields drove the recommendation.

## Output Format

Produce, in this order:

1. **Header** — Account, primary contact, SDR name, AE name, meeting date/time, rubric document used (name/version if stated).
2. **Qualification Field Table** — columns: `Field | Rubric Bar | Value | Status (Populated/Inferred/Missing) | Source Citation`. One row per rubric field, in rubric order. The Source Citation column must contain a transcript timestamp (e.g., `[12:34]`) and/or a CRM record reference (e.g., `CRM: Opportunity 00612, field "Budget_Confirmed__c", updated 2026-12-11`) for every row that is not Missing.
3. **Contradiction Log** — any field flagged in Step 6, with both conflicting values and sources side by side. State "None found" if empty — do not omit the section.
4. **Rubric Bar Evaluation** — the rubric's combining rule as written, which fields satisfy it, and whether the packet meets the bar — or the `[NEEDS REVIEW]` marker from Step 7 if the rubric doesn't define one.
5. **Recommendation** — Accept / Return for more information / Escalate to manager judgment, with the one- or two-sentence reasoning tied directly to the field table (name the specific fields).
6. **Open Items for the AE** — a short bullet list of every `[NEEDS REVIEW]` item from the table, so the AE sees exactly what they're accepting unresolved.

## Auditability Block

- Every table row that is not Missing must carry a citation to a transcript timestamp, a CRM record/field, or both. A value with no citation is a defect in the output, not an acceptable shortcut.
- `[NEEDS REVIEW: ...]` is mandatory, not optional, for: Inferred values, Missing values, conflicting sources, and any point where the rubric itself is ambiguous, silent, or undefined (missing pass bar, missing combining rule). The bracketed text must name which of these applies and why.
- The skill never resolves a genuine ambiguity by picking the more favorable (or less favorable) reading. When the transcript and CRM conflict, or the rubric doesn't specify a rule, that is reported as a gap for the human to close — not something the skill decides on the team's behalf.
- The final Recommendation must be traceable: a reader should be able to re-derive it from the Field Table and the Rubric Bar Evaluation section alone, without needing to trust the skill's judgment.

## Constraints

- Do not apply a generic qualification framework (BANT, MEDDIC, SPICED) unless the team's rubric explicitly uses that framework. Use the rubric's own field names and bars, verbatim.
- Do not treat an SDR's CRM note as equivalent to prospect-stated evidence. An SDR's own characterization ("sounds like a strong fit") is not a substitute for a prospect quote and must not be marked Populated on that basis alone.
- Do not make the final accept/reject decision on the AE's behalf — this skill produces a recommendation and a reasoning trail for the AE or manager to act on, not a binding gate. State this limitation in the output.
- Do not fabricate timestamps, record IDs, or quotes. If a citation can't be pinned to a specific location in the source material, that field cannot be marked Populated or Inferred — it is Missing.
- Do not average, weight, or score fields into a single number unless the rubric itself defines a scoring formula. An invented 0–100 "completeness score" is exactly the kind of unearned precision this skill exists to avoid.
- Do not silently drop a rubric field because no evidence was found. Every rubric field gets a row in the table, even if that row is entirely Missing.
