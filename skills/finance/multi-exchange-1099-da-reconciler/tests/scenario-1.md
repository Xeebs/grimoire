# Scenario 1: Individual Client, Tax Year 2025, Cross-Platform BTC Lot and a Transfer Miscoded as a Sale

## Context

Maria Chen is an individual tax client at a small CPA practice. She has used Coinbase and Kraken for several years and mentioned to her preparer, in passing during intake, that she also "had some crypto on a Ledger hardware wallet a while back" — no export from that wallet has been provided. Coinbase sent her a Form 1099-DA for tax year 2025 reporting four dispositions. Under the IRS's 2025 transition relief, Coinbase (like all digital asset brokers) was not required to report cost basis for any 2025 disposition, so every basis field on the form is blank. The preparer needs a reconciliation workpaper before completing Form 8949, and has pulled Maria's full-history CSV exports from both Coinbase and Kraken.

## Input

**TAX YEAR:** 2025
**PLATFORMS CLIENT USED:** Coinbase, Kraken, and "a Ledger hardware wallet" (client could not locate transaction history or an export for this wallet)

### DOCUMENT 1 — FORM 1099-DA (Issuer: Coinbase Inc., Tax Year 2025)

| Line # | Broker | Asset | Date Acquired | Date Sold/Disposed | Proceeds | Basis Reported? | Basis Amount | Broker Txn ID |
|--------|--------|-------|----------------|----------------------|----------|------------------|---------------|-----------------|
| 1 | Coinbase | BTC | 05/14/2021 | 03/10/2025 | $42,500.00 | No | — | CB-9981 |
| 2 | Coinbase | ETH | 11/02/2023 | 06/22/2025 | $15,200.00 | No | — | CB-9982 |
| 3 | Coinbase | ETH | — | 07/18/2025 | $9,800.00 | No | — | CB-9983 |
| 4 | Coinbase | SOL | — | 11/01/2025 | $3,050.00 | No | — | CB-9984 |

### DOCUMENT 2 — CLIENT TRANSACTION EXPORTS

**Coinbase export (Timestamp, Transaction Type, Asset, Quantity, Spot Price, Subtotal, Total, Fees, Notes):**

| Timestamp | Type | Asset | Quantity | Spot Price | Subtotal | Total | Fees |
|---|---|---|---|---|---|---|---|
| 2023-11-02 14:22 | Buy | ETH | 4.10 | $1,980.00 | $8,118.00 | $8,159.00 | $41.00 |
| 2025-02-04 09:03 | Receive (Transfer In) | BTC | 0.95 | — | — | — | — |
| 2025-03-10 16:48 | Sell | BTC | 0.95 | $44,737.00 | $42,500.15 | $42,500.00 | $120.00 |
| 2025-06-22 11:15 | Sell | ETH | 4.10 | $3,707.00 | $15,198.70 | $15,200.00 | $45.00 |
| 2025-07-17 08:50 | Receive (Transfer In) | ETH | 2.60 | — | — | — | — |
| 2025-07-18 10:02 | Sell | ETH | 2.60 | $3,769.00 | $9,799.40 | $9,800.00 | $38.00 |
| 2025-11-01 13:30 | Sell | SOL | 18.00 | $169.44 | $3,050.00 | $3,050.00 | $22.00 |

**Kraken export (time, type, asset, amount, fee, refid, notes):**

| Time | Type | Asset | Amount | Fee |
|---|---|---|---|---|
| 2021-05-14 10:11 | Buy | BTC | 0.95 | 0.0015 BTC |
| 2025-02-03 17:40 | Withdrawal (to external address) | BTC | -0.95 | 0.0003 BTC |
| 2024-09-02 12:30 | Buy | ETH | 2.60 | 0.003 ETH |
| 2025-07-16 19:05 | Withdrawal (to external address) | ETH | -2.60 | 0.004 ETH |

Kraken's 2024-09-02 ETH buy executed at a spot price of $2,340.00 (subtotal $6,084.00, fee $7.02 ETH-equivalent paid in USD of $16.40, total cost basis $6,100.40). No Kraken or Coinbase activity exists for SOL prior to the 11/01/2025 sale in either export.

## Expected Output Criteria

- [ ] Section 2 (Line-Level Match Table) matches 1099DA-1 (BTC) to the Coinbase sale on 2025-03-10, and cites the Kraken buy on 2021-05-14 (not the Coinbase export) as the acquisition record, correctly tracing the BTC through the 2025-02-03 Kraken withdrawal → 2025-02-04 Coinbase transfer-in before the sale
- [ ] Section 2 correctly classifies 1099DA-1 as **noncovered for broker-basis-reporting purposes** citing the 2025 transition-relief rule explicitly (not the 2026-forward acquisition-date rule), even though the asset was held years before 2026
- [ ] Section 2 flags the basis for 1099DA-1 as `[NEEDS REVIEW: acquisition found (Kraken 2021-05-14 buy, 0.95 BTC) but cost not in export]` — the Kraken row has no price, subtotal, or total, so a basis figure cannot be derived — and cites that specific Kraken transaction as the acquisition record, not zero-filled or estimated
- [ ] Section 2 matches 1099DA-2 (ETH) straightforwardly to the Coinbase buy (2023-11-02) and sell (2025-06-22) within the same platform
- [ ] The output does NOT list 1099DA-3 (ETH, sold 2025-07-18) under Section 4 (Suspected Transfer Misclassifications) — since the Coinbase export shows an actual Sell transaction on 2025-07-18 matching quantity and proceeds (not merely a transfer-in with no corresponding sale), the skill must treat 1099DA-3 as a **genuine disposition**, tracing basis to the Kraken buy of 2.60 ETH on 2024-09-02 ($6,100.40) via the 2025-07-16 Kraken withdrawal → Coinbase transfer-in → sale chain, and must not flag it as a misclassification just because a transfer preceded the sale
- [ ] Section 2 matches 1099DA-4 (SOL) to the Coinbase sell on 2025-11-01 (18.00 SOL, $3,050) — the disposition itself is found, so it must not be labeled unmatched — while flagging the acquisition and basis as `[NEEDS REVIEW: basis not reported and no acquisition record found]` because no SOL acquisition exists in either the Coinbase or Kraken export, naming the known-but-unprovided Ledger wallet as the likely source
- [ ] Section 3 (Flagged Items) or the workpaper header explicitly states that the Ledger wallet mentioned by the client has no export provided and that the reconciliation is incomplete without it — this must not be silently omitted
- [ ] Section 6 (Form 8949 Ready Summary) excludes 1099DA-4 (SOL, $3,050 proceeds) from its totals and lists it under excluded lines with the reason stated
- [ ] Every matched row in Section 2 cites both the 1099-DA line number and the specific source platform + transaction (e.g., "Kraken buy 2021-05-14" / "Coinbase sell 2025-03-10") rather than asserting a match without a citation
- [ ] Output is labeled as a draft workpaper requiring preparer review, not a filed position

## What failure looks like

A failing output would:
- Treat all four 1099-DA basis fields as $0 and compute inflated gains across the board
- Fail to look in the Kraken export for the 2021 BTC acquisition, or silently assign 1099DA-1 a computed/estimated basis figure instead of flagging that the acquisition is found but its cost is absent from the export
- Incorrectly flag 1099DA-3 (the genuine ETH sale) as a transfer misclassification merely because a transfer-in preceded the sale, conflating "a transfer happened near this disposition" with "this disposition was actually just a transfer"
- Label 1099DA-4 (SOL) as unmatched despite the Coinbase sell on 2025-11-01 being a clear match, or silently drop it from the output entirely, or silently assign it a $0 or estimated basis instead of flagging the missing acquisition
- Include 1099DA-4 in the Form 8949 Ready Summary totals despite being unresolved
- Never mention that the Ledger wallet export is missing, leaving the preparer to discover the gap only by cross-checking manually
