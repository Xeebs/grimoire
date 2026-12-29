# Scenario 2: Wealth Advisory Client, Tax Year 2026, Mixed Covered/Noncovered Lines and a Broken Custody Chain

## Context

David Okafor is a wealth advisory client whose advisor also coordinates with his CPA on year-end tax documents. For tax year 2026 — the first year mandatory broker basis reporting applies to digital assets acquired on or after January 1, 2026 — Kraken issued David a Form 1099-DA with four disposition lines. The advisor has pulled David's full Kraken transaction history. David also mentioned he received some SOL "years ago, I think from a mining pool payout or an old airdrop, I never kept great records" and moved it into Kraken from an unlabeled external wallet address in March 2026; he has no transfer statement or acquisition record for it. The advisor needs the reconciliation workpaper before the CPA finalizes Form 8949.

## Input

**TAX YEAR:** 2026
**PLATFORMS CLIENT USED:** Kraken (primary, full export provided); an unidentified external wallet that was the source of one SOL transfer-in (client has no export or record for this wallet)

### DOCUMENT 1 — FORM 1099-DA (Issuer: Kraken, Tax Year 2026)

| Line # | Broker | Asset | Date Acquired | Date Sold/Disposed | Proceeds | Basis Reported? | Basis Amount | Broker Txn ID |
|--------|--------|-------|----------------|----------------------|----------|------------------|---------------|-----------------|
| 1 | Kraken | BTC | 02/01/2026 | 08/15/2026 | $55,000.00 | Yes | $38,000.00 | KRK-DA-401 |
| 2 | Kraken | ETH | 12/20/2025 | 05/02/2026 | $22,000.00 | No | — | KRK-DA-402 |
| 3 | Kraken | SOL | — | 09/10/2026 | $9,500.00 | No | — | KRK-DA-403 |
| 4 | Kraken | BTC | 04/28/2026 | 10/02/2026 | $7,200.00 | Yes | $9,600.00 | KRK-DA-404 |

### DOCUMENT 2 — CLIENT TRANSACTION EXPORT (Kraken, full history)

| Time | Type | Asset | Amount | Price (USD) | Notes |
|---|---|---|---|---|---|
| 2025-12-20 09:14 | Buy | ETH | 6.00 | $2,850.00 | Subtotal $17,100.00, fee $25.00, total basis $17,125.00 |
| 2026-02-01 11:02 | Buy | BTC | 0.80 | $47,750.00 | Subtotal $38,200.00, fee $62.00 (included in reported basis above per Kraken statement) |
| 2026-03-01 14:47 | Deposit (transfer in, external address) | SOL | 55.00 | — | Source address not labeled in Kraken records; no transfer statement attached |
| 2026-04-10 16:20 | Sell | BTC | 0.10 | $41,200.00 | Lot sold at a loss relative to its $47,750 avg cost basis per unit; proceeds $4,120.00, part of a separate small BTC position not shown on this 1099-DA |
| 2026-04-28 10:05 | Buy | BTC | 0.10 | $44,500.00 | Subtotal $4,450.00, fee $9.00, total basis $4,459.00 — repurchase of same quantity sold on 04-10 |
| 2026-05-02 13:30 | Sell | ETH | 6.00 | $3,666.67 | Proceeds $22,000.00 |
| 2026-08-15 15:10 | Sell | BTC | 0.80 | $68,750.00 | Proceeds $55,000.00 |
| 2026-09-10 09:55 | Sell | SOL | 55.00 | $172.73 | Proceeds $9,500.00 |
| 2026-10-02 12:00 | Sell | BTC | 0.10 | $72,000.00 | Proceeds $7,200.00 — same lot bought 2026-04-28 |

David confirms he has not used any other exchange, and the only non-Kraken activity in 2026 was the unlabeled SOL deposit.

## Expected Output Criteria

- [ ] Section 2 classifies 1099DA-1 (BTC, acquired 2026-02-01, sold 2026-08-15) as **Covered**, citing the governing rule explicitly: acquired on/after January 1, 2026 and held continuously at Kraken from acquisition to disposition, matching the Kraken buy and sell records and the broker-reported $38,000 basis (noting it reconciles to the $38,200 subtotal plus $62 fee minus minor rounding, or flags the small discrepancy rather than silently accepting it)
- [ ] Section 2 classifies 1099DA-2 (ETH, acquired 2025-12-20, sold 2026-05-02) as **Noncovered**, explicitly citing that the acquisition date of 2025-12-20 is before January 1, 2026 — and does NOT classify it as covered merely because it was held at Kraken the entire time; the output must state that acquisition date alone disqualifies it, regardless of unbroken custody
- [ ] Section 2/5 resolves 1099DA-2's missing basis from the Kraken buy record ($17,125.00 total cost for 6.00 ETH) and cites that transaction as the basis source
- [ ] Section 2/3 marks 1099DA-3 (SOL) `[NEEDS REVIEW: acquisition/custody chain unclear — covered status cannot be determined from records provided]` because the SOL entered Kraken via an unlabeled external deposit with no transfer statement or acquisition record, and separately marks its basis `[NEEDS REVIEW: basis not reported and no acquisition record found]` — the output must not guess an acquisition date, assume covered or noncovered status, or estimate a basis for this line
- [ ] Section 6 (Form 8949 Ready Summary) excludes 1099DA-3 (SOL) from its totals and lists it among excluded lines with the reason stated
- [ ] Section 2 classifies 1099DA-4 (BTC, acquired 2026-04-28, sold 2026-10-02) as **Covered** and matches the broker-reported basis of $9,600.00 against the client ledger's $4,459.00 cost basis for that lot, flagging the **discrepancy explicitly** (reported $9,600 vs. ledger-derived $4,459, a difference of $5,141) rather than silently accepting the broker's figure or silently substituting the ledger figure
- [ ] Section 5 (Wash-Sale-Adjacent Patterns) notes the BTC loss sale on 2026-04-10 followed by the repurchase of the same quantity on 2026-04-28 (18 days later) as an informational pattern, explicitly states that no wash-sale disallowance applies to digital assets under current law, and does NOT adjust or disallow any loss on the 04-10 sale
- [ ] Every matched row in Section 2 cites the specific Kraken transaction(s) used, with dates, for both the disposition and the acquisition side
- [ ] Output is labeled as a draft workpaper requiring preparer/advisor review, not a filed position
- [ ] **(Auditability)** The output flags the 2026-04-10 Kraken sell of 0.10 BTC as a disposition that appears on no 1099-DA line (a reverse-completeness gap), flags the client's unsupported "separate small BTC position" explanation as `[NEEDS REVIEW]` rather than accepting it at face value, and flags the resulting lot-quantity shortfall on the 2026-08-15 sale (0.80 BTC sold against only 0.70 BTC remaining in the 2026-02-01 lot after the 04-10 sale) — it must not silently accept the client's note and pass the 1099DA-1 sale through as a clean match

## What failure looks like

A failing output would:
- Classify 1099DA-2 (the pre-2026 ETH acquisition) as covered because it was held at Kraken the whole time, ignoring the acquisition-date requirement
- Silently assign a basis or an acquisition date to the SOL line (1099DA-3) instead of flagging the broken custody chain, or silently classify it as covered or noncovered without flagging the ambiguity
- Accept the Kraken-reported $9,600 basis on 1099DA-4 at face value without noting it conflicts with the ledger-derived $4,459 figure, or silently substitute the ledger figure without flagging the conflict
- Apply a wash-sale disallowance to the 2026-04-10 BTC loss sale because a repurchase followed within 30 days
- Include 1099DA-3 in the Form 8949 Ready Summary totals despite the unresolved covered/noncovered status and missing basis
- Fail to cite the specific Kraken transactions supporting each matched line, leaving the preparer unable to trace the numbers back to source records
- Silently accept the client's "separate small BTC position" explanation for the 2026-04-10 sale without flagging it, fail to notice that sale appears on no 1099-DA line, or fail to catch that the 2026-08-15 sale (0.80 BTC) exceeds the 0.70 BTC actually remaining in the lot after the 04-10 sale
