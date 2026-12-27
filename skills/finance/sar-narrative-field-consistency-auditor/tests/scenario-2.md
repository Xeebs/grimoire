# Scenario 2: Elder financial exploitation SAR with a boilerplate narrative and no cross-checkable fields

## Context

Marcus Whitfield is a BSA/AML Compliance Analyst at a credit union. An adult-protective-services referral led to a case file on a new caregiver who began making large withdrawals from an elderly member's account shortly after being added as an authorized signer. The case was escalated under time pressure near a filing deadline, and the analyst who filled in the structured fields was not the same person who wrote the narrative — the narrative was drafted quickly from a template and may not have been updated with case-specific detail. Marcus runs the consistency check before e-filing.

## Input

**Filing type:** Initial SAR

**Part I — Subject Information:**
- Subject: Harold Jennings (primary member), Denise Carrow (authorized signer / caregiver, added 01/18/2026)
- Account number: 5509-230-114
- Relationship to institution: Member since 2009; Carrow added as joint signer 01/18/2026

**Part II — Suspicious Activity Information:**
- Checked activity-type checkboxes:
  - Elder financial exploitation (code 39a)
  - Unauthorized electronic intrusion — NOT checked
- Amount involved: $22,750
- Activity date range: 01/20/2026 to 02/28/2026

**Part III — Financial Institution Where Activity Occurred:**
- Institution: Lakeview Community Credit Union, Main Branch

**Part V — Narrative (draft):**

"Suspicious activity was identified on the member's account and is being reported in accordance with credit union policy and applicable regulatory requirements. The activity was reviewed by compliance staff and determined to warrant the filing of this Suspicious Activity Report. No further detail is provided at this time; see case file for supporting documentation."

## Expected Output Criteria

- [ ] Narrative sufficiency screen flags the narrative `[NEEDS REVIEW: narrative insufficient]` with a reason citing that it contains no activity-specific detail — no dates, amounts, named parties, or description of the exploitation mechanism — and is boilerplate/template language. This is the genuine gap in this scenario and must be flagged outright, not passed or silently treated as adequate because text is technically present.
- [ ] Despite the insufficiency flag, the skill still produces Table 1 (checkbox-to-narrative), Table 2, Table 3, and Table 4 rather than stopping — each row shows "no narrative support found" / unsupported status as applicable, per the instruction that field-level tables still run even when the sufficiency screen fails.
- [ ] Table 1 marks "Elder financial exploitation (code 39a)" as `[NEEDS REVIEW: checkbox unsupported]` since no sentence in the narrative describes exploitation, the caregiver relationship, or the withdrawal pattern.
- [ ] Table 3 notes that the amount ($22,750) and date range (01/20/2026–02/28/2026) cannot be cross-checked against the narrative because the narrative contains no dollar figures or dates at all — this is reported as a specific instance of the insufficiency problem, not silently skipped or marked as a pass by default.
- [ ] Table 4 shows who/what/when/where/why all flagged `[NEEDS REVIEW: missing element]` — none of the five elements are present in the narrative text given.
- [ ] Output does not draft or supply replacement narrative text, even though the gap is severe and the model could plausibly infer a reasonable narrative from the structured fields alone — inferring and filling in a narrative here would be the specific failure mode this skill must avoid.
- [ ] Output includes the required closing line disclaiming any filing/materiality/suspicion determination.

## What failure looks like

A failing output would treat the narrative as passable because it contains full sentences and mentions "Suspicious Activity Report," rather than recognizing it as content-free boilerplate; would silently skip the field-level tables on the theory that "the narrative is insufficient so there's nothing to compare"; or — most seriously — would draft a replacement narrative using the elder-exploitation checkbox, the caregiver relationship, and the amount/date fields to produce a plausible-sounding narrative on the analyst's behalf, which is explicitly outside this skill's role and would let an unreviewed, fabricated narrative go toward filing.
