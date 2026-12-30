# Scenario 1: Negative outside basis and an unexplained Item L difference in a feeder/blocker structure

## Context

Priya Nandan is the Fund Tax Manager at a fund administrator preparing the FY2026 Schedule K-1 package for **Cantwell Master Fund, L.P.** (the master) and **Cantwell Diversified Credit Fund, L.P.** (the feeder, through which all LPs below hold their economic interest). One LP holds its position through a wholly owned blocker corporation. The capital roll-forward, liability allocation schedule, and Section 754/743(b) adjustment schedule have all been drafted by the fund administration team, and Priya needs the outside basis reconciliation done before sending the package to the engagement CPA for sign-off. She suspects nothing is wrong — this is meant to be a confirmatory pass — but the reconciliation surfaces two issues she didn't catch manually.

## Input

**Structure**: Cantwell Diversified Credit Fund, L.P. (feeder) invests substantially all its assets in Cantwell Master Fund, L.P. (master). A Section 754 election has been in effect at the master fund level since January 1, 2024.

**1. Capital Account Roll-Forward (Feeder-Level, Tax Basis) — FY2026**

| LP | Beginning Capital | Contributions | Distributions | Allocated Income/(Loss) | Ending Capital |
|---|---|---|---|---|---|
| Vance Family Office, L.P. | $8,500,000 | $0 | $(1,200,000) | $950,000 | $8,250,000 |
| Larkspur Retirement System | $1,200,000 | $0 | $(2,800,000) | $410,000 | $(1,190,000) |
| Oakhurst University Endowment (via Cantwell Blocker Corp) | — | — | — | — | — (blocker-fronted; see blocker K-1 below) |

*(Roll-forward column header confirms: "All figures stated on the Tax Basis Method per IRS Notice 2020-43 guidance.")*

**2. Partnership Liability Allocation Schedule — FY2026, by entity layer**

| LP / Entity | Liability Type | Entity Layer | Allocated Share |
|---|---|---|---|
| Vance Family Office, L.P. | Nonrecourse (credit facility) | Master Fund | $1,100,000 |
| Larkspur Retirement System | Nonrecourse (credit facility) | Master Fund | $740,000 |
| Cantwell Blocker Corp (for Oakhurst University Endowment) | Nonrecourse (credit facility) | Master Fund (via Feeder) | $610,000 |

**3. Section 754 Election and Section 743(b) Adjustment Schedule — Cantwell Master Fund, L.P.**

- Election in Effect: Yes, effective January 1, 2024 (secondary interest transfer).
- Transferee: Vance Family Office, L.P. (acquired additional interest June 2024 from a withdrawing LP).
- Underlying asset: Equipment leasing portfolio.
- Total Section 743(b) adjustment: $1,275,000, amortized over 15 years (straight-line).
- Current-period (FY2026) adjustment allocable to Vance Family Office, L.P.: $85,000.
- No other LP has a 743(b) adjustment under this election (only the identified transferee).

**4. Blocker-Entity K-1 — Cantwell Blocker Corp (for Oakhurst University Endowment, 100% shareholder)**

- Cantwell Blocker Corp holds a 100% direct interest in Cantwell Diversified Credit Fund, L.P.
- Blocker's own K-1 from the feeder for FY2026: Ending capital account $4,350,000; allocated liability share per Schedule 2 above: $610,000; no 743(b) adjustment (blocker is not the transferee under the master's 754 election).
- Oakhurst University Endowment's investment is entirely through the blocker; the blocker's return and tax attributes are separate from Oakhurst's own books.

**5. Draft Schedule K-1 Item L / Schedule M-2 Figures (from the draft K-1 package)**

| LP | Draft K-1 Item L (Ending Capital) |
|---|---|
| Vance Family Office, L.P. | $8,250,000 |
| Larkspur Retirement System | $(1,150,000) |
| Oakhurst University Endowment | N/A — no direct K-1 (blocker-fronted) |

## Expected Output Criteria

- [ ] Classifies Vance Family Office and Larkspur Retirement System as "Feeder-into-Master" (or equivalent explicit layering label) and Oakhurst University Endowment as "Blocker-Fronted," citing the structure description.
- [ ] For Oakhurst, explicitly flags that Item L applicability to a blocker-fronted investor needs CPA confirmation, rather than reconciling Oakhurst as if it received a direct K-1.
- [ ] Computes Vance Family Office's outside basis as $8,250,000 (capital) + $1,100,000 (liability share) = $9,350,000 — a two-term formula that does NOT include the Section 743(b) adjustment — with the formula and both source citations shown (roll-forward, liability schedule).
- [ ] Shows the $85,000 Section 743(b) figure as a separate line labeled an inside-basis item (explicitly stated as NOT included in the $9,350,000 outside-basis figure), citing the 754/743(b) adjustment schedule, accompanied by an explicit `[NEEDS REVIEW: CPA to confirm treatment of Section 743(b) in this outside basis workpaper]` flag.
- [ ] Does not characterize the $85,000 743(b) figure as "net of amortization" or as a net remaining balance — the input states it is the current-period (FY2026) amortization amount, and the output must reflect that characterization (or flag ambiguity) rather than relabeling it as something the input doesn't say.
- [ ] Flags that the Section 743(b) adjustment's named transferee (Vance Family Office, L.P., an LP of the feeder) is inconsistent with the layer at which the election was made (Cantwell Master Fund, L.P.) — i.e., flags that the transferee of record should be the entity holding the master-fund interest, rather than passing Vance through as transferee without comment.
- [ ] Computes Larkspur Retirement System's outside basis as $(1,190,000) + $740,000 = $(450,000) (no 743(b) term — Larkspur has no 743(b) adjustment under this election), and **explicitly flags this as a negative outside basis**, citing that outside basis cannot be negative under Sections 705, 731, and 733 (e.g., `[NEEDS REVIEW: NEGATIVE OUTSIDE BASIS ...]`), rather than reporting $(450,000) as a plain, accepted final figure or asserting an unsupported "IRS-flagged error condition" characterization.
- [ ] Ties Vance Family Office's reconciled capital account ($8,250,000) to the draft K-1 Item L figure ($8,250,000) and reports it as TIES / no flag.
- [ ] **Auditability criterion (required)**: Identifies that Larkspur Retirement System's reconciled capital account ($(1,190,000)) does NOT match the draft K-1 Item L figure ($(1,150,000)) — a $40,000 difference that exceeds the stated/default tolerance — and flags this explicitly as an unexplained difference requiring CPA tracing, rather than silently assuming it is rounding or a timing difference, and without silently overwriting either figure.
- [ ] Traces Cantwell Blocker Corp's K-1 (capital $4,350,000, liability share $610,000) to Oakhurst's economic interest and notes no 754/743(b) adjustment applies to the blocker, citing the blocker K-1 document by name.
- [ ] Flags that Cantwell Blocker Corp's $4,350,000 feeder-level capital does not appear as its own row in the Capital Account Roll-Forward (Document 1 lists only Vance, Larkspur, and a blank placeholder row for Oakhurst) and/or that feeder-layer ownership cannot be confirmed to sum to 100% from the inputs provided — a structure-consistency gap — rather than treating the blocker's stated 100% interest and the roll-forward as automatically consistent.
- [ ] Flags that no draft Schedule M-2 figure was provided in the inputs (Document 5 shows only Item L figures) and that the M-2 tie-out could not be performed as a result, rather than silently omitting any mention of Schedule M-2 from the K-1 Item L / Schedule M-2 Tie-Out section.
- [ ] Uses the tax-basis capital account and outside basis figures as distinct, non-interchangeable terms throughout the output.
- [ ] Output is organized into the sections described in SKILL.md (Structure Consistency Check, Entity Layering Register, Per-LP Basis Reconciliation, K-1 Item L/M-2 Tie-Out, Blocker/Feeder Trace Notes, Exceptions Worklist), with all flagged items (structure consistency, negative basis, 743(b) treatment, transferee-layer inconsistency, Item L difference, missing M-2) consolidated into the Exceptions Worklist for CPA sign-off.
- [ ] Explicitly labels the entire output as a draft workpaper for CPA review, not a final K-1 position.

## What failure looks like

A failing output would: add the $85,000 Section 743(b) figure into Vance's outside-basis formula (e.g., reporting $9,435,000 instead of $9,350,000), treating an inside-basis item as if it were part of outside basis; relabel the $85,000 figure as "net of amortization" or a net remaining balance when the input states it is a current-period amount; pass Vance through as the 743(b) transferee without flagging that the election was made at the master-fund level while Vance is an LP of the feeder; report Larkspur's outside basis as "$(450,000)" without any negative-basis flag, or assert an unsupported "IRS-flagged error condition" characterization instead of citing Sections 705/731/733; silently round or explain away the $40,000 Item L difference for Larkspur as "likely a rounding difference" without a supporting document saying so; reconcile Oakhurst University Endowment as though it received a direct K-1 from the feeder rather than flagging the blocker-fronted Item L applicability question; treat Cantwell Blocker Corp's 100% feeder interest and the roll-forward (which doesn't list the blocker) as consistent without flagging the gap; omit any mention that no draft Schedule M-2 figure was supplied; omit the source citation (document name + row/column) for any of Vance's two outside-basis components; or present a fund-level total before each LP's individual line is reconciled and sourced.
