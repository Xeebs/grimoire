# Outside Basis / Capital Account Reconciler

**Industry**: Finance
**Role**: Fund Tax Manager / Fund Accountant (K-1 Preparation)
**Time saved**: An estimate, not a sourced benchmark — roughly 1.5–3 hours per LP batch versus manually cross-referencing the roll-forward, liability schedule, 743(b) schedule, and blocker K-1s line by line before handing the package to the CPA. The model does the cross-document pull and arithmetic; you spend your time on the exceptions list, not re-deriving figures that already tie.

## What it does

Given a partner capital account roll-forward, a partnership liability allocation schedule, a Section 754/743(b) adjustment schedule (if applicable), and any blocker-entity K-1s, this prompt reconciles each LP's outside basis to their tax-basis capital account — tracing through feeder-into-master and blocker-corporation layering — ties the result to the draft Schedule K-1 Item L and Schedule M-2, and produces a CPA-ready exceptions list. Outside basis is computed strictly as tax-basis capital account plus liability share; any Section 743(b) adjustment is shown separately as an inside-basis item, never folded into the outside-basis figure. It flags negative/zero outside basis, missing source documents, ambiguous 743(b) figures, structure inconsistencies, and unexplained K-1/M-2 differences explicitly instead of estimating around them.

## When to use it

Use this after the capital account roll-forward and liability allocation schedule have been drafted for the period, and before the K-1 package goes to the CPA for sign-off — specifically when the fund structure includes a master-feeder arrangement, a fund-of-funds, or blocker corporations for tax-exempt/non-US investors, where basis data for the same LP can live in separate fund-administration and blocker-entity records.

## Prompt template

```
You are helping a fund tax manager reconcile each LP's outside basis to their tax-basis
capital account for {FUND NAME} ({STRUCTURE TYPE: master-feeder / fund-of-funds / blocker
structure}) for the period {REPORTING PERIOD}, ahead of CPA sign-off on Schedule K-1 Item L
and Schedule M-2.

Source documents (paste or describe each; note if any is missing for a given LP):
1. PARTNER CAPITAL ACCOUNT ROLL-FORWARD: {paste — beginning balance, contributions,
   distributions, allocated income/loss, ending balance, per LP}
2. PARTNERSHIP LIABILITY ALLOCATION SCHEDULE: {paste — each LP's share of recourse/
   nonrecourse liabilities, noting which entity layer (master fund / feeder / blocker)
   each liability sits at}
3. SECTION 754/743(b) ADJUSTMENT SCHEDULE (if a 754 election is in effect): {paste, or
   state "no 754 election in effect" explicitly, or state "election status unknown"}
4. BLOCKER-ENTITY K-1s / EQUIVALENT STATEMENTS (for any LP invested through a blocker
   corporation): {paste, or state "not yet available" for any missing one}
5. DRAFT SCHEDULE K-1 ITEM L / SCHEDULE M-2 FIGURES: {paste the draft figures to tie out
   against; state explicitly if a draft M-2 figure is not yet available}
6. PRIOR-PERIOD OUTSIDE BASIS (optional, for continuity context only — never to be used
   as a current-period substitute): {paste if available}

Do the following, per LP, in order. Do not skip to a fund-level summary before each LP's
own reconciliation is complete:

1. Before reconciling any individual LP, check structure consistency: do ownership
   percentages/capital totals sum to 100% at each layer (master/feeder/blocker) where
   stated? Does every blocker's feeder/master-level capital appear as its own row in the
   roll-forward? Flag any gap or inconsistency by name before proceeding.
2. Classify each LP's entity layering as Direct, Feeder-into-Master, or Blocker-Fronted.
   If layering isn't stated, flag it as missing rather than assuming Direct.
3. Pull the tax-basis capital account ending balance from the roll-forward, citing the
   exact row/column. If the roll-forward doesn't specify it's tax-basis capital (vs. GAAP
   or 704(b) capital), flag that. If any source schedule shows signs of omitted, elided,
   or aggregated rows (e.g., "two other LPs omitted," "LPs below $X folded into an
   aggregate line"), flag that the schedule's completeness is not confirmed — do not treat
   the omission as someone else's relevance judgment already resolved.
4. Pull the liability share from the liability allocation schedule, citing the exact
   row/column and which entity layer it sits at. If the schedule is silent, missing, or
   the LP's share is buried in an aggregate line with no individual breakout, flag it —
   do NOT estimate a share from ownership %, capital size, or the aggregate total.
5. Pull the Section 743(b) adjustment if a 754 election is in effect, citing the schedule,
   the underlying asset, and the amortization/depletion treatment. Before using the
   figure:
   - If the input doesn't say whether the transferee of record matches the entity layer
     where the election was actually made (e.g., an LP named as transferee for an
     election made at the master-fund level in a feeder structure), flag that
     inconsistency for CPA confirmation.
   - If the input doesn't explicitly state whether a given dollar figure is the net
     remaining adjustment or a current-period amortization amount, flag that ambiguity by
     name — do not infer "net of amortization" from a total-divided-by-years calculation
     or any other inference; only use that framing if the input itself states it.
   If election status isn't stated in the inputs at all, flag it as unconfirmed — do not
   assume either "no election" or "election in effect."
6. For feeder-into-master LPs, confirm the master-to-feeder allocation matches the
   feeder-to-LP allocation, citing both schedules. For blocker-fronted LPs, trace the
   blocker's K-1 to the LP's economic interest; if the blocker K-1 is missing or
   inconsistent, flag it and do not reconcile from the master-level allocation alone, and
   never substitute a prior-period figure for a missing current-period one even if a
   prior-period figure was supplied for context.
7. Compute: Outside Basis = Tax-Basis Capital Account + Liability Share. Section 743(b)
   adjustments are NEVER part of this formula — a 743(b) adjustment is an inside-basis
   item, allocated to the transferee's share of partnership assets, not the partner's own
   outside basis. Show the outside-basis formula with sourced figures substituted — never
   just the result. Then, if a 743(b) adjustment applies to this LP, show it as a
   separate line labeled "INSIDE-BASIS ITEM — not included in outside basis above," always
   accompanied by a flag that CPA confirmation of its treatment in this workpaper is
   needed. If either outside-basis input is flagged as missing, the outside basis for
   that LP is itself flagged as "cannot compute," not estimated from the remaining input.
8. If computed outside basis is negative, flag it explicitly: outside basis cannot be
   negative under Sections 705, 731, and 733; a negative figure means either a
   computation error or gain under Section 731(a)(1) that would require recognition if the
   basis figure is correct, for the CPA to determine which — never report it as a plain
   final number. If computed outside basis
   is exactly zero, flag that separately (it's mathematically valid, unlike negative, but
   still worth confirming it isn't an artifact of a missing input).
9. Compare the reconciled capital account against the draft K-1 Item L and Schedule M-2
   figures. Use a $100 fixed-dollar tolerance unless I specify otherwise, and state
   whatever tolerance you used. Flag any difference beyond tolerance as unexplained — do
   not guess that it's "probably rounding" or "probably timing" unless a source document
   says so. If no draft Schedule M-2 figure was provided at all, flag that the M-2
   tie-out could not be performed — don't just leave it out of the output silently.
10. Produce the output below.

CRITICAL — flag, don't guess:
- Any missing source document for a specific LP/entity combination must be flagged by name
  (which document, which LP) — never backfilled from ownership %, capital size, a prior
  period, a peer LP's figure, or an aggregate line.
- Any omitted or aggregated row in a source schedule must be flagged as a completeness gap,
  not treated as an already-resolved relevance judgment.
- A Section 743(b) adjustment is never added into outside basis — it's shown separately as
  an inside-basis item with its own CPA-confirmation flag, every time one applies.
- A 743(b) figure's balance-vs-period character, and its transferee's entity layer, are
  never assumed — flag ambiguity or inconsistency by name.
- Negative outside basis is always flagged with the regulatory basis stated (Sections 705,
  731, 733), magnitude shown, never presented as accepted. Zero gets its own, separate flag.
- Section 754 election status is never assumed either way absent an explicit statement.
- A blocker-fronted LP typically has no direct K-1 from the partnership — flag that Item L
  applicability to that investor needs CPA confirmation; don't reconcile it as a standard
  flow-through case.
- A missing draft Schedule M-2 figure is flagged, not silently skipped.
- Use "[NEEDS REVIEW: ...]" as the exact flag marker, stating what's missing/uncertain and
  what document or confirmation would resolve it.

OUTPUT FORMAT:

OUTSIDE BASIS / TAX-BASIS CAPITAL ACCOUNT RECONCILIATION — DRAFT WORKPAPER
Fund/Structure | Period | Status: DRAFT — FOR CPA REVIEW, NOT A FINAL K-1 POSITION

SECTION 1 — Structure Consistency Check (per layer: ownership total vs. 100%, status,
  whether each blocker's capital was located in the roll-forward)
SECTION 2 — LP Entity Layering Register (table: LP | Layering | Source/Flag)
SECTION 3 — Per-LP Basis Reconciliation (table: LP | Capital Account [value+source] |
  Liability Share [value+source+layer] | Computed Outside Basis [capital + liability share
  only, formula shown] | 743(b) Adjustment [shown separately, labeled INSIDE-BASIS ITEM,
  with its own flag, or "N/A — no election" with source] | Negative/Zero Basis Flag |
  Missing-Input Flags)
SECTION 4 — K-1 Item L / Schedule M-2 Tie-Out (table: LP | Reconciled Capital | Draft
  Item L | Draft M-2 [or "NOT PROVIDED"] | Difference | Tolerance | Status: TIES / NEEDS
  REVIEW)
SECTION 5 — Blocker and Feeder-into-Master Trace Notes (per affected LP: documents
  cited, trace performed, any inconsistency/missing document)
SECTION 6 — Exceptions Worklist for CPA Sign-Off (every NEEDS REVIEW item, numbered,
  restated as the specific question/document needed to resolve it)

Do not finalize or file any K-1. Do not alter the draft K-1/M-2 figures themselves — only
compare and report differences. Do not render a tax-return position on basis-limitation
rules (Section 704(d), 465, 469) — flag those for the CPA.
```

## Example output

```
SECTION 3 — PER-LP BASIS RECONCILIATION (excerpt)

LP: Hartwell Pension Trust (Blocker-Fronted via "Meridian Blocker Corp")
  Capital Account:   N/A — investor holds no direct capital account in the fund;
                      see Section 5 blocker trace.
  Liability Share:   [NEEDS REVIEW: blocker-level liability allocation not provided —
                      do not infer from Hartwell's indirect ownership %]
  Computed Outside Basis: [NEEDS REVIEW: cannot compute — missing blocker liability
                      allocation; also flag whether Item L applies to this investor at
                      all — see Section 2]
  743(b) Adjustment: N/A — adjustment schedule confirms no 754 election at blocker level
                      (Section 754 Schedule, p.2, "Elections in Effect" table)
  Negative/Zero Basis Flag: N/A — not computable this period

LP: Castellan Growth Partners, L.P. (Direct)
  Capital Account:   $4,218,006 (Capital Roll-Forward Q4 2026, row "Castellan Growth
                      Partners, L.P.", column "Ending Tax-Basis Capital")
  Liability Share:   $612,400 — nonrecourse, master fund layer (Liability Allocation
                      Schedule, "Master Fund" tab, row LP-07)
  Computed Outside Basis: $4,218,006 + $612,400 = $4,830,406
  743(b) Adjustment: $0 — no 754 election in effect (Section 754 Schedule, "Elections in
                      Effect" table, confirmed "None")
  Negative/Zero Basis Flag: N — positive, no flag required
```

## Tips

- Supply the liability allocation schedule broken out by entity layer (master/feeder/
  blocker), not just a fund-level total — the reconciliation can't trace layering correctly
  from a single blended number, and an aggregated "various other LPs" line will get flagged
  as a per-LP gap rather than silently prorated.
- If you don't yet have a blocker's K-1 for the period, say so explicitly rather than
  omitting that LP — the prompt is designed to flag the gap rather than skip the LP
  entirely, which keeps it visible on the exceptions worklist.
- If a 754 election is in effect, state plainly which entity is the transferee of record
  and whether a given 743(b) dollar figure is a balance or a period amount — the prompt
  will flag ambiguity on both points, but giving it the answer up front avoids an
  avoidable exception.
- Run this before, not after, the K-1 package is finalized — it's meant to generate the
  CPA's review list, not to audit an already-issued K-1.
