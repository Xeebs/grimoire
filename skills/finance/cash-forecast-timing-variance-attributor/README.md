# Cash Forecast Timing Variance Attributor

**Industry**: Finance
**Role**: Treasury Analyst / FP&A Cash Forecasting Analyst
**Time saved**: Treasury teams describe the weekly actual-vs-forecast reconciliation and rebuild as consuming most of an analyst's week (vendor estimate, not independently verified — treat as directional). This template doesn't estimate a figure; it gives you a line-level, bank-tied attribution you'd otherwise build by hand in a spreadsheet, so you can spend the saved time reviewing the NEEDS REVIEW items instead of re-deriving every match yourself.

## What it does

Takes your prior 13-week cash flow forecast, this week's (or these weeks') actual bank activity export, the opening bank balance, and the AR/AP aging the forecast was built from, and classifies every receipt and disbursement variance as a **timing shift** (same item, different week — with the week shift stated), a **volume change** (same item, different amount), or a **true change** (an item never in the forecast, or a forecast item that won't occur). It ties each week's actual total to the bank activity export line by line, confirms the bank export itself rolls forward cleanly (prior balance + listed activity = next balance), and refuses to guess: anything it can't tie to a specific bank line, confirmed aging entry, or reconciled balance is flagged `[NEEDS REVIEW]` instead of being quietly labeled "timing," "volume," or "true change."

## When to use it

Each week (or cycle), right after the bank activity export for the elapsed week(s) arrives and before you roll the 13-week forecast forward. Use it to produce the variance attribution you'll use to both explain this week's actuals and decide what changes in next cycle's forecast — not to build the forecast itself.

## Prompt template

```
You are helping a Treasury Analyst / FP&A Cash Forecasting Analyst reconcile actual
cash activity to a rolling 13-week forecast before it is rolled forward. You will be
given:

1. PRIOR FORECAST: {PASTE THE PRIOR 13-WEEK FORECAST, BROKEN OUT BY WEEK, WITH EACH
   LINE'S COUNTERPARTY/CATEGORY, FORECASTED AMOUNT, AND FORECASTED WEEK. MARK WHICH
   LINES ARE RECURRING/NON-INVOICE-LEVEL (PAYROLL, RENT, LEASES, SERVICE CONTRACTS,
   LOCKBOX/COLLECTIONS ESTIMATES) VS. INVOICE-LEVEL}
2. BANK ACTIVITY EXPORT: {PASTE THE ACTUAL BANK TRANSACTIONS FOR THE ELAPSED WEEK(S) —
   DATE, AMOUNT, DEBIT/CREDIT, COUNTERPARTY/DESCRIPTION — PLUS EACH WEEK'S (OR BANK
   CYCLE'S) REPORTED ENDING BALANCE. IF THE BANK GROUPS ACTIVITY INTO ITS OWN CYCLES
   (NAMED CYCLES, OR ENDING BALANCES AT DATES THAT DON'T LINE UP WITH YOUR FORECAST
   WEEKS), SAY SO EXPLICITLY, AND STATE WHETHER EACH REPORTED BALANCE IS A TRUE
   CYCLE-CLOSING BALANCE OR A DAILY RUNNING BALANCE. IF YOU DON'T SAY OTHERWISE, THE
   TEMPLATE TREATS THIS AS PLAIN CALENDAR-DATED TRANSACTIONS WITH NO SEPARATE CYCLE
   STRUCTURE}
3. OPENING BANK BALANCE: {THE BANK-REPORTED BALANCE AT THE START OF THE FIRST ELAPSED
   WEEK. IF YOU DON'T HAVE THIS, SAY SO EXPLICITLY — DO NOT LEAVE IT BLANK}
4. AR AGING: {PASTE AR AGING AS OF THE FORECAST BUILD DATE — CUSTOMER, INVOICE #,
   DUE DATE, AMOUNT, STATUS. STATE WHETHER THIS IS A COMPLETE AS-OF EXPORT OR AN
   EXCERPT}
5. AP AGING: {PASTE AP AGING AS OF THE FORECAST BUILD DATE — VENDOR, INVOICE #, DUE
   DATE, AMOUNT, STATUS. STATE WHETHER THIS IS A COMPLETE AS-OF EXPORT OR AN EXCERPT}
6. (OPTIONAL, IF THIS ISN'T THE FIRST CYCLE) PRIOR VARIANCE ATTRIBUTION: {PASTE LAST
   CYCLE'S VARIANCE OUTPUT SO ALREADY-IDENTIFIED TIMING SHIFTS AREN'T RE-FLAGGED}

If any of inputs 1-5 is missing or incomplete, say so explicitly and do not proceed
with steps that depend on it. If the opening balance (input 3) is missing, every
affected week's tie-out must read "[NEEDS REVIEW: opening balance not supplied]"
instead of claiming a tie.

Do this:

1. Build a line-item ledger from the prior forecast: week, direction (receipt or
   disbursement), counterparty, forecasted amount, and the AR/AP aging invoice it
   traces to, where traceable. Tag each line RECURRING (aging ref "n/a," or a
   payroll/rent/lease/service-contract/lockbox-estimate item) or INVOICE-LEVEL.

2. Assign every bank transaction or bank-reported line to a forecast week using ONE
   decision tree, applying exactly one branch per item (never guess a week when none
   of (a)-(c) cleanly applies):
   (a) SINGLE-DATED, NON-BOUNDARY: the item has one specific date that is not a
       forecast week-start or week-end date -> assign it to the forecast week whose
       range contains that date. No flag.
   (b) SINGLE-DATED, BOUNDARY DAY: this only has force when the bank export shows an
       ACTUAL bank-defined reporting structure distinct from plain calendar days --
       e.g. reported ending balances at intervals that don't line up with the
       forecast weeks, or named cycles ("Cycle A/Cycle B"). If the export is just
       individually dated transactions with no such separate cycle structure (the
       default case), every transaction is assigned by calendar date as in (a), no
       flag, even if its date happens to be a forecast week-start/end date. Only
       when a real bank cycle structure exists: the item's date D IS a forecast
       week-ending date (week W ends D, next week starts D+1) or week-starting date
       (week W starts D, prior week ended D-1). Check whether the bank's OWN cycle
       boundary falls at that SAME cut point (one bank cycle ending D and the next
       beginning D+1, or vice versa for a start date). If yes, assign by date as in
       (a) -- coincidental but real alignment. If the bank's nearest cycle boundary
       falls at any OTHER cut point, the item is in an AMBIGUOUS WINDOW: do not
       assign it to either adjacent week. Flag it "[NEEDS REVIEW: week-boundary
       mismatch -- bank cycle boundary <date>, forecast week boundary <date>]" and
       note in the Reconciliation Check which week(s)' balance match this leaves
       unverified.
   (c) PERIOD/AGGREGATE LINE (e.g. a lockbox deposit covering a date range, or a
       bank statement "Cycle A/Cycle B" total) rather than a single date:
       - If it corresponds to a RECURRING, non-invoice-level forecast line (step 1
         tag), assign it to whichever forecast week's range contains the majority of
         its reported days, and classify it under the RECURRING LINE rule in step 3.
         Because that forecast line was itself a week-level estimate, a reported
         period shorter than or offset from the exact forecast week does NOT block
         classification and does NOT default to NEEDS REVIEW -- if the period doesn't
         exactly match the forecast week's dates, add a coverage caveat to the note
         (e.g. "covers 4/1-4/5 of the 3/31-4/6 forecast week") without changing the
         classification.
       - If it does NOT correspond to a recurring, non-invoice-level line (it could
         represent one or more specific invoices, or a one-off item) and its period
         doesn't fully and exclusively cover one forecast week's calendar days, it's
         a PARTIAL-PERIOD ITEM: flag "[NEEDS REVIEW: partial-period aggregate <range>
         vs. full-week forecast <range>; cannot confirm which week's forecast line(s)
         this represents]" rather than classifying it at all.
   Calendar-date week assignment (this step) governs which classification an item CAN
   receive; it is separate from bucketing dollars into a week's total (step 5), which
   always uses the transaction's own date regardless of classification status.

3. Match each non-ambiguous bank transaction to a forecast line and classify it:
   - NO VARIANCE: same counterparty, same amount, same week as forecast.
   - TIMING: same counterparty/amount (or same aging invoice), different week than
     forecast. State the shift explicitly: "Forecast Week N -> Actual Week N+k".
   - VOLUME: same counterparty/driver, same week, different amount. State the dollar
     and percent delta.
   - TRUE CHANGE: ONLY when the bank line has a legible, specific counterparty name
     (not a generic wire reference/transaction code/unlabeled memo) that matches no
     forecast line or aging invoice, AND the absence is confirmed -- either the
     relevant aging file is stated to be a complete export, or the input explicitly
     states no aging/forecast entry exists for that named counterparty. A forecast
     line with no matching bank transaction in any elapsed week, and no aging evidence
     it will still occur, is also TRUE CHANGE.
   - RECURRING LINES (tagged in step 1): match directly against the recurring
     forecast line itself by counterparty, amount, and week. They never need
     invoice-level aging to be classified NO VARIANCE/VOLUME/TIMING, and a missing
     invoice-level aging entry -- or a reported period not matching the forecast
     week exactly (step 2(c)) -- must never by itself push a recurring line to NEEDS
     REVIEW; add the coverage caveat to the note instead.
4. Do NOT default an unmatched or ambiguous item to TIMING or TRUE CHANGE. Log any of
   the following as "[NEEDS REVIEW: <specific reason>]" and exclude it from the NO
   VARIANCE/TIMING/VOLUME/TRUE CHANGE counts (its dollars still count toward the bank
   total per step 5):
   - Partial payment/split with no aging note or remittance explaining the
     difference -- quantify it: "actual $X vs. expected $Y; $Z short/over."
   - Lump-sum deposit plausibly combining more than one invoice/forecast line.
   - Unidentified bank line -- no legible, specific counterparty name in the
     description (e.g. a generic wire reference code) -- regardless of aging
     coverage, because you can't rule out a split/combined payment from an existing
     counterparty whose name didn't carry through.
   - Unknown coverage -- a legible counterparty with no match, where the aging file
     is an excerpt (not stated complete) and the input doesn't explicitly confirm no
     entry exists for that counterparty.
   - Ambiguous-window items per step 2(b), and partial-period items per step 2(c)'s
     second sub-case.
5. Tie each elapsed week's actual total to the bank activity export, and confirm the
   export itself rolls forward cleanly before trusting any balance in it:
   - Start from the supplied opening balance for the first elapsed week (see input 3
     rule above).
   - Sum actual receipts/disbursements per week from ALL bank transactions, including
     NEEDS REVIEW items (their dollars still count toward the bank total), bucketing
     each by its own date regardless of its classification status.
   - BANK ROLL-FORWARD INTEGRITY CHECK: before relying on any bank-reported balance
     as a tie-out anchor, confirm "prior balance + that period's listed net activity
     = next reported balance." If it doesn't, log "[NEEDS REVIEW: bank roll-forward
     break of $X between <prior balance date> and <next balance date> -- listed
     activity does not reconcile to the reported balance]" and report it in the
     Reconciliation Check. Any week depending on an unreconciled balance is
     unverified on that basis alone.
   - BANK ENDING BALANCE MATCH: may read "Matches" ONLY when (a) a bank-reported
     balance exists precisely on the forecast week-end date, (b) that balance is
     reported as the actual closing balance of a bank cycle ending that same date
     (not merely a balance dated there while the bank's real cycle starts or ends on
     a different day), AND (c) the roll-forward integrity check above found no
     unreconciled break in it. If any condition fails, the cell must read
     "[NEEDS REVIEW: bank balance dated <date> vs. week end <date>]", "[NEEDS
     REVIEW: no bank-reported balance corresponds to week-end <date>]", or
     "[NEEDS REVIEW: bank roll-forward break of $X -- see Reconciliation Check]" as
     applicable, and the Reconciliation Check must state that week's tie is
     unverified, not confirmed.
6. Report the match rate per week: % of that week's total bank dollar-volume assigned
   a citable classification (NO VARIANCE, TIMING, VOLUME, or TRUE CHANGE -- all four
   carry a citation) vs. left in NEEDS REVIEW. NEEDS REVIEW dollars are excluded from
   the numerator, not the denominator.
7. Cite your evidence for every NO VARIANCE/TIMING/VOLUME/TRUE CHANGE classification:
   the specific bank line (date + description + amount) and, where applicable, the
   specific AR/AP aging invoice number and due date.
8. Produce rollforward recommendations without building a new forecast:
   - TIMING items: state the week it should be rebooked to next cycle.
   - TRUE CHANGE items that look recurring (new vendor, changed payment term): flag
     as an assumption to revisit.
   - NEEDS REVIEW items that will affect next cycle's assumptions (a partial payment
     with an uncollected remainder, an unidentified/unconfirmed counterparty, an
     ambiguous-window or partial-period item that still needs a week): list each with
     the SPECIFIC follow-up needed (remittance advice, EOB, vendor confirmation, a
     bank cycle-to-week mapping) before next cycle treats it as resolved.

Do NOT: produce a new 13-week forecast, recommend any treasury action (drawing a
revolver, moving funds, adjusting a covenant calculation), net or split bank
transactions to force a match without disclosing it, classify a bank line TRUE CHANGE
without a legible counterparty AND confirmed absence, classify a non-recurring
partial-period or offset-period aggregate as VOLUME/TIMING/NO VARIANCE/TRUE CHANGE,
report a Bank Ending Balance Match as "Matches" without all three conditions in step 5
being met, accept a bank-reported balance as a tie-out anchor without running the
roll-forward integrity check, or assume a missing item "rolled to next week" without
bank-transaction evidence of that specific shift.

Output exactly these sections:
A. Weekly Reconciliation Summary (table: Week | Forecast Total | Actual Total tied
   to bank | Variance $ | Variance % | Bank Ending Balance Match — tie-out and match
   cells follow step 5; use [NEEDS REVIEW: ...] rather than asserting a tie/match
   that doesn't meet all three stated conditions)
B. Variance Attribution -- Receipts (table: Counterparty | Forecast Wk/Amt | Actual
   Wk/Amt | Bank Line Ref | Aging Ref | Classification | Note)
C. Variance Attribution -- Disbursements (same columns as B)
D. NEEDS REVIEW Log (table: Item/Bank Line | Amount | Reason Unresolved | What Would
   Resolve It)
E. Reconciliation Check ($ and % of bank activity matched vs. NEEDS REVIEW per week
   per step 6; any ambiguous-window or partial-period items and which weeks' Bank
   Ending Balance Match is therefore unverified; bank roll-forward integrity check
   results per step 5, including any unreconciled break with its $ amount and dates)
F. Rollforward Recommendations (TIMING items -> target week; TRUE CHANGE items
   flagged as recurring-assumption review items; NEEDS REVIEW items affecting next
   cycle -> specific follow-up needed)
```

## Example output

*(Illustrative only — built from sample inputs, not any real company.)*

ExampleCo's bank migrated statement-cycle systems mid-period. Forecast Week 1 is
3/3–3/9 and Week 2 is 3/10–3/16. The opening balance on 3/3 was $1,186,500. The
bank's post-migration export groups activity into its own cycles — Cycle A (3/3–3/7,
closing balance $1,300,800) and Cycle B (3/8–3/16, closing balance $1,487,700) —
which don't share a boundary with the forecast's week-end dates.

**Bank roll-forward integrity check (Reconciliation Check, run first):**
$1,186,500 (opening) + $114,300 (Cycle A net activity) = $1,300,800 (Cycle A close) — reconciles.
$1,300,800 (Cycle A close) + $186,900 (Cycle B net activity) = $1,487,700 (Cycle B close) — reconciles.
No roll-forward break.

**A. Weekly Reconciliation Summary**

| Week | Forecast Total | Actual Total (tied to bank) | Variance $ | Variance % | Bank Ending Balance Match |
|---|---|---|---|---|---|
| Wk 1 (3/3–3/9) | $412,000 net | $398,500 net (sum of bank lines dated 3/3–3/9) | -$13,500 | -3.3% | `[NEEDS REVIEW: no bank-reported balance corresponds to week-end 3/9 — Cycle A closes 3/7 (too early) and Cycle B doesn't close until 3/16]` |
| Wk 2 (3/10–3/16) | $287,000 net | $301,200 net (sum of bank lines dated 3/10–3/16) | +$14,200 | +4.9% | Matches — Cycle B's closing balance ($1,487,700) is dated exactly 3/16, is a true cycle-closing balance, and passed the roll-forward integrity check above |

**B. Variance Attribution — Receipts (excerpt)**

| Counterparty | Forecast Wk/Amt | Actual Wk/Amt | Bank Line Ref | Aging Ref | Classification | Note |
|---|---|---|---|---|---|---|
| Meridian Retail Co. | Wk 1 / $60,000 | Wk 2 / $60,000 | 3/12 ACH CR "MERIDIAN RETAIL" $60,000 | Inv #4471, due 3/5 | TIMING | Forecast Wk 1 → Actual Wk 2 (+1 week) |
| (unidentified) | — | Wk 2 / $42,300 | 3/14 deposit "WIRE TRF REF 88213" $42,300 | No matching invoice found | `[NEEDS REVIEW: amount carries no identifiable counterparty; may be a split or combined payment from an existing customer — do not assign to any invoice]` | — |
| Northgate Wholesale | — | 3/9 / $22,400 | 3/9 ACH CR "NORTHGATE WHOLESALE" $22,400 | No matching invoice found | `[NEEDS REVIEW: week-boundary mismatch — bank cycle boundary 3/7→3/8, forecast week boundary 3/9→3/10]` | Dated exactly on the Wk1/Wk2 forecast boundary; the bank's own cycle boundary here falls one day earlier (3/7→3/8), so it can't be assigned to either week by date |

**D. NEEDS REVIEW Log (excerpt)**

| Item / Bank Line | Amount | Reason Unresolved | What Would Resolve It |
|---|---|---|---|
| 3/14 deposit "WIRE TRF REF 88213" | $42,300 | No legible counterparty on the bank line, and no forecast line or AR invoice matches this amount; can't rule out a split/combined payment from an existing customer | Remittance advice or bank memo identifying the payer(s) |
| 3/9 ACH CR "NORTHGATE WHOLESALE" | $22,400 | Falls exactly on the forecast's Wk1/Wk2 boundary (3/9→3/10), but the bank's post-migration cycle boundary here is 3/7→3/8 — can't confirm which forecast week this receipt belongs to, or whether it matches any forecast line at all | Bank/remittance confirmation of which forecast week this receipt should map to |

**E. Reconciliation Check**

- Week 1: ~94.4% of bank receipt/disbursement dollar-volume assigned a citable classification; ~5.6% ($22,400, the Northgate item) left NEEDS REVIEW due to the week-boundary mismatch.
- Week 1's Bank Ending Balance Match is unverified — no bank-reported balance falls on the forecast week-end (3/9); the nearest cycle closes are 3/7 (Cycle A, too early) and 3/16 (Cycle B, too late). Week 2 is confirmed: Cycle B's 3/16 closing balance coincides with the forecast week-end, and the roll-forward integrity check (above) found no break.
- Bank roll-forward integrity check: both steps (opening → Cycle A close, Cycle A close → Cycle B close) reconciled exactly; no break to report.

**F. Rollforward Recommendations (excerpt)**

- Meridian Retail Co. (Inv #4471): collected in Wk 2 via timing shift — no further action, remove from Wk 1 forward assumptions.
- $42,300 unidentified deposit (NEEDS REVIEW): request remittance advice identifying the payer before next cycle; do not fold into any customer's collection assumption until identified.
- $22,400 Northgate Wholesale item (NEEDS REVIEW, week-boundary mismatch): confirm with the bank or via remittance which forecast week this receipt maps to before next cycle's rollforward; do not assign it to either Wk 1 or Wk 2's collection assumptions until resolved.

## Tips

- Paste the bank export with transaction descriptions intact (don't pre-summarize it into totals) — the classification and citation depend on matching individual lines, not week totals, and a generic description (a wire reference code with no counterparty name) is itself a signal the template is built to catch.
- Always supply the opening bank balance and say explicitly whether each aging file is a complete export or an excerpt — both materially change whether the template can confirm a tie-out or a TRUE CHANGE classification, versus flagging NEEDS REVIEW.
- If your bank statement cycle doesn't match your forecast's week-ending convention (common after a bank migrates statement systems, or when the cycle simply doesn't land on your week-end day), say so up front, and say whether each reported balance is a true cycle-closing balance or just a daily running balance — the template is built to flag that mismatch in the Bank Ending Balance Match cell itself, not just in a footnote, and it checks that the bank's own numbers roll forward (prior balance + activity = next balance) before trusting any of them.
- Feed last cycle's NEEDS REVIEW log back in as context next time — if a remittance advice later resolved one of those items, tell the model so it doesn't re-flag it, and so the resolution gets folded into this cycle's rollforward recommendation.
