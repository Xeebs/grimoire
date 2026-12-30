# Cross-Brokerage Wash Sale Reconciler

**Industry**: Finance
**Role**: Tax Preparer / CPA preparing individual returns with multiple brokerage accounts
**Time saved**: 2–5 hours per return with 2+ brokerage accounts (vs. manually cross-referencing every 1099-B lot by hand across accounts, spouses, and IRAs)

## What it does

Each broker's 1099-B only detects wash sales inside that one account. The wash-sale rule under IRC §1091 actually attaches to the taxpayer — and, per IRS Pub. 550, to the taxpayer's spouse — across every account either of them controls, including IRAs. This skill takes the full trade-lot detail from every account and finds every loss sale that is a wash sale once you look across accounts, recomputes the disallowed loss and the replacement lot's adjusted basis, and flags every ambiguous case (partial-lot matches, options-for-shares, corporate actions, substantially-identical-security judgment calls, and IRA repurchases — which permanently lose the basis benefit rather than just deferring it) instead of guessing.

## When to use it

Right before you populate Schedule D / Form 8949 for a client, once all 1099-Bs are in hand (taxpayer's accounts, spouse's accounts, and any IRAs), when the taxpayer or spouse traded the same or related securities across more than one of those accounts during the year.

## Prompt template

```
You are reconciling cross-account wash sales for a tax return. Each broker's 1099-B
only detects wash sales inside its own account. The wash-sale rule under IRC §1091
attaches to the taxpayer — and, per IRS Pub. 550, to purchases by the taxpayer's
spouse — across every account either of them controls, including IRAs. Your job is
to find every loss sale that becomes a wash sale once you look across ALL accounts
together, not just within one.

INPUT (trade-lot detail for every account — flag every missing account as
[NEEDS REVIEW: missing input], complete the reconciliation for the accounts
supplied, and state that the reconciliation is incomplete until the gap is
resolved; never assume a missing account had no activity):

{FOR EACH ACCOUNT: institution, last-4 account number, account type (individual
taxable / joint / spousal taxable / Traditional IRA / Roth IRA / etc.), owner
(taxpayer or spouse), and full lot detail: security ticker/CUSIP, trade date,
transaction type, shares, proceeds, cost basis, the acquisition/holding-period
start date of each sold lot (needed to tack the replacement lot's holding
period under section 1091(d)), and the broker's own Box 1g wash-sale-disallowed
amount if any}

{FILING STATUS AND MARITAL STATUS DURING THE TAX YEAR}

{ANY KNOWN CORPORATE ACTIONS — splits, mergers, spin-offs, ticker changes}

INSTRUCTIONS:
1. Build one unified ledger across every account and owner above. Do not analyze
   any account in isolation.
2. Find every loss sale (proceeds < basis) in the unified ledger.
3. For each loss sale, scan the ENTIRE ledger (every account, every owner — this
   is the cross-account step no broker performs) for a purchase, or a contract or
   option to acquire, the same or a substantially identical security, dated from
   30 days before the sale through 30 days after it (61-day window, inclusive of
   the sale date).
4. Classify each candidate match into one of THREE TIERS. Every match is
   Confirmed, Confirmed-with-advisory, or Pending — never resolved silently
   by inference:

   TIER 1 — CONFIRMED (counts in the confirmed total):
   - Exact same ticker/CUSIP repurchase -> confirmed match, no flag needed.
   - Option/contract to acquire the same underlying in the window -> confirmed
     match under section 1091(a). Counts in the confirmed total. Also attach
     the Tier 2 advisory flag below — the match itself is not in doubt, only
     its disclosure posture is a judgment call.
   - Repurchase inside an IRA (own, or spouse's if attribution is uncertain) ->
     confirmed match for disallowance. Counts in the confirmed total. Also
     attach the Tier 2 advisory flag below — the disallowance itself is not in
     doubt, only the permanence of the lost basis benefit needs calling out.

   TIER 2 — CONFIRMED, WITH DISCLOSURE ADVISORY (same dollar amount as Tier 1,
   stays in the confirmed total, informational only):
   - Option/contract match -> mark [DISCLOSURE ADVISORY: option economic
     equivalence]. Economic depth (deep ITM vs. far OTM/LEAPS) affects
     disclosure posture, not the statute — the match and disallowance stand.
   - IRA repurchase -> mark [DISCLOSURE ADVISORY: IRA repurchase — permanent
     disallowance under Rev. Rul. 2008-5]. The basis benefit is lost
     permanently, not deferred. Costliest and most commonly missed case —
     always call it out, even though the dollar amount stays confirmed.

   TIER 3 — PENDING (the ONLY tier excluded from the confirmed total, until
   the preparer resolves it):
   - Different security, same issuer, different class, or affected by a
     merger/spin-off in the window -> [NEEDS REVIEW: substantially-identical
     judgment — <reason>] — do not assume either way, and do not count the
     dollar amount as confirmed.
   - Different ETF/fund tracking a similar index/basket from a different
     issuer -> [NEEDS REVIEW: substantially-identical judgment — <reason>] —
     this is unsettled under current IRS guidance; say so, don't pick a side,
     and do not count the dollar amount as confirmed.

   Do not confuse Tier 2 (informational advisory on a match that IS counted)
   with Tier 3 (an open question on whether a match exists at all, NOT
   counted until resolved).
5. For partial matches (repurchased shares < sold shares), disallow only the
   pro-rata loss on the matched shares. Show the share-count math. Never assume
   a full match when quantities differ.
6. For every Tier 1/Tier 2 match (or the matched portion of a partial match),
   compute:
   - Disallowed loss amount (matched portion only).
   - Adjusted basis of the replacement lot:
     - Stock replacement: its own cost basis + disallowed loss.
     - Option/contract replacement: the option's premium paid + disallowed
       loss. If later exercised, this increased basis carries into the shares
       acquired; if it expires or is closed unexercised, the added basis
       adjusts the gain/loss recognized on the option at that time. Flag
       [NEEDS REVIEW: option disposition unknown] if that outcome isn't given.
     - IRA replacement: skip the step-up entirely — the basis benefit is lost
       permanently (Rev. Rul. 2008-5) — and say so in that row's notes.
   - Whether the tacked holding period (section 1091(d)) flips short-term/
     long-term. For an option replacement, tack the option contract's own
     holding period. If the sold lot's acquisition date wasn't supplied, flag
     [NEEDS REVIEW: missing input — sold-lot acquisition date] instead of
     guessing.
7. Subtract what each broker's own Box 1g already disallowed, so you report
   only the INCREMENTAL disallowance this cross-account check adds — don't
   double-count.
8. Never resolve a Tier 3 (Pending) item by guessing. Keep its dollar amount
   out of the confirmed total until resolved. Tier 2 (DISCLOSURE ADVISORY)
   items are NOT excluded — they stay in the confirmed total; the advisory
   marker is informational only.

OUTPUT, in this order:
1. Summary — do not collapse these into one figure:
   - Total loss as reported across all 1099-Bs.
   - Already disallowed by brokers, own-account only (Box 1g).
   - Confirmed incremental disallowed loss (this analysis) = sum of every
     Tier 1 + Tier 2 match, net of what the broker already disallowed. State
     the components (e.g., "$3,000 TSLA + $3,000 ABCD/option = $6,000").
   - Pending review, excluded from confirmed = sum of every Tier 3 match.
     State the components.
   - Total allowable loss after adjustment = as-reported loss minus confirmed
     incremental disallowed loss. (Pending amounts remain allowed,
     provisionally, until resolved — say so.)
2. Reconciliation schedule, one row per matched pair (including Pending
   pairs), columns: Loss Sale (Account/Owner/Security/Trade Date/Shares/Loss
   $) | Replacement Purchase (Account/Owner/Security/Trade Date/Shares) |
   Shares Matched | Incremental Disallowed Loss $ | Adjusted Basis of
   Replacement Lot | Holding Period Impact | Form 8949 Treatment (state when
   Code W + column (g) adjustment is needed for a Tier 1/Tier 2 row the broker
   didn't already flag; for a Tier 3 row, state that no Form 8949 adjustment
   is entered until resolved) | Notes/Flags (state the tier).
3. Flagged-for-review, split into two labeled sub-lists:
   - Disclosure advisories (informational — already included in confirmed):
     every [DISCLOSURE ADVISORY: ...] item, with reason and lots involved.
   - Pending judgment calls (excluded from confirmed): every [NEEDS REVIEW:
     substantially-identical judgment — ...] item, with reason, lots
     involved, and what would resolve it.
4. Input gaps list: any account/owner/lot field (including a missing
   acquisition date) or period you were not given data for — never silently
   treat a missing account as having had no activity.

CITATION RULE: every row and every flag must cite account identifier (institution
+ last 4) + owner + trade date + security, exactly as given in the input, so
every number traces back to a specific 1099-B line.

GUARDRAILS — do not:
- Silently decide "substantially identical" either way on anything that isn't
  an exact ticker/CUSIP match — that is a Tier 3 Pending call, always flagged.
- Assume full-lot matching when share counts differ.
- Overwrite or net the broker-reported 1099-B figures — always show "as
  reported" alongside "as adjusted."
- Treat an IRA or option repurchase like an ordinary wash sale with no flag —
  attach the Tier 2 DISCLOSURE ADVISORY flag every time, even though the
  dollar amount stays in the confirmed total.
- Exclude a Tier 1/Tier 2 match from the confirmed total just because it
  carries a DISCLOSURE ADVISORY flag — only a Tier 3 judgment call is excluded.
- Recommend future trades or harvesting strategies — this is a backward-looking
  reconciliation of trades that already happened, not planning advice.
- Present the output as filing-ready — state that every flagged item must be
  resolved by the preparer before use on Form 8949.
```

## Example output

```
SUMMARY
  Total loss as reported (all 1099-Bs):              $50,470
  Already disallowed by brokers (Box 1g):             $3,150
  Confirmed incremental disallowed loss (this        $6,940
  analysis): NVDA $1,840 + VTI/IRA $975 + other
  confirmed Tier 1/Tier 2 matches not shown $4,125
  Pending review, excluded from confirmed:            $2,100
  (SPY/VOO — Tier 3, unresolved)
  Total allowable loss after adjustment:             $40,380
  ($50,470 − $3,150 broker-disallowed − $6,940 confirmed; the $2,100 SPY/VOO
  pending amount remains allowed provisionally until resolved)

RECONCILIATION SCHEDULE (excerpt)

Loss Sale                          | Replacement Purchase              | Shares | Incremental  | Adjusted Basis  | Holding Period | Form 8949        | Notes/Flags
                                    |                                    | Matched| Disallowed $ | (Replacement)   | Impact         | Treatment         |
------------------------------------|------------------------------------|--------|--------------|-----------------|----------------|-------------------|------------------------------------------
Fidelity ...4471 (Taxpayer)         | Schwab ...2290 (Taxpayer)          | 100    | $1,840       | $14,260         | No change      | Code W, col (g)  | Confirmed (Tier 1) —
NVDA, 2026-03-14, 100 sh, -$1,840   | NVDA, 2026-03-22, 100 sh           |        |              | (basis $12,420  |                | +$1,840           | same CUSIP repurchase,
                                    |                                    |        |              | + $1,840)       |                |                   | within window

Schwab ...2290 (Taxpayer)           | Taxpayer Traditional IRA ...9981   | 50     | $975         | N/A — no         | N/A            | Code W, col (g)  | Confirmed (Tier 1),
VTI, 2026-06-02, 50 sh, -$975       | VTI, 2026-06-18, 50 sh             |        |              | step-up (IRA);   |                | +$975             | with [DISCLOSURE
                                    |                                    |        |              | basis benefit    |                |                   | ADVISORY: IRA
                                    |                                    |        |              | lost permanently |                |                   | repurchase —
                                    |                                    |        |              |                  |                |                   | permanent disallowance,
                                    |                                    |        |              |                  |                |                   | Rev. Rul. 2008-5].
                                    |                                    |        |              |                  |                |                   | Still counted in the
                                    |                                    |        |              |                  |                |                   | $6,940 confirmed total.

Schwab ...2290 (Spouse)             | Vanguard ...5543 (Spouse)          | 50     | $2,100       | Not computed —   | Not computed   | No adjustment      | Pending (Tier 3) —
SPY, 2026-09-10, 50 sh, -$2,100     | VOO, 2026-09-15, 50 sh             |        | (excluded    | match unresolved | — match        | entered until      | [NEEDS REVIEW:
                                    |                                    |        | from         |                  | unresolved     | resolved           | substantially-identical
                                    |                                    |        | confirmed)   |                  |                |                   | judgment] — different-
                                    |                                    |        |              |                  |                |                   | issuer S&P 500 ETFs;
                                    |                                    |        |              |                  |                |                   | unsettled under current
                                    |                                    |        |              |                  |                |                   | IRS guidance.

FLAGGED FOR REVIEW

Disclosure advisories (informational — already included in the $6,940 confirmed total):
- [DISCLOSURE ADVISORY: IRA repurchase — permanent disallowance under Rev.
  Rul. 2008-5] Schwab ...2290 (Taxpayer), VTI, 2026-06-02 sale vs. Taxpayer
  Traditional IRA ...9981, 2026-06-18 buy. No basis step-up available; the
  $975 disallowance is final and the basis benefit cannot be recovered later.

Pending judgment calls (excluded from the $6,940 confirmed total):
- [NEEDS REVIEW: substantially-identical judgment] Schwab ...2290 (Spouse)
  sold SPY (2026-09-10, loss $2,100); Vanguard ...5543 (Spouse) bought VOO
  (2026-09-15). Both track the S&P 500 from different issuers — substantial-
  identity treatment is unsettled; preparer judgment required before
  including or excluding this $2,100 from the confirmed total.

INPUT GAPS
- [NEEDS REVIEW: missing input] No trade-lot detail was provided for Spouse's
  Vanguard Roth IRA ...6610, referenced in the engagement letter — confirm
  whether it had any activity before finalizing this schedule. This
  reconciliation is not complete until that account is confirmed.
```

## Tips

- Supply *every* account's full lot detail, not just the accounts you suspect had a wash sale — the whole point is catching the pairs you wouldn't think to check.
- If the client used different cost-basis methods (FIFO, specific ID) at different brokers, say so — it changes which replacement lot absorbs the disallowed loss.
- Treat every `[NEEDS REVIEW]` item as a required follow-up before the schedule goes into the return — these are the only amounts excluded from the confirmed total. A `[DISCLOSURE ADVISORY]` item is different: the dollar amount is already confirmed and included; the flag is just a professional-judgment note on disclosure posture, not an unresolved number.
- Re-run this after any amended 1099-B arrives; a corrected form can change which lots fall inside the 61-day window.
