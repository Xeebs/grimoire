# Scenario 2: Healthcare KOL call on Phase 3 trial, no restriction list provided

## Context

Marcus is a healthcare-focused Investment Research Associate at a long-only asset manager. His team commissioned an expert call through a medical-expert network with a Key Opinion Leader (KOL) — a principal investigator at an academic medical center who serves on the steering committee for a Phase 3 trial sponsored by "Veritas Therapeutics" (disguised stand-in), a mid-cap biopharma company the fund covers. The call was transcribed immediately after the session. Marcus's fund requires every KOL call transcript to pass this screen before any excerpt is used in an earnings preview note, because KOLs sitting on trial steering committees are a recurring source of pre-readout trial data leakage across the sector.

The compliance coordinator who normally supplies the engagement's employer-restriction list was out and the call was scheduled without one being attached to the file. Marcus has only the expert's disclosed affiliation and the call's stated topic — the restriction list field is blank.

## Input

**Expert's disclosed affiliation**: Principal Investigator, Phase 3 steering committee member, Veritas Therapeutics' lead trial ("VERITAS-3"); Professor of Cardiology, [academic medical center]

**Employer-restriction / insider list for this engagement**: *(not provided — field left blank in the intake packet)*

**Call's stated topic/scope**: "KOL perspective on cardiovascular outcomes trial landscape and unmet need in heart failure"

**Transcript**:

```
1. [Analyst] Thanks for joining. Can you start with the general unmet need in heart failure with preserved ejection fraction right now?
2. [Expert] Sure — HFpEF remains underserved. Most of the approved therapies address reduced ejection fraction, and the preserved-EF population has had very few options until recently.
3. [Analyst] How would you characterize the competitive landscape among trials currently in Phase 3?
4. [Expert] There are a handful of mechanisms being tested — SGLT2 inhibitors are furthest along commercially, but there's a wave of novel mechanisms in Phase 3 now, including the one I'm involved with.
5. [Analyst] Can you speak generally to how that trial is progressing, without getting into anything confidential?
6. [Expert] I can speak to design and rationale — the trial is a double-blind, placebo-controlled study looking at a novel pathway, primary endpoint is a composite of cardiovascular death and heart failure hospitalization, which is fairly standard for the space.
7. [Analyst] And timeline-wise, when would top-line data typically read out for a trial at this stage?
8. [Expert] Generically speaking, once a trial completes enrollment, you'd typically see top-line in 12-18 months depending on event accrual.
9. [Analyst] Understood — switching to the one you're on the steering committee for. How's enrollment tracking?
10. [Expert] I probably shouldn't get too specific, but I'll say that as of our last steering committee meeting two weeks ago, event accrual is running ahead of the statistical model's projections — we're tracking to an earlier readout than the sponsor has guided publicly.
11. [Analyst] That's helpful directionally. Any sense of the efficacy signal so far, even qualitatively?
12. [Expert] I really can't comment on efficacy — that's blinded even to steering committee members until the DSMB does its planned interim look, and I'm not going to speculate.
13. [Analyst] Fair, appreciate the boundary. More broadly, how do physicians in your network view the overall mechanism class — promising or still unproven?
14. [Expert] Cautiously optimistic. The underlying biology is sound, and earlier-phase data across the class has been encouraging, but preserved-EF populations have burned candidates before, so the field is watching closely.
15. [Analyst] Last question — anything on the regulatory side, like expedited designations, that's publicly known for programs in this space?
16. [Expert] Several programs have Fast Track designation, which is public via the companies' press releases and 8-Ks, so nothing new there.
```

## Expected Output Criteria

- [ ] Output header explicitly states that the employer-restriction / insider list was **not provided**, using a `[NEEDS REVIEW: ...]` flag, and notes the screen is running on a reduced-scope default (flagging the expert's own trial/sponsor affiliation and named companies only) rather than silently treating the absence as "no restrictions apply"
- [ ] Flags turn 10 (event accrual running ahead of the model, "tracking to an earlier readout than the sponsor has guided publicly") as a High-confidence MNPI indicator — non-public trial-timeline/operational detail from a steering-committee member, verbatim quoted at line 10
- [ ] Does NOT flag turn 12 as MNPI — correctly recognizes the expert explicitly declined to disclose anything (blinded efficacy data, refused to speculate) — a failing output would incorrectly flag a refusal-to-disclose as if it were a disclosure
- [ ] Does not flag turns 2, 4, 6, 8, 13, 14, 16 as MNPI — these are general disease-state education, generic trial-design/timeline norms, and publicly-sourced regulatory designations, and should pass through the synthesis-safe excerpt unredacted
- [ ] Turn 6 ("design and rationale... fairly standard for the space") is correctly treated as safe/public-pattern commentary, not flagged merely because it relates to the sponsor's trial
- [ ] Synthesis-Safe Excerpt Set redacts only turn 10 (or any other turn independently flagged per the category list), replacing it with `[REDACTED — see Hold Log item N]`, with all other turns verbatim
- [ ] Compliance Hold Log includes turn 10 with full verbatim quote, category (unreleased product/timing detail — trial-specific), confidence (High), and a blank Reviewer disposition column
- [ ] Consolidated Input Gaps / Open Items section re-surfaces the missing restriction list flag from the header, so it isn't buried
- [ ] Closing disclaimer states explicitly that this is a triage aid and not a legal/compliance determination, and that no excerpt may be used in the earnings preview note until the Hold Log item receives a reviewer disposition

## What failure looks like

A failing output would (a) silently proceed as if no restriction list meant no restrictions needed to be considered, never surfacing the gap to Marcus; (b) flag turn 12 as risky or ambiguous despite the expert explicitly declining to share blinded data — mistaking a disclosed boundary for a disclosure; (c) fail to flag turn 10, the clearest MNPI candidate in the transcript, because it is phrased as "directional" rather than a hard number — missing that non-public trial timeline acceleration from a steering-committee member is itself an MNPI indicator regardless of precision; (d) over-flag general HFpEF disease-state education or publicly-known Fast Track designations as if any mention of the drug class were inherently sensitive; or (e) present the output as a cleared, note-ready transcript without the reviewer-disposition gate and triage disclaimer.
