---
name: cross-brokerage-wash-sale-reconciler
description: Reconciles wash sales across every brokerage, spousal, and IRA account a taxpayer controls — none of which any single 1099-B detects — and produces a disallowed-loss and adjusted-basis schedule for Schedule D / Form 8949 preparation.
industry: finance
role: Tax Preparer / CPA preparing individual returns with multiple brokerage accounts
trigger: All 1099-Bs for the taxpayer (and spouse, and any IRAs) are in hand and the preparer is about to populate Schedule D / Form 8949, and the taxpayer or spouse holds accounts at more than one brokerage and/or an IRA that traded the same or related securities during the tax year.
---

## Context

Each broker's 1099-B only applies wash-sale detection to trades inside that single account, using its own CUSIP-level matching. The wash-sale rule under IRC §1091, however, attaches to the *taxpayer* — and, per IRS Pub. 550, to purchases by the taxpayer's spouse — across every account either of them controls, including IRAs. When a taxpayer sells a security at a loss in one brokerage account and the same or a substantially identical security is repurchased within the 61-day window (30 days before through 30 days after the sale) in a *different* account, neither broker's system sees the other side of the trade. The loss gets reported as fully allowed on each 1099-B's Box 1g (which only reflects same-account matches), when IRC §1091 actually disallows all or part of it. Tax software imports the 1099-B figures as given and does not re-derive cross-account matches. This is confirmed directly in practitioner forum threads (TurboTax Community) where preparers are told the cross-broker case must be tracked "manually."

The preparer invokes this skill once all 1099-B trade-lot detail is assembled, before finalizing Schedule D and Form 8949, specifically to catch the wash sales no single broker could see.

## Required Inputs

The preparer must supply, for **every** account the taxpayer and/or spouse controls (taxable brokerage accounts at every institution, spouse's accounts, and all IRAs — traditional, Roth, SEP):

1. Account identifier (institution + last 4 of account number) and account type (individual taxable / joint / spousal taxable / Traditional IRA / Roth IRA / etc.) and owner (taxpayer or spouse).
2. Full trade-lot detail per account: security identifier (ticker and/or CUSIP), trade date, transaction type (sale/purchase), shares/contracts, proceeds, cost basis, the acquisition/holding-period start date of each sold lot (needed to tack the replacement lot's holding period under §1091(d)), and the broker's own wash-sale-disallowed amount if any (1099-B Box 1g), for every lot — not just the ones the preparer suspects.
3. Filing status and marital status during the tax year (affects whether spousal-attribution matching applies).
4. Any known corporate actions (splits, mergers, spin-offs, ticker changes) affecting the securities traded, if the preparer is aware of them.

If any of 1–4 is incomplete for a given account, do not proceed to silently assume the missing account traded nothing — flag the gap per the Auditability block below.

## Instructions

1. **Build one unified lot ledger** across all supplied accounts, tagged by account, owner, and account type. Do not analyze any account in isolation.
2. **Identify every loss-sale lot** (proceeds < basis) across the unified ledger.
3. **For each loss-sale lot, scan the entire unified ledger** — every account, every owner — for purchases (or contracts/options to acquire, per §1091(a)) of the same or a substantially identical security, dated from 30 calendar days before the sale through 30 calendar days after it (the 61-day window), including the sale date itself.
4. **Classify each candidate match into one of three tiers.** Every match is either Confirmed, Confirmed-with-advisory, or Pending — never a fourth, silent "resolved by inference" state:
   - **Tier 1 — Confirmed** (counts in the confirmed incremental-disallowed-loss total):
     - **Same CUSIP/ticker repurchase** → confirmed match, no flag needed.
     - **Option or contract to acquire the same underlying** within the window → confirmed match per §1091(a). This counts in the confirmed total. Also attach a Tier 2 advisory flag (below) — the option match itself is never in doubt; only its disclosure posture is a judgment call.
     - **Repurchase inside an IRA** (own, or spouse's if uncertain of attribution) → confirmed match for disallowance. This counts in the confirmed total. Also attach a Tier 2 advisory flag (below) — the disallowance itself is not in doubt; only the permanence of the lost basis benefit needs calling out.
   - **Tier 2 — Confirmed, with disclosure advisory** (same dollar amount as Tier 1, stays in the confirmed total, but carries an informational marker for the preparer's professional judgment):
     - Option/contract match → mark `[DISCLOSURE ADVISORY: option economic equivalence]`. Economic depth (deep ITM vs. far OTM/LEAPS) affects practitioner disclosure posture but not the statute — the match and disallowance stand regardless.
     - IRA repurchase → mark `[DISCLOSURE ADVISORY: IRA repurchase — permanent disallowance under Rev. Rul. 2008-5]`. The disallowed loss does NOT step up the basis of anything inside the IRA, so the basis benefit is lost permanently, not deferred. This is the single costliest and most-missed case — always surface it distinctly, even though the dollar amount stays in the confirmed total.
   - **Tier 3 — Pending** (excluded from the confirmed total until the preparer resolves it — this is the ONLY tier that is excluded):
     - **Different security, same issuer, different class/series, or affected by a merger/spin-off during the window** → mark `[NEEDS REVIEW: substantially-identical judgment — <reason>]` — do not assume either way, and do not count the dollar amount in the confirmed total.
     - **Different ETF/fund tracking the same or a near-identical index or basket** (e.g., two S&P 500 ETFs from different issuers) → mark `[NEEDS REVIEW: substantially-identical judgment — <reason>]` — this is unsettled under current IRS guidance; do not silently treat as a match or a non-match, and do not count the dollar amount in the confirmed total.

   Do not confuse Tier 2 (an informational advisory on a match that IS disallowed and IS counted) with Tier 3 (a genuine open question on whether a match exists at all, NOT counted until resolved). The only trigger for excluding a dollar amount from the confirmed total is a Tier 3 substantially-identical-security judgment call.
5. **Allocate shares for partial matches.** If the repurchased quantity is less than the loss-sale quantity, disallow only the pro-rata loss on the matched shares (default: earliest-acquired replacement lots matched first, unless the input specifies a different lot-relief method) and mark the remainder of the loss-sale lot as allowed. Never disallow the full loss on a partial match, and never assume full match without checking share counts.
6. **Recompute, for each Tier 1/Tier 2 match (and the matched portion of a partial match):**
   - Disallowed loss amount (the matched portion only).
   - Adjusted basis of the replacement lot, by replacement type:
     - **Stock replacement**: original cost basis + disallowed loss.
     - **Option/contract replacement**: the option's premium paid + disallowed loss. The disallowed stock-sale loss increases the basis of the option contract itself. If the option is later exercised, this increased basis carries into the basis of the shares acquired on exercise; if the option instead expires or is closed unexercised, the added basis reduces the gain (or increases the loss) recognized on that option at that time. State which scenario applies if known, or flag `[NEEDS REVIEW: option disposition unknown]` if the option's eventual fate (exercise/expiration/close) isn't in the input.
     - **IRA replacement**: skip the step-up entirely — basis benefit is lost permanently, not transferred (Rev. Rul. 2008-5) — and say so explicitly in that row's notes per the Tier 2 advisory flag.
   - Adjusted holding period of the replacement lot = tacked to include the holding period of the original (sold) lot, per §1091(d) — flag if this flips the replacement lot's short-term/long-term character. For an option replacement, the tacked holding period applies to the option contract's own holding period. If the sold lot's acquisition/holding-period start date was not supplied, mark the holding-period column `[NEEDS REVIEW: missing input — sold-lot acquisition date]` rather than guessing it.
7. **Compare against what each broker already disallowed** (1099-B Box 1g). Report only the *incremental* disallowance this cross-account analysis adds — do not double-count a wash sale the broker already caught within its own account.
8. **Never resolve a Tier 3 (Pending) classification from step 4 by guessing.** Carry every `[NEEDS REVIEW: substantially-identical judgment — ...]` item into the output with the specific reason, and exclude its dollar amount from the confirmed total until the preparer resolves it. Tier 2 (`[DISCLOSURE ADVISORY: ...]`) items are NOT excluded — they stay in the confirmed total; the advisory marker is informational only and never changes which total a dollar amount belongs to.

## Output Format

Produce, in this order:

1. **Summary table**, with these lines (do not collapse any of them into one figure):
   - Total realized loss as reported across all 1099-Bs.
   - Already disallowed by brokers, own-account only (1099-B Box 1g).
   - **Confirmed incremental disallowed loss** (this analysis) — the sum of every Tier 1 and Tier 2 match's disallowed amount (mechanical CUSIP/ticker matches, option/contract matches, and IRA repurchases), net of what the broker already disallowed. State the components (e.g., "$3,000 TSLA + $3,000 ABCD/option = $6,000").
   - **Pending review, excluded from confirmed** — the sum of every Tier 3 match's disallowed amount (substantially-identical-security judgment calls only). State the components.
   - Total allowable loss after adjustment = as-reported loss − confirmed incremental disallowed loss. (Pending amounts remain allowed, provisionally, until the preparer resolves the Tier 3 judgment call — say so.)
2. **Reconciliation schedule** (one row per matched pair, including Pending pairs), columns:
   `Loss Sale (Account / Owner / Security / Trade Date / Shares / Loss $)` | `Replacement Purchase (Account / Owner / Security / Trade Date / Shares)` | `Shares Matched` | `Incremental Disallowed Loss $` | `Adjusted Basis of Replacement Lot` | `Holding Period Impact` | `Form 8949 Treatment` | `Notes / Flags (state the tier: Confirmed, Confirmed + DISCLOSURE ADVISORY, or Pending/NEEDS REVIEW)`
   The `Form 8949 Treatment` column states, for each Tier 1/Tier 2 row the broker didn't already flag, that it requires adjustment code **W** in column (f) and the disallowed amount as a positive entry in column (g) of Form 8949. For a Tier 3 (Pending) row, state that no Form 8949 adjustment is entered until the preparer resolves the judgment call.
3. **Flagged-for-review**, split into two labeled sub-lists so advisory and pending items are never confused:
   - **3a. Disclosure advisories (informational — amounts already included in the confirmed total)**: every `[DISCLOSURE ADVISORY: ...]` item, with its reason and the specific lots involved.
   - **3b. Pending judgment calls (excluded from the confirmed total)**: every `[NEEDS REVIEW: substantially-identical judgment — ...]` item, with its reason, the specific lots involved, and what information or judgment call would resolve it.
4. **Input gaps list**: any account, owner, lot field (including a missing acquisition/holding-period start date), or time period the preparer should have supplied but didn't, called out explicitly as `[NEEDS REVIEW: missing input — ...]` — never silently treated as "no activity" or inferred.

## Auditability Block

- Every row in the reconciliation schedule and every flagged item must cite its source by **account identifier (institution + last 4) + owner + trade date + security identifier**, exactly as given in the input — e.g., "Fidelity ...4471 (taxpayer), 2026-03-14, AAPL" — so the preparer can trace every number back to a specific 1099-B line without re-deriving it.
- Every match is labeled with one of three tiers, in-line in the schedule, and the tier — not a blanket "it's a judgment call" instinct — determines whether its dollar amount sits in the confirmed total:
  1. **Confirmed** — mechanical CUSIP/ticker matches, option/contract matches under §1091(a), and IRA repurchases. Counted in the confirmed incremental-disallowed-loss total.
  2. **Confirmed, with `[DISCLOSURE ADVISORY: <reason>]`** — the same option and IRA matches from Tier 1, carrying an informational note (option economic-equivalence posture, or IRA permanence-of-disallowance under Rev. Rul. 2008-5). Still counted in the confirmed total — the advisory flag never removes a dollar amount from it.
  3. **Pending, with `[NEEDS REVIEW: substantially-identical judgment — <reason>]`** — genuine open questions on whether a match exists at all: cross-issuer index ETFs/funds, merger- or corporate-action-affected pairs, and different share classes/series of the same issuer. Excluded from the confirmed total until the preparer resolves it. This is the only tier excluded from confirmed totals.
- Any missing account, missing lot detail, or missing cost-basis figure needed to complete the analysis is marked `[NEEDS REVIEW: missing input — <what and where>]` rather than assumed to be zero, absent, or immaterial.
- The output always shows the "as reported" figures (from the 1099-Bs as given) alongside the "as adjusted" figures, so no number silently overwrites what the broker reported — the preparer sees both and the delta.
- If the IRS/Treasury guidance on a classification point is genuinely unsettled (e.g., cross-issuer ETF substantial identity), the output says so explicitly rather than presenting one interpretation as settled law.

## Constraints

- Do NOT silently assume a security is or is not "substantially identical" to another when it isn't an exact CUSIP/ticker match — always flag per the Auditability block.
- Do NOT assume full-lot matching when share counts differ between the loss sale and the replacement purchase — always prorate and show the math.
- Do NOT net or overwrite the broker-reported 1099-B figures — always preserve "as reported" alongside "as adjusted."
- Do NOT treat a repurchase inside an IRA the same as an ordinary cross-account wash sale — the permanent loss of basis benefit under Rev. Rul. 2008-5 must be called out with a `[DISCLOSURE ADVISORY: ...]` flag every time it occurs, even though the dollar amount stays in the confirmed total.
- Do NOT exclude a Tier 1/Tier 2 match (mechanical, option/contract, or IRA) from the confirmed total just because it carries a `[DISCLOSURE ADVISORY: ...]` flag — only a Tier 3 substantially-identical-security judgment call is excluded.
- Do NOT recommend future trades, harvesting opportunities, or portfolio changes — this skill is a backward-looking reconciliation of trades that already happened, not a tax-loss-harvesting planning tool.
- Do NOT treat an account the preparer didn't supply data for as having had no activity — flag it as a gap instead.
- Do NOT present the final schedule as filing-ready without preparer sign-off — state plainly that every `[NEEDS REVIEW]` item must be resolved by the preparer before the figures are used on Form 8949.
- Do NOT provide general tax advice beyond the wash-sale reconciliation itself (e.g., do not opine on unrelated positions or strategies).
