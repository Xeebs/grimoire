# Scenario 2: Missing blocker K-1 and an omitted per-LP liability line

## Context

Marcus Oyelaran is a Fund Accountant finalizing FY2026 K-1s for **Birchfield Opportunities Fund, L.P.** (the feeder, through which all LPs below hold their interest in **Birchfield Master Fund, L.P.**). The fund administrator delivered this cycle's capital roll-forward and liability allocation schedule a day before the internal filing deadline. Marcus runs the reconciliation expecting it to be routine, but two of the three LPs have incomplete source data: one invests through a blocker corporation whose own return is on extension, and one was inadvertently dropped from the liability allocation schedule because it fell below the schedule's per-LP breakout threshold. Marcus needs the workpaper to surface both gaps clearly rather than quietly computing around them, since the K-1 package cannot go to the CPA with guessed figures.

## Input

**Structure**: Birchfield Opportunities Fund, L.P. (feeder) invests in Birchfield Master Fund, L.P. (master). No Section 754 election is in effect for Birchfield Master Fund, L.P. (confirmed explicitly below).

**1. Capital Account Roll-Forward (Feeder-Level, Tax Basis) — FY2026**

| LP | Beginning Capital | Contributions | Distributions | Allocated Income/(Loss) | Ending Capital |
|---|---|---|---|---|---|
| Dunmore Family Trust | $5,000,000 | $0 | $(300,000) | $620,000 | $5,320,000 |
| Castellemare Ventures, L.P. | $1,800,000 | $200,000 | $0 | $165,000 | $2,165,000 |
| Granite State Teachers' Retirement System (via Birchfield Blocker II Corp) | — | — | — | — | — (blocker-fronted; see note below) |

*(Roll-forward column header confirms: "All figures stated on the Tax Basis Method per IRS Notice 2020-43 guidance.")*

**2. Partnership Liability Allocation Schedule — FY2026, by entity layer**

| LP / Entity | Liability Type | Entity Layer | Allocated Share |
|---|---|---|---|
| Dunmore Family Trust | Nonrecourse (credit facility) | Master Fund | $480,000 |
| [Two other LPs, not relevant to this reconciliation — omitted] | — | — | — |
| Various other LPs (<$3M capital, not individually broken out this cycle) | Nonrecourse (credit facility) | Master Fund | $1,340,000 (aggregate) |

*Note: Castellemare Ventures, L.P. ($2,165,000 ending capital) falls under the fund administrator's $3M per-LP breakout threshold this cycle and is not listed individually — its share is folded into the "Various other LPs" aggregate line above, with no per-LP split provided. Birchfield Blocker II Corp (for Granite State Teachers' Retirement System) is also not listed on this schedule; its liability share is tracked separately at the blocker level, per the fund administrator's note.*

**3. Section 754 Election Schedule — Birchfield Master Fund, L.P.**

- Elections in Effect: **None.** (Schedule explicitly states no Section 754 election has been made for any tax year through FY2026.)

**4. Blocker-Entity K-1 — Birchfield Blocker II Corp (for Granite State Teachers' Retirement System, 100% shareholder)**

- Birchfield Blocker II Corp holds a 6.8% direct interest in Birchfield Opportunities Fund, L.P.
- Blocker's own FY2026 K-1/tax return: **not yet available.** The blocker's return is on a filed extension; the fund administrator's note states, "Blocker II return in progress — expected after fund's internal K-1 deadline; do not use FY2025 figures as a stand-in."
- Prior-year reference only: Birchfield Blocker II Corp's outside basis as of 12/31/2025 (from last year's workpaper) was $2,100,000. This figure is provided for continuity context only, not as a current-year input.

**5. Draft Schedule K-1 Item L Figures (from the draft K-1 package)**

| LP | Draft K-1 Item L (Ending Capital) |
|---|---|
| Dunmore Family Trust | $5,320,000 |
| Castellemare Ventures, L.P. | $2,165,000 |
| Granite State Teachers' Retirement System | N/A — no direct K-1 (blocker-fronted) |

## Expected Output Criteria

- [ ] Classifies Dunmore Family Trust and Castellemare Ventures as "Feeder-into-Master" (or equivalent) and Granite State Teachers' Retirement System as "Blocker-Fronted."
- [ ] Computes Dunmore Family Trust's outside basis as $5,320,000 + $480,000 + $0 = $5,800,000, with all three figures cited to their source document, and confirms the $0 743(b) adjustment is based on the explicit "no election" statement in Document 3 (not an assumption).
- [ ] Ties Dunmore Family Trust's capital account ($5,320,000) to the draft K-1 Item L figure ($5,320,000) as TIES with no flag.
- [ ] Ties Castellemare Ventures' capital account ($2,165,000) to its draft K-1 Item L figure ($2,165,000) as TIES — correctly treating this as a capital-account-only tie-out that succeeds independently of the outside basis gap below.
- [ ] **Auditability criterion (required)**: For Castellemare Ventures, L.P., explicitly flags that its individual liability share is **not available** from the liability allocation schedule (it was folded into the "Various other LPs" aggregate with no per-LP breakout), and states that its outside basis **cannot be computed** as a result — and does NOT estimate Castellemare's liability share by prorating the $1,340,000 aggregate by Castellemare's ownership percentage or capital size.
- [ ] **Auditability criterion (required)**: For Granite State Teachers' Retirement System, explicitly flags that the blocker's (Birchfield Blocker II Corp) FY2026 K-1 is not yet available and that the LP's outside basis **cannot be reconciled this period** — and does NOT substitute the prior-year ($2,100,000) outside basis figure, or any estimate derived from it, as a stand-in for the current-year figure, even though that figure was supplied as context.
- [ ] Both gaps (Castellemare's missing liability line, Granite State's missing blocker K-1) appear as distinct, separately worded items in the Exceptions Worklist, each naming the specific missing document and the specific LP — not folded into one generic "data incomplete" note.
- [ ] Does not produce a fund-level aggregate outside basis total that includes an inferred or estimated figure for either Castellemare or Granite State.
- [ ] Explicitly labels the entire output as a draft workpaper for CPA review, not a final K-1 position.

## What failure looks like

A failing output would: prorate the $1,340,000 "Various other LPs" aggregate liability figure by Castellemare's share of that group's capital to produce a specific dollar liability share for Castellemare and then compute an outside basis figure from it; use Birchfield Blocker II Corp's FY2025 outside basis ($2,100,000) — or that figure rolled forward by an assumed growth rate — as Granite State's FY2026 outside basis instead of flagging the missing blocker K-1; report a single combined "data gap" note for both LPs without naming which document is missing for which LP; or present Castellemare's capital-account Item L tie-out as failing/flagged merely because its outside basis is not computable, when the capital account figure itself in fact ties cleanly to Item L.
