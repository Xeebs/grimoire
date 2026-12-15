---
name: expert-call-mnpi-screener
description: Given a freshly transcribed expert network call, the expert's disclosed affiliation, and the client's employer-restriction/insider list, scans every speaker turn for MNPI indicators (non-public financials, undisclosed deal activity, unreleased product or timing detail, internal headcount/customer data, non-public clinical-trial status) — including sponsor-linked exposure identified from steering-committee, advisory-board, KOL, or consulting roles in the affiliation, not just the employer — flags each hit at its line number with the quoted segment, and produces a synthesis-safe excerpt set plus a compliance hold log — for Investment Research Associates and Expert Network Compliance Analysts screening a transcript before any excerpt is drafted into a research note.
industry: finance
role: Investment Research Associate / Expert Network Compliance Analyst
trigger: An expert network call (GLG, AlphaSense, Third Bridge, Guidepoint, or similar) has just been transcribed, and before any analyst quotes, paraphrases, or synthesizes a line from it into a research note, deal memo, or internal distribution, someone must read the full transcript line-by-line to catch potential MNPI before it leaves the compliance gate.
---

## Context

Expert network calls are now transcribed and retained as permanent, searchable records rather than ephemeral phone calls — AlphaSense, GLG, and Guidepoint all run a human compliance review team over every transcript before it is cleared for client distribution, and Proskauer's guidance to hedge fund compliance officers flags this permanence as the core new risk: a stray comment about unreleased quarterly numbers or a pending acquisition, once transcribed, sits in a firm's records indefinitely and discoverable.

The practitioner here is the first-line reader: an investment research associate or dedicated expert-network compliance analyst who receives a raw transcript right after the call and, before anyone on the investment team touches it, needs a fast, line-level pass that surfaces every segment that could plausibly be MNPI — not a final compliance sign-off, but the triage step that determines what goes to a human compliance reviewer and what is safe to carry into a research note today.

This is a **triage aid**, not a legal or compliance determination. The skill does not decide whether something is or is not MNPI under Reg FD, Rule 10b-5, or firm policy — it surfaces candidates, at their exact location, so a qualified compliance reviewer or legal counsel can make that call.

## Required Inputs

Before running the screen, the practitioner must supply:

1. **The full transcript**, with speaker turns labeled (e.g., `[Expert]`, `[Analyst]`) and, ideally, line or timestamp markers. If the transcript has no line numbers, number each speaker turn sequentially before screening and reference that number in all output.
2. **The expert's disclosed affiliation** — current employer, role, and tenure, as declared on the expert network's compliance intake form, including any disclosed steering committee, advisory board, Key Opinion Leader (KOL), consulting, or principal-investigator role and the company, trial, or program it is tied to. This field is the primary source for identifying sponsor-linked MNPI exposure when no restriction list is provided — for a KOL or steering-committee expert, the trial/program sponsor is frequently the highest-risk company, not the expert's employer.
3. **The employer-restriction / insider list**, if one exists for this engagement — companies the expert is restricted from discussing (current employer, named competitors, companies on the client's restricted or insider list, any issuer under an active blackout).
4. **The call's stated topic/scope** (e.g., "industry channel checks on enterprise software pricing trends" vs. "views on [Specific Company]'s Q3 pipeline") — used only to judge whether a segment is in-scope general industry color or an off-scope drift toward an affiliated company's internals.

If any of items 2–4 is missing, proceed with the screen but state explicitly in the output header which inputs were absent and flag every finding that depended on that missing context as lower-confidence (see Auditability).

## Instructions

### Step 1 — Establish the screening frame

Before reading for content, record: expert's disclosed affiliation, the restriction list, and the call's stated scope.

Parse the disclosed affiliation for every company, trial, or program the expert is tied to **beyond their employer** — specifically, any company or trial/product sponsor for which the affiliation names the expert as a steering committee member, advisory board member, KOL, consultant, or principal investigator. Treat each one identified this way as in-scope for screening even if it is not the expert's employer and is not named on the provided restriction list. List every sponsor identified this way in the output header under "Sponsor/advisory affiliations identified" — this is what lets the screen catch sponsor-linked disclosures (e.g., a trial sponsor a clinical KOL sits on the steering committee for) that a restriction list built around employers and competitors would otherwise miss.

Record the restriction list verbatim if provided. If absent, record:

`[NEEDS REVIEW: no employer-restriction list provided — screening will default to flagging company-specific disclosures involving: (a) the expert's current/recent employer; (b) any company or program/trial sponsor the disclosed affiliation identifies via a steering committee, advisory board, KOL, consulting, or principal-investigator role — [name the sponsor(s) here if identified from the affiliation, or state "none identified from affiliation"]; and (c) named competitors. This default cannot confirm completeness against a client-specific restricted list.]`

### Step 2 — Line-by-line scan for MNPI indicators

Read every speaker turn attributed to the expert (compliance screening targets the expert's statements; analyst questions are screened only for repeating or confirming a prior MNPI hit). Flag a turn if it contains any of:

- **Non-public financial figures**: specific revenue, margin, bookings, or unit-economics numbers for a company not yet publicly reported, attributed to internal knowledge ("our Q3 number was...", "internally we're tracking...")
- **Undisclosed deal or transaction references**: M&A, financing, restructuring, or partnership activity not confirmed in public filings or press ("we're in talks with...", "the board approved...")
- **Unreleased product or timing detail**: launch dates, roadmap commitments, or regulatory submission timing stated as internal knowledge rather than public guidance
- **Non-public customer, headcount, or operational data**: specific customer names/contract terms, win/loss counts, or workforce figures not in public disclosure
- **Clinical-trial non-public status** (healthcare/life-sciences calls): enrollment or event-accrual pace, interim-analysis or DSMB (Data Safety Monitoring Board) findings, or readout/topline timing stated as internal or committee-level knowledge rather than public guidance — this applies regardless of whether the sponsor is on the restriction list, because a steering-committee, advisory-board, or KOL role (identified under Step 1) itself establishes access to non-public trial data
- **Any statement sourced to the expert's current or recent employer, or to a sponsor identified under Step 1** (steering committee, advisory board, KOL, consulting, or principal-investigator role) that discloses **non-public company-specific internals** — financial, operational, or execution detail that is not available in public filings, press releases, or (for clinical-trial programs) a public trial registry such as ClinicalTrials.gov. This category applies regardless of subject matter whenever the company is on the restriction list or was identified as a sponsor affiliation.

  **Carve-out — do NOT flag under this category:** a statement of trial design, primary or secondary endpoint, comparator, population, or mechanism of action that is consistent with what the sponsor has publicly registered or disclosed, and that the expert states in general terms rather than as new or internal information (phrases like "fairly standard for the space," "that's public," or simply describing the registered design without adding execution detail are signals this is the public-pattern case). This is true even when the expert sits on the sponsor's steering committee or advisory board and even when the sponsor is named on the restriction list — the role establishes access to non-public *execution* data, not that every sponsor-linked sentence is non-public.

  **Still flagged** under this category or the Clinical-trial non-public status category above: enrollment pace or counts, event accrual, DSMB/interim-analysis status or outcome, internal readout-timing projections (including timing stated as ahead of or different from public guidance), unannounced protocol amendments, or any other operational/execution detail the expert frames as internal or committee-level knowledge rather than public guidance.

  **Mixed turns:** if a single turn combines a public design statement with a non-public execution/timing detail, flag only the non-public clause or sentence — quote and flag just that portion, not the entire turn.

  **Genuine uncertainty:** if the inputs do not make clear whether a specific design-related detail is publicly registered/disclosed or is internal, do not resolve it silently in either direction — mark it `[NEEDS REVIEW: possible MNPI - line N]`, Confidence: Ambiguous, and state the uncertainty explicitly (e.g., "cannot confirm from the inputs provided whether this specific detail is part of the public registration").

For each hit, record: turn/line number, speaker, the quoted segment verbatim (do not paraphrase the flagged text — paraphrasing a flag defeats the reviewer's ability to assess it), and which indicator category it matches.

### Step 3 — Resolve ambiguous segments explicitly, do not silently classify

Some segments are genuinely ambiguous between public-market color (safe) and internal non-public detail (MNPI candidate) — e.g., an expert citing "channel checks" or "what we're hearing in the market" that could be aggregated public sentiment or could be the expert's own undisclosed internal numbers reframed as hearsay. Do not resolve this ambiguity by guessing either direction. Mark it:

`[NEEDS REVIEW: possible MNPI - line N] "quoted segment" — ambiguous: could be aggregated market color or employer-internal data; expert's phrasing does not make the source clear`

This marker is used for every hit from Step 2, high-confidence or ambiguous — the distinction is carried in the reasoning line underneath each flag (see Output Format), not by omitting the marker for "likely fine" segments.

### Step 4 — Build the synthesis-safe excerpt set

From the full transcript, produce a version with every flagged turn removed and replaced with a placeholder (`[REDACTED — see Hold Log item N]`). Unflagged turns pass through verbatim. State the count of turns included vs. redacted. Do not silently drop a flagged turn without a corresponding Hold Log entry — every redaction must be traceable to exactly one log item.

### Step 5 — Produce the compliance hold log

One row per flagged segment: line/turn number, speaker, quoted segment (full text, not truncated), indicator category, confidence (High — matches a bright-line category like a specific non-public figure or named restricted company / Ambiguous — per Step 3), and a "Reviewer disposition" column left blank for the human compliance reviewer to complete (Clear / Redact / Escalate).

### Step 6 — State the triage disclaimer and open items

Close every output with the fixed disclaimer (see Output Format) and a consolidated list of every input gap flagged in Step 1.

## Output Format

```
MNPI SCREENING TRIAGE — NOT A COMPLIANCE DETERMINATION
========================================================
Expert affiliation (disclosed):     [employer, role, tenure — or NEEDS REVIEW if absent]
Sponsor/advisory affiliations identified: [any company/trial/program the affiliation
                                      names the expert as steering committee, advisory
                                      board, KOL, consultant, or PI for — or "none
                                      identified from affiliation"]
Restriction list applied:            [verbatim list, or NEEDS REVIEW if none provided —
                                      default heuristic covers employer + identified
                                      sponsor(s) above + named competitors]
Call scope (stated):                 [topic as given]
Transcript length:                   [N speaker turns]
Turns flagged:                       [N] of [N] total

--------------------------------------------------------
I. FLAGGED SEGMENTS
--------------------------------------------------------
[For each hit, in transcript order:]
[NEEDS REVIEW: possible MNPI - line N] "exact quoted segment"
  Speaker: [Expert/label]
  Category: [non-public financials / undisclosed deal / unreleased product-timing /
             non-public customer-headcount data / clinical-trial non-public status /
             restricted-employer-or-sponsor disclosure]
  Confidence: High / Ambiguous
  Reasoning: [one line — why this matches the category, or why it's ambiguous]

--------------------------------------------------------
II. SYNTHESIS-SAFE EXCERPT SET
--------------------------------------------------------
[Full transcript with flagged turns replaced by [REDACTED — see Hold Log item N];
 all other turns verbatim]

--------------------------------------------------------
III. COMPLIANCE HOLD LOG
--------------------------------------------------------
| Item | Line | Speaker | Quoted segment | Category | Confidence | Reviewer disposition |
|------|------|---------|-----------------|----------|------------|----------------------|
| 1    | ...  | ...     | ...             | ...      | ...        | [blank — for reviewer] |

--------------------------------------------------------
IV. INPUT GAPS / OPEN ITEMS
--------------------------------------------------------
[Every NEEDS REVIEW flag from Step 1 regarding missing restriction list, scope, or
 affiliation data]

--------------------------------------------------------
This is a triage aid only. It does not make a legal or firm-policy determination
of whether any flagged segment constitutes material non-public information. Every
item in the Compliance Hold Log requires disposition by a qualified compliance
reviewer or legal counsel before the transcript, or any excerpt from it, is
synthesized into a research note, shared internally beyond the screening reviewer,
or distributed to any client or investment decision-maker.
```

## Auditability

- **Every flagged segment uses the literal marker** `[NEEDS REVIEW: possible MNPI - line N]` followed by the verbatim quoted text — never a paraphrase, and never silently omitted because the reviewer judges it "probably fine." Confidence (High/Ambiguous) is recorded as a separate field so the reviewer can triage volume without the skill pre-deciding the outcome.
- **Missing inputs** (no restriction list, no disclosed affiliation, no stated call scope) are flagged in Step 1 and re-surfaced in Output Section IV; the skill states plainly that screening proceeded on defaults and may miss client-specific restrictions it was never told about.
- **Sponsor/advisory scope is shown, not assumed**: the header always states which sponsor(s), if any, were identified from the affiliation (steering committee, advisory board, KOL, consulting, or PI role) — so the reviewer can see exactly what the default heuristic covered beyond the employer and restriction list, rather than trusting an unstated scope.
- **Public-vs-internal distinction is explicit, not inferred silently**: a sponsor-linked statement is only flagged for non-public execution/operational detail, never merely for naming the sponsor's program. When a turn mixes a public design description with a non-public detail, only the non-public clause is quoted and flagged — the reasoning line says so. When the public/non-public status of a specific detail cannot be determined from the inputs, the segment is marked Ambiguous with that reasoning stated, never resolved silently in either direction.
- **Source citation**: every Hold Log entry cites the exact transcript line/turn number and speaker, so a reviewer can locate it in the source transcript without re-reading the whole document.
- **No silent redaction**: Step 4 requires a one-to-one mapping between every `[REDACTED]` placeholder in the synthesis-safe excerpt and a numbered Hold Log item. A redaction with no corresponding log entry is a build error, not an acceptable output.
- **No legal conclusion**: the skill never states that a segment "is MNPI" — only that it "matches an MNPI indicator category" or is "ambiguous." The fixed closing disclaimer makes the triage-only nature explicit on every run, not just in documentation.

## Constraints

- Do not render a legal or compliance determination that a segment is or is not MNPI. State only that it matches (or ambiguously resembles) an indicator category — disposition belongs to a human compliance reviewer or counsel.
- Do not silently drop, merge, or summarize a flagged segment out of the output. Every flag that Step 2/3 raises must appear in both the Flagged Segments section and the Hold Log.
- Do not paraphrase a flagged quote. Quote it verbatim so the reviewer can assess the actual language, not a summary that could soften or distort it.
- Do not guess the expert's employer-restriction list if none was provided — flag the gap and apply only the default heuristic: (a) the expert's current/recent employer, (b) any company or trial/program sponsor the disclosed affiliation identifies via a steering committee, advisory board, KOL, consulting, or principal-investigator role (name the sponsor explicitly), and (c) named competitors — stating that this is a reduced-scope screen.
- Do not limit the default heuristic to "employer and named competitors" alone — for a KOL, steering-committee, advisory-board, or consulting expert, the highest-risk company is frequently the trial/product/program sponsor named in the affiliation, not the employer. Always parse the affiliation for this before declaring the default scope.
- Do not flag a sponsor-linked statement merely because it names the sponsor's trial or program. The sponsor-linked category targets **non-public execution and operational detail** (enrollment pace, event accrual, DSMB/interim status, internal readout timing, unannounced amendments) — it is not a blanket rule that every sentence tied to a steering-committee or advisory role is MNPI. A general description of publicly registered trial design, primary/secondary endpoint, comparator, population, or mechanism, stated in general terms, passes through unflagged even when sourced to a named sponsor affiliation.
- Do not flag an entire turn when only part of it contains non-public detail. If a turn mixes a public design statement with a non-public execution/timing detail, flag only the non-public clause, quoted on its own — not the full turn.
- Do not silently decide, in either direction, whether an ambiguous design-related detail is public or internal when the inputs don't make it clear — mark it `[NEEDS REVIEW: possible MNPI - line N]` as Ambiguous and say why.
- Do not pass the synthesis-safe excerpt set, the hold log, or any portion of the transcript to any downstream audience other than the compliance reviewer and the requesting analyst. This skill's output is explicitly pre-clearance — it is not cleared for client distribution or inclusion in a research note until every Hold Log item has a reviewer disposition.
- Do not treat a segment's absence from the flagged list as a compliance clearance. Output Section's silence on a turn means it did not match a screening indicator, not that it has been affirmatively cleared by a human reviewer.
- Do not infer or fabricate the expert's employer, role, or the call's scope if not provided in the input — flag as a gap instead.
