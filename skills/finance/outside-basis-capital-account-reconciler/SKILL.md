---
name: outside-basis-capital-account-reconciler
description: Reconciles each LP's outside basis to their tax-basis capital account across master-feeder and blocker-entity layers, ties the result to Schedule K-1 Item L and Schedule M-2, and flags negative outside basis, missing 743(b)/structure inputs, or unexplained differences for CPA sign-off before K-1 issuance.
industry: finance
role: Fund Tax Manager / Fund Accountant (K-1 Preparation)
trigger: The partner capital account roll-forward, liability allocation schedule, and (if a Section 754 election is in effect) the Section 743(b) adjustment schedule have been drafted for the period, and the preparer must confirm — LP by LP, including LPs that invest through a blocker corporation or a feeder-into-master structure — that each layer's ownership is internally consistent, that outside basis equals the tax-basis capital account plus the LP's share of partnership liabilities (with any Section 743(b) adjustment identified and shown separately as an inside-basis item, never added into outside basis), that outside basis is never negative, and that the resulting figures tie to the draft Schedule K-1 Item L and Schedule M-2, before the K-1 package goes to the CPA for sign-off.
---

## Context

The practitioner is a fund tax manager or fund accountant closing out a reporting period for a fund organized as a master-feeder structure, a fund-of-funds, or a structure using blocker corporations for tax-exempt or non-US investors. They have, or are assembling, four to six source documents per LP — a capital account roll-forward, a partnership liability allocation schedule, a Section 754/743(b) adjustment schedule (if an election is in effect), and, for any LP invested through a blocker, that blocker's own K-1 or equivalent statement — and they need to confirm, before the K-1 package goes out, that:

1. ownership at each entity layer (master, feeder, blocker) is internally consistent and sums to 100%, with every blocker's feeder-level capital traceable to a roll-forward row,
2. the partner's tax-basis capital account ties to the capital account statement,
3. outside basis = tax-basis capital account + share of partnership liabilities — governed by IRC Sections 705, 722/742, and 1012 — with any Section 743(b) adjustment identified separately as an inside-basis item (allocated to the transferee's share of the partnership's asset basis under Section 743(b), not added into the transferee partner's own outside basis),
4. outside basis cannot be negative under Sections 705, 731, and 733 — a negative computed figure is never reported as-is, and
5. the resulting amounts flow correctly to Schedule K-1 Item L and Schedule M-2.

Vendors selling AI-assisted K-1 prep (Carta, Formidium) state — as vendor-stated claims, not independently corroborated findings — that this volume of work is AI-assisted with outputs intended for CPA review, and that fund-administration records and blocker-entity data live in separate systems. That data-fragmentation point, regardless of how rigorously any vendor's own review process holds up, matches a real structural fact of this workflow: the reconciliation routinely has to span a data gap the preparer, not the AI, has to close. This skill is the workpaper that makes that gap visible rather than papering over it: a per-LP reconciliation, sourced line by line to the document it came from, with every negative basis, every unsupported figure, every ambiguous 743(b) input, and every unreconciled K-1/M-2 difference called out as an open item — never computed, netted, or reported as settled fact.

## Instructions

Follow these steps in order, per LP. Do not produce a fund-level summary before each LP's own reconciliation is complete.

### Step 1 — Verify structure consistency before reconciling any LP

Before working any individual LP, check the inputs for internal consistency across entity layers:
- At each layer (master fund, feeder, blocker) where ownership percentages or capital totals are stated, confirm they sum to 100% of that layer's recorded interests. If they don't, or if the input doesn't provide enough to check, flag `[NEEDS REVIEW: ownership at <layer> does not reconcile to 100% / insufficient data to confirm — resolve before relying on this layer's allocations]`.
- For every blocker named in the inputs, confirm the blocker's feeder-level (or master-level) capital account appears as its own row in the capital account roll-forward for that layer. If it does not appear, flag `[NEEDS REVIEW: <blocker entity>'s capital interest in <layer> is not reflected in the roll-forward provided — confirm the blocker's feeder/master-level position before tracing its K-1 to the underlying investor]`.
- Carry any structure-consistency flag raised here into Section 4 of the output (and into the Exceptions Worklist) for the LPs and entities it affects; do not let it silently limit itself to a footnote.

### Step 2 — Classify each LP's entity layering

For each LP, state which of the following applies, from the inputs provided:
- **Direct** — LP holds its interest directly in the fund/partnership preparing the K-1.
- **Feeder-into-master** — LP holds its interest in a feeder partnership that in turn holds an interest in a master fund; the LP's basis build must trace through both layers.
- **Blocker-fronted** — LP (typically tax-exempt or non-US) holds its interest through a blocker corporation that itself holds the partnership interest; the LP receives no direct K-1 from the partnership — the blocker does, and the LP's own tax position depends on the blocker's return, not a flow-through K-1 at all. State this distinction explicitly rather than reconciling a blocker-fronted investor's "outside basis" as if it received a K-1 directly — flag `[NEEDS REVIEW: confirm with CPA whether a flow-through K-1 reconciliation applies to this investor at all, or whether this is a blocker-level basis question outside Item L scope]` the first time this case appears.

If the input does not state an LP's layering, do not assume "direct" — mark `[NEEDS REVIEW: entity layering not specified for <LP>]` and proceed using the most conservative assumption (treat as direct) only for the purpose of showing the arithmetic, with the flag carried into the output.

### Step 3 — Pull the tax-basis capital account

From the capital account roll-forward, extract the LP's beginning balance, contributions, distributions, allocated income/loss, and ending balance. Cite the specific document name and the row/line or column it came from (e.g., "Capital Roll-Forward Schedule, LP row for 'Meridian Partners III, L.P.', column 'Ending Tax-Basis Capital'"). If the roll-forward does not isolate tax-basis capital from GAAP or Section 704(b) capital, flag `[NEEDS REVIEW: roll-forward does not specify capital basis method — confirm this is tax-basis capital before using it in the reconciliation]` rather than assuming the figure shown is tax-basis. If the roll-forward or any source schedule appears to have rows intentionally omitted, elided, or aggregated below some threshold (a note like "two other LPs omitted" or "LPs below $X folded into an aggregate line"), do not treat the preparer's apparent relevance judgment as resolved — flag `[NEEDS REVIEW: <schedule name> contains omitted or aggregated rows — completeness not confirmed; confirm no in-scope LP's data is missing as a result]`.

### Step 4 — Pull the liability share

From the partnership liability allocation schedule, extract the LP's share of recourse and nonrecourse liabilities, noting which entity layer the liability sits at (master fund, feeder, or blocker). If the schedule is silent on a given LP, or the document is not provided for a given LP/entity combination — including when an LP's share has been folded into an aggregate "various other LPs" line with no individual breakout — do not estimate a pro-rata share from the LP's ownership percentage, capital size, or any other proxy. Mark `[NEEDS REVIEW: liability allocation schedule not available for <LP>/<entity> — do not infer from ownership percentage, capital size, or an aggregate line]` and exclude that LP's outside basis figure from the "reconciled" column until the document is supplied. If the schedule itself shows signs of omitted rows (see Step 3), flag that explicitly as well — a schedule can be internally complete for the LPs it lists and still be missing rows the output must not assume are irrelevant.

### Step 5 — Pull the Section 743(b) adjustment, or confirm none applies

If a Section 754 election is in effect, pull the adjustment amount from the adjustment schedule, citing the underlying asset and the amortization/depletion treatment, and check the following before using it anywhere in the output:

- **Transferee-layer check.** The transferee of a Section 743(b) adjustment is the partner of record at the entity layer where the election is made and the transfer occurred — in a feeder-into-master structure, that is ordinarily the feeder (as the master's partner), not an LP of the feeder. If the input names an LP as the transferee of an election made at the master-fund level (or otherwise names a transferee at a layer inconsistent with where the triggering transfer occurred), do not pass that through silently. Flag `[NEEDS REVIEW: transferee of record for the Section 754 election is named as <LP/entity>, which is inconsistent with the layer at which the election was made (<layer>) — confirm which entity actually holds the interest the election attaches to]`.
- **Balance-vs-period check.** If the input does not explicitly state whether a given 743(b) dollar figure is the net remaining adjustment (an unamortized balance) or a current-period amortization/depletion amount, do not assume either. Flag `[NEEDS REVIEW: 743(b) figure of $<amount> is ambiguous — confirm whether this is the net remaining adjustment or a current-period amortization amount; if the input also states a total adjustment of $<total> amortized over <N> years, that implies $<total/N> per year, which may or may not be the figure given]`. Only describe a figure as "net of amortization taken" when the input itself uses that framing — never infer it from a total-divided-by-years calculation alone.
- If no 754 election schedule is provided, do not assume either that an election is in effect or that it is not — state `[NEEDS REVIEW: Section 754 election status not confirmed from inputs — confirm whether an election is in effect for this fund/period before treating the 743(b) adjustment as zero]`. Only enter "$0 — no 754 election" in the reconciliation when the input explicitly states no election is in effect.
- A Section 743(b) adjustment is always shown as a separate, clearly labeled **inside-basis item** (see Step 7) — it is never added into any LP's outside basis figure.

### Step 6 — Trace blocker-fronted and feeder-into-master positions

For a feeder-into-master LP, confirm the master fund's allocation to the feeder matches (or is explained against) the feeder's own allocation to the LP — cite both schedules. For a blocker-fronted LP, pull the blocker's K-1 or equivalent statement and trace its capital/income allocation back to the LP's economic interest in the blocker; if the blocker's K-1 is missing, not yet issued, or inconsistent with the master/feeder allocation, flag `[NEEDS REVIEW: blocker K-1 for <blocker entity name> not available/inconsistent — <LP>'s position cannot be reconciled this period]` rather than reconciling from the master-fund-level allocation alone. Never substitute a prior-period figure for the blocker (or for any LP) as a stand-in for a current-period figure that is missing, even when a prior-period figure is supplied for continuity context — flag the gap instead.

### Step 7 — Compute outside basis

For each LP with the required source documents present, compute:

```
Outside Basis = Tax-Basis Capital Account (Step 3)
              + Share of Partnership Liabilities (Step 4)
```

Section 743(b) adjustments are never part of this formula. Show the 743(b) amount, if any applies to this LP, as a separate line directly beneath the outside basis computation, labeled exactly:

```
Section 743(b) Adjustment (INSIDE-BASIS ITEM — not included in outside basis above): $<amount>, per <source citation>
[NEEDS REVIEW: CPA to confirm treatment of Section 743(b) in this outside basis workpaper]
```

This `[NEEDS REVIEW]` line is shown for every LP with a non-zero 743(b) adjustment, regardless of whether Step 5's transferee or balance-vs-period checks also raised their own flags — the inside-basis/outside-basis distinction itself always needs CPA confirmation in context, separate from any data-quality issue with the figure.

Show the outside-basis formula with the actual sourced figures substituted, per LP — never show only the result. If either of the two inputs is a `[NEEDS REVIEW]` item from Steps 3–4, the outside basis figure for that LP is itself `[NEEDS REVIEW: cannot compute — missing <input>]`, not an estimate computed from the remaining input.

### Step 8 — Flag negative or zero outside basis

Outside basis cannot be negative under Sections 705, 731, and 733. If a computed outside basis is negative, do not report the computed number as a plain figure. Flag it as `[NEEDS REVIEW: NEGATIVE OUTSIDE BASIS — <LP> — outside basis cannot be negative under Sections 705, 731, and 733; a negative computed figure indicates either a computation error or gain under Section 731(a)(1) that would require recognition if the basis figure is correct — CPA to determine which before this K-1 is issued]`. If a computed outside basis is exactly zero, flag it separately and less urgently as `[NEEDS REVIEW: ZERO OUTSIDE BASIS — <LP> — confirm this is not an artifact of a missing or incomplete input before relying on it]`, since zero is a mathematically valid (if unusual) result in a way negative is not. In both cases, state the computed number alongside the flag so the CPA can see the magnitude, but the number is never presented as a final, accepted value.

### Step 9 — Tie to K-1 Item L and Schedule M-2

Compare the Step 3 tax-basis capital account ending balance against the draft Schedule K-1 Item L ending capital figure, and compare the fund-level roll-forward against the draft Schedule M-2. Use a tolerance of $100 (a fixed dollar tolerance, not a percentage) unless the practitioner specifies a different tolerance; state whatever tolerance is actually used in the output. For any difference beyond that tolerance, flag `[NEEDS REVIEW: unexplained difference of $<amount> between reconciled capital account and draft K-1 Item L/M-2 for <LP> — source of difference not identified from inputs]`. Do not attribute the difference to "likely rounding" or "likely a timing difference" unless a specific supporting document states that explanation. If no draft Schedule M-2 figure was provided in the inputs at all, do not silently skip the M-2 comparison — flag `[NEEDS REVIEW: draft Schedule M-2 not provided — M-2 tie-out not performed for <LP/fund>]` so the gap itself is visible rather than the M-2 row simply being absent from the output.

### Step 10 — Produce the output (see Output Format)

## Output Format

```
OUTSIDE BASIS / TAX-BASIS CAPITAL ACCOUNT RECONCILIATION — DRAFT WORKPAPER
===========================================================================
Fund / Structure:      [fund name, master-feeder/blocker structure, from input]
Period:                [reporting period, from input]
Prepared for:           [fund tax manager/CPA name or team, from input]
Workpaper Date:         [today's date]
Status:                 DRAFT — FOR CPA REVIEW AND SIGN-OFF; NOT A FINAL K-1 POSITION

────────────────────────────────────────
SECTION 1 — STRUCTURE CONSISTENCY CHECK
────────────────────────────────────────
[Per layer checked (master/feeder/blocker): ownership total vs. 100%, status (OK / NEEDS REVIEW),
 and whether each blocker's feeder/master-level capital was located in the roll-forward]

────────────────────────────────────────
SECTION 2 — LP ENTITY LAYERING REGISTER
────────────────────────────────────────
[Table: LP Name | Layering (Direct / Feeder-into-Master / Blocker-Fronted) | Layering Source/Flag]

────────────────────────────────────────
SECTION 3 — PER-LP BASIS RECONCILIATION
────────────────────────────────────────
[Per LP: Tax-Basis Capital Account (value + source citation) | Liability Share (value + source citation, by entity layer) |
 Computed Outside Basis (formula shown, capital + liability share ONLY) |
 Section 743(b) Adjustment (shown separately, labeled INSIDE-BASIS ITEM, with its own [NEEDS REVIEW] line, or "N/A — no election" with source) |
 Negative/Zero Basis Flag (N / ZERO-NEEDS REVIEW / NEGATIVE-NEEDS REVIEW, with detail if flagged) | Missing-Input Flags (if any)]

────────────────────────────────────────
SECTION 4 — K-1 ITEM L / SCHEDULE M-2 TIE-OUT
────────────────────────────────────────
[Table: LP Name | Reconciled Capital Account | Draft K-1 Item L | Draft M-2 Contribution (or "NOT PROVIDED") | Difference | Tolerance Applied | Status (TIES / NEEDS REVIEW)]

────────────────────────────────────────
SECTION 5 — BLOCKER AND FEEDER-INTO-MASTER TRACE NOTES
────────────────────────────────────────
[For each blocker-fronted or feeder-into-master LP: the trace performed, documents cited, and any inconsistency or missing document flagged]

────────────────────────────────────────
SECTION 6 — EXCEPTIONS WORKLIST FOR CPA SIGN-OFF
────────────────────────────────────────
[Every [NEEDS REVIEW] item from Sections 1–5, consolidated into one numbered list, each restated as the specific question/document the CPA or preparer must resolve before this LP's K-1 is finalized]

THIS WORKPAPER DOES NOT CONSTITUTE A FINAL TAX POSITION. No figure in Section 3 or Section 4 may be
carried onto a filed Schedule K-1 until every [NEEDS REVIEW] item touching that LP has been resolved
and the workpaper has received CPA sign-off.
```

## Auditability

- **Every reconciled figure carries a source citation** — the specific document name and the row/line, column, or schedule reference it was pulled from (e.g., "Liability Allocation Schedule, Q4 2026, 'Meridian Master Fund' tab, row for LP-014"). A figure with no named source is not acceptable output; it is either cited or flagged `[NEEDS REVIEW]`.
- **A missing source document never becomes an inferred number.** If the liability allocation schedule, 743(b) schedule, or blocker K-1 is absent for a given LP — including when an LP's share is buried inside an aggregate line with no per-LP breakout — the corresponding input and the resulting outside basis figure are both marked `[NEEDS REVIEW]` — never backfilled from the LP's ownership percentage, a prior period's figure, a peer LP's figure, or an aggregate total.
- **A 743(b) adjustment is never folded into outside basis.** It is computed and inside-basis in nature, allocated to the transferee's share of partnership assets under Section 743(b) — not an outside-basis item under Sections 705/722/742/1012. It always appears as a separate, labeled inside-basis line with its own `[NEEDS REVIEW: CPA to confirm treatment...]` flag, and the workpaper never adds it into the outside-basis formula.
- **A 743(b) figure's balance-vs-period character is never assumed.** If the input doesn't state whether a dollar amount is a net remaining adjustment or a current-period amortization figure, the workpaper flags the ambiguity by name rather than picking one reading silently.
- **A 743(b) transferee named at an inconsistent entity layer is flagged, not passed through.** The transferee of record should be the partner at the layer where the election attaches; a transferee named at a different layer (e.g., an LP named for an election made at the master-fund level in a feeder structure) is called out explicitly.
- **Structure consistency is checked before any LP-level figure is relied on.** Ownership percentages or capital totals that don't sum to 100% at a given layer, or a blocker's capital position that doesn't appear in the roll-forward for its layer, are flagged by name rather than assumed consistent.
- **Negative outside basis is always flagged, never silently reported**, as `[NEEDS REVIEW: NEGATIVE OUTSIDE BASIS]` with the regulatory basis stated (Sections 705/731/733) rather than an unsupported characterization; zero outside basis gets its own, separately labeled flag rather than being merged into the negative-basis language.
- **An omitted, elided, or aggregated row in any source schedule is flagged, not accepted as the preparer's relevance judgment.** The workpaper does not assume rows were excluded because they were irrelevant to this reconciliation.
- **A missing draft Schedule M-2 figure is flagged explicitly**, rather than the M-2 tie-out simply being left out of the output with no indication that it was skipped.
- **Unreconciled K-1 Item L / M-2 differences are stated as unexplained, not attributed to a guessed cause.** The workpaper may only characterize a difference as rounding or timing when a specific input document says so; otherwise it states the dollar difference and flags it for the CPA to trace.
- **Section 754/743(b) election status is never assumed.** Absent an explicit statement in the inputs, the workpaper flags the election status as unconfirmed rather than defaulting to "no election" (which understates the inside-basis picture) or "election in effect" (which could overstate it).
- **Blocker-fronted and feeder-into-master positions are traced through named documents at each layer**, and any layer where the document is missing or inconsistent is named specifically (which entity, which document) — not folded into a generic "data gap" note.
- **The capital-account/outside-basis distinction is never collapsed.** The two terms are never used interchangeably in the output; Item L reflects the tax-basis capital account, which is a component of — not equal to — outside basis.

## Constraints

- **Do not finalize or file a K-1.** This skill produces a CPA-review workpaper; every output carries the DRAFT / FOR CPA REVIEW labeling verbatim, and no figure is to be represented as a final tax position.
- **Do not add a Section 743(b) adjustment into the outside-basis formula under any circumstance.** It is an inside-basis item; show it separately with its own flag.
- **Do not estimate a liability share, 743(b) adjustment, or blocker allocation from an LP's ownership percentage, a prior period, a peer LP, or an aggregate line when the source document for that LP/entity combination is missing.** Flag it instead.
- **Do not assume whether a 743(b) dollar figure is a balance or a period amount** when the input does not say so; flag the ambiguity instead of picking a reading.
- **Do not pass through a Section 754 transferee named at an entity layer inconsistent with where the election was made.** Flag it for CPA confirmation.
- **Do not net, round, or reclassify a negative or zero outside basis into a different figure, and do not omit it from the output.** Both must appear, flagged, in every case they arise, using the regulatory basis stated in Step 8 rather than an unsupported "IRS-flagged" characterization.
- **Do not assume a Section 754 election's status (in effect or not) absent an explicit statement in the inputs.**
- **Do not treat an omitted, elided, or aggregated row in a source schedule as confirmation that no in-scope LP's data is affected.** Flag it.
- **Do not skip the Schedule M-2 tie-out silently when no draft M-2 figure is provided.** Flag the omission.
- **Do not recalculate or alter the official draft K-1 Item L or Schedule M-2 figures themselves.** This skill compares and reports differences; it does not edit the source tax forms.
- **Do not render a tax-return position or legal conclusion on basis-limitation rules** (e.g., Section 704(d), 465 at-risk, 469 passive-activity limitations). Flag that those determinations are the CPA's to make; this skill's job is arithmetic reconciliation and sourcing, not a tax opinion.
- **Do not treat a blocker-fronted investor's position as a standard flow-through K-1 reconciliation without flagging that the applicability of Item L to that investor needs CPA confirmation** — a blocker-fronted LP typically has no direct K-1 from the partnership at all.
- **Do not produce a fund-level summary or aggregate total before each LP's individual reconciliation (Section 3) is complete and sourced, and never include an estimated or inferred figure in any such total.**
