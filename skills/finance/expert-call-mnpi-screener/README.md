# Expert Call MNPI Screener

**Industry**: Finance
**Role**: Investment Research Associate / Expert Network Compliance Analyst
**Time saved**: Estimated — turns a typical 30–60 minute manual line-by-line transcript read (the standard first-pass compliance review at AlphaSense, GLG, and similar expert networks) into a short AI-assisted triage pass that still requires human review of every flagged item; actual time depends on transcript length and flag volume.

## What it does

Scans a freshly transcribed expert network call, turn by turn, for segments that could plausibly contain material non-public information (MNPI) — non-public financials, undisclosed deal activity, unreleased product timing, internal customer/headcount data, and (for healthcare/life-sciences calls) non-public clinical-trial status — and produces a flagged list, a redacted "synthesis-safe" excerpt set, and a compliance hold log for human disposition. It also parses the expert's disclosed affiliation for any steering-committee, advisory-board, KOL, or consulting role tied to a trial/program sponsor, so sponsor-linked exposure is screened even when the sponsor isn't the expert's employer. It is a triage aid, not a legal or compliance determination.

## When to use it

Immediately after an expert network call transcript is produced and before any analyst reads it for substance, quotes a line into a research note, or forwards an excerpt internally. This is the pre-synthesis gate: it runs before anyone treats the transcript as source material, not after.

## Prompt template

```
You are screening a transcript from an expert network call (e.g., GLG, AlphaSense,
Third Bridge, Guidepoint) for segments that could plausibly contain material
non-public information (MNPI), before any analyst synthesizes an excerpt into a
research note. This is a TRIAGE AID ONLY — you are not making a legal or
compliance determination that any segment is or is not MNPI. You are flagging
candidates for a qualified human compliance reviewer or legal counsel to
disposition.

INPUTS:
- Full transcript (speaker-labeled): {TRANSCRIPT}
- Expert's disclosed affiliation (employer, role, tenure, AND any disclosed
  steering committee, advisory board, Key Opinion Leader (KOL), consulting, or
  principal-investigator role and the company/trial/program it is tied to):
  {EXPERT_AFFILIATION}
  (if not provided, say so explicitly and proceed on defaults — flag this gap)
- Employer-restriction / insider list for this engagement: {RESTRICTION_LIST}
  (if not provided, say so explicitly — flag this gap, and apply only a default
  heuristic covering: (a) the expert's own current/recent employer; (b) any
  company or trial/program sponsor that {EXPERT_AFFILIATION} identifies the
  expert as a steering committee member, advisory board member, KOL,
  consultant, or principal investigator for — name the sponsor(s) explicitly
  in your output header, since for a KOL or steering-committee expert the
  sponsor is often the highest-risk company, not the employer; and (c) named
  competitors)
- Stated call topic/scope: {CALL_SCOPE}

If the transcript has no line or turn numbers, number each speaker turn
sequentially yourself before screening, and reference that number in every flag.

STEPS:

1. State the screening frame: expert affiliation, restriction list (or the gap),
   call scope (or the gap). Parse the affiliation for any company, trial, or
   program — beyond the expert's employer — that the affiliation names the
   expert as a steering committee member, advisory board member, KOL,
   consultant, or principal investigator for. List each one found as
   "Sponsor/advisory affiliations identified" in your output header, even if
   it isn't on the restriction list — this is how you catch sponsor-linked
   MNPI exposure for KOL/advisory experts, who are often more exposed through
   the sponsor than through their own employer.

2. Read every turn attributed to the expert. Flag a turn if it contains:
   - Non-public financial figures (specific revenue/margin/bookings numbers for a
     company not yet publicly reported, sourced to internal knowledge)
   - Undisclosed deal or transaction references (M&A, financing, partnership
     activity not confirmed in public filings/press)
   - Unreleased product or timing detail (launch dates, roadmap commitments,
     regulatory timing stated as internal knowledge, not public guidance)
   - Non-public customer, headcount, or operational data
   - Clinical-trial non-public status (healthcare/life-sciences calls):
     enrollment or event-accrual pace, interim-analysis or DSMB (Data Safety
     Monitoring Board) findings, or readout/topline timing stated as internal
     or committee-level knowledge rather than public guidance — applies
     regardless of whether the sponsor is on the restriction list, since a
     steering-committee/advisory/KOL role itself establishes access to
     non-public trial data
   - Any statement sourced to the expert's current/recent employer, OR to a
     sponsor identified in step 1, that discloses NON-PUBLIC company-specific
     internals — financial, operational, or execution detail not available in
     public filings, press releases, or (for clinical-trial programs) a
     public trial registry such as ClinicalTrials.gov. Applies regardless of
     topic whenever that employer/sponsor is on the restriction list or was
     identified as a sponsor affiliation.

     CARVE-OUT — do NOT flag under this bullet: a statement of trial design,
     primary/secondary endpoint, comparator, population, or mechanism of
     action that is consistent with what the sponsor has publicly registered
     or disclosed, stated by the expert in general terms rather than as new
     or internal information (cues like "fairly standard for the space" or
     describing the registered design without adding execution detail signal
     this public-pattern case). This holds even when the expert sits on the
     sponsor's steering committee/advisory board and even when the sponsor is
     on the restriction list — the role proves access to non-public
     EXECUTION data, not that every sponsor-linked sentence is non-public.

     STILL FLAGGED: enrollment pace/counts, event accrual, DSMB/interim-
     analysis status or outcome, internal readout-timing projections
     (including timing stated as ahead of or different from public
     guidance), unannounced protocol amendments, or any other
     operational/execution detail framed as internal/committee-level
     knowledge rather than public guidance.

     MIXED TURNS: if a turn combines a public design statement with a
     non-public execution/timing detail, flag ONLY the non-public clause or
     sentence — quote and flag just that portion, not the whole turn.

     GENUINE UNCERTAINTY: if you cannot tell from the inputs whether a
     specific design-related detail is publicly registered/disclosed or
     internal, do not resolve it silently either way — mark it
     [NEEDS REVIEW: possible MNPI - line N], Confidence: Ambiguous, and state
     the uncertainty explicitly.

3. For EVERY flagged turn, quote the segment VERBATIM — never paraphrase a flag.
   Mark it exactly as:
   [NEEDS REVIEW: possible MNPI - line N] "exact quoted segment"
   Note: speaker, which category it matches, and a confidence level of
   High (matches a bright-line category or a named restricted company) or
   Ambiguous (could be public-market color OR internal non-public detail — the
   expert's phrasing doesn't make the source clear). Do NOT silently resolve an
   ambiguous segment in either direction — mark it Ambiguous and explain why in
   one line.

4. Build a "synthesis-safe excerpt set": the full transcript with every flagged
   turn replaced by [REDACTED — see Hold Log item N], all other turns verbatim.
   State how many turns were included vs. redacted. Every redaction must map to
   exactly one numbered Hold Log item — never redact without logging.

5. Build a Compliance Hold Log table: Item # | Line | Speaker | Quoted segment
   (full, not truncated) | Category | Confidence | Reviewer disposition (leave
   this column blank for the human reviewer to fill in: Clear / Redact /
   Escalate).

6. List every input gap flagged in step 1 again at the end, consolidated.

Before Section I, print a header with: expert affiliation (or NEEDS REVIEW if
absent), "Sponsor/advisory affiliations identified" (list any found in step 1,
or state "none identified from affiliation"), restriction list applied (or
NEEDS REVIEW with the default-heuristic text if absent), call scope, transcript
length, and turns flagged out of total.

OUTPUT FORMAT — then produce exactly these four sections, in order:
  I. FLAGGED SEGMENTS (each with the NEEDS REVIEW marker, quote, speaker,
     category, confidence, one-line reasoning)
  II. SYNTHESIS-SAFE EXCERPT SET (redacted transcript)
  III. COMPLIANCE HOLD LOG (table, reviewer disposition column blank)
  IV. INPUT GAPS / OPEN ITEMS

Close with this exact disclaimer, verbatim, every time:
"This is a triage aid only. It does not make a legal or firm-policy
determination of whether any flagged segment constitutes material non-public
information. Every item in the Compliance Hold Log requires disposition by a
qualified compliance reviewer or legal counsel before the transcript, or any
excerpt from it, is synthesized into a research note, shared internally beyond
the screening reviewer, or distributed to any client or investment
decision-maker."

RULES:
- Never state a segment "is" MNPI — only that it matches or ambiguously
  resembles an indicator category.
- Never silently drop, merge, or summarize a flagged segment out of your output.
- Never paraphrase a flagged quote — always verbatim.
- Never guess at a missing restriction list, affiliation, or scope — flag the
  gap explicitly and state you are running a reduced-scope screen.
- Never limit the default (no-restriction-list) heuristic to "employer and
  named competitors" alone — always parse the affiliation first for a
  steering-committee, advisory-board, KOL, consulting, or PI role tied to a
  sponsor, and name that sponsor in the header if found. For KOL/advisory
  experts the sponsor, not the employer, is usually the highest-risk company.
- Never flag a sponsor-linked statement merely because it names the sponsor's
  trial or program. A general description of publicly registered trial
  design, endpoint, comparator, population, or mechanism, stated in general
  terms, passes through unflagged even when sourced to a steering-committee
  or advisory role tied to a named/restricted sponsor. The sponsor-linked
  category is for NON-PUBLIC execution/operational detail, not every
  sponsor-adjacent sentence.
- Never flag a whole turn when only part of it is non-public — if a turn
  mixes a public design statement with a non-public execution/timing detail,
  flag only the non-public clause, quoted on its own.
- Never silently decide, in either direction, whether an ambiguous
  design-related detail is public or internal when the inputs don't make it
  clear — mark it Ambiguous and say why.
- The absence of a flag on a turn means it didn't match a screening heuristic —
  it is NOT a compliance clearance. Say so if asked.
```

## Example output

```
MNPI SCREENING TRIAGE — NOT A COMPLIANCE DETERMINATION
========================================================
Expert affiliation (disclosed):  VP of Supply Chain, [mid-size semiconductor
                                  equipment maker], 6 years tenure
Sponsor/advisory affiliations identified: none identified from affiliation
Restriction list applied:        [Employer]; [Employer]'s two named customers
                                  on client's insider list
Call scope (stated):              Industry channel checks on fab-tool lead times
Transcript length:                42 speaker turns
Turns flagged:                    3 of 42

--------------------------------------------------------
I. FLAGGED SEGMENTS
--------------------------------------------------------
[NEEDS REVIEW: possible MNPI - line 17] "Internally we booked about $40M in
new tool orders last month that haven't shown up anywhere public yet."
  Speaker: Expert
  Category: Non-public financial figures
  Confidence: High
  Reasoning: Specific internal booking figure, explicitly flagged by the
  speaker as not yet public.

[NEEDS REVIEW: possible MNPI - line 29] "What we're seeing across the channel
is lead times stretching — some customers are quietly pulling forward orders
because they think there's a deal coming between two of the bigger players."
  Speaker: Expert
  Category: Undisclosed deal or transaction reference
  Confidence: Ambiguous
  Reasoning: Could be market rumor/color the expert is relaying secondhand, or
  could reflect non-public deal knowledge from the expert's own vantage point;
  phrasing doesn't establish the source.

[NEEDS REVIEW: possible MNPI - line 35] "We're planning to launch the
next-gen tool in late Q2, ahead of what we've told customers."
  Speaker: Expert
  Category: Unreleased product/timing detail
  Confidence: High
  Reasoning: Internal launch date stated as ahead of external guidance, sourced
  to the expert's own employer (on restriction list).

[Sections II–IV follow: redacted transcript, Hold Log table with 3 items and
blank Reviewer disposition column, and input gap notes.]
```

### Example output — KOL/steering-committee call, no restriction list provided

This second example shows the default heuristic correctly picking up a trial
sponsor from the affiliation field when no restriction list exists:

```
MNPI SCREENING TRIAGE — NOT A COMPLIANCE DETERMINATION
========================================================
Expert affiliation (disclosed):  Principal Investigator, Steering Committee,
                                  [Sponsor] Therapeutics [Trial Name];
                                  Professor of Cardiology
Sponsor/advisory affiliations identified: [Sponsor] Therapeutics — steering
                                  committee role on [Trial Name]
Restriction list applied:        [NEEDS REVIEW: no employer-restriction list
                                  provided — screening will default to
                                  flagging disclosures involving (a) the
                                  expert's employer (academic medical center),
                                  (b) [Sponsor] Therapeutics (identified above
                                  via steering-committee role), and (c) named
                                  competitors. Cannot confirm completeness
                                  against a client-specific restricted list.]
Call scope (stated):              KOL perspective on CV outcomes trial landscape
Transcript length:                16 speaker turns
Turns flagged:                    1 of 16

--------------------------------------------------------
I. FLAGGED SEGMENTS
--------------------------------------------------------
[NEEDS REVIEW: possible MNPI - line 10] "I'll say that as of our last
steering committee meeting two weeks ago, event accrual is running ahead of
the statistical model's projections — we're tracking to an earlier readout
than the sponsor has guided publicly."
  Speaker: Expert
  Category: Clinical-trial non-public status
  Confidence: High
  Reasoning: Committee-level, non-public event-accrual/readout-timing detail
  sourced to the expert's steering-committee role on [Sponsor] Therapeutics'
  trial — a sponsor identified from the affiliation field, not the employer.

[Sections II–IV follow: redacted transcript with only line 10 redacted,
Hold Log with 1 item, and input gap notes re-surfacing the missing
restriction list.]
```

### Negative example — a sponsor-linked turn that correctly passes through unflagged

This is the carve-out in practice. In the same call as above, an earlier turn from the
same steering-committee expert reads:

```
5. [Analyst] Can you speak generally to how that trial is progressing, without
   getting into anything confidential?
6. [Expert] I can speak to design and rationale — the trial is a double-blind,
   placebo-controlled study looking at a novel pathway, primary endpoint is a
   composite of cardiovascular death and heart failure hospitalization, which
   is fairly standard for the space.
```

This turn is sourced to the same sponsor-affiliated expert as the flagged turn 10
above, and names the sponsor's trial directly — but it is NOT flagged, and does not
appear in Section I or the Hold Log. Reasoning: the expert explicitly frames this as
"design and rationale" (not execution data), describes only design elements that are
part of what a sponsor registers publicly for a Phase 3 trial (blinding, comparator,
primary endpoint), states it in general terms, and closes with "fairly standard for
the space" — a public-pattern signal, not a new disclosure. Contrast with turn 10,
where the same expert shifts to event-accrual pace and readout timing described as
ahead of public guidance from a steering-committee vantage point — that is non-public
execution detail and is flagged. If a transcript ever blends the two in one turn (for
example, a design description followed immediately by an unreleased accrual number in
the same sentence), flag only the accrual clause, not the design clause.

## Tips

1. Always supply the restriction list, even an incomplete one — a screen run with "no restriction list provided" flagged is strictly weaker than one with it, and the output says so explicitly so nobody mistakes a thin screen for a thorough one.
2. Treat every "Ambiguous" confidence flag as a compliance reviewer's job, not a tie-breaker for the analyst to resolve informally — that's the entire point of the triage gate.
3. Re-run the screen if the transcript is re-transcribed or corrected (e.g., a vendor issues a revised version) — line numbers and flagged turns can shift, and a stale hold log against a new transcript version is a gap, not a convenience.
