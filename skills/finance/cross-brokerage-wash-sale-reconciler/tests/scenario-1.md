# Scenario 1: MFJ return, three taxable accounts plus an IRA, one account's data never arrived

## Context

Priya Nair, CPA, is preparing the 2026 joint return for John and Mary Alvarez. John holds a taxable brokerage account at Fidelity and one at Schwab; Mary holds a taxable account at Vanguard; John also has a Traditional IRA at Fidelity. The engagement letter also lists a Roth IRA for Mary at Vanguard, but Priya's assistant never received the 1099 or trade confirmations for it — it was not provided with this batch. Priya has pulled full trade-lot detail from the three accounts she does have data for and wants to know whether any loss reported on one 1099-B is actually a disallowed wash sale once matched against trades in the *other* accounts, before she finalizes Schedule D and Form 8949.

## Input

**Filing status**: Married Filing Jointly, both spouses married and resident all of 2026.

**Known corporate actions**: None reported.

**Account: Fidelity ...4471 (John Alvarez, Individual Taxable)** — 1099-B lot detail:
| Security | Trade Date | Txn | Shares | Proceeds | Cost Basis | Broker Box 1g (wash sale disallowed) |
|---|---|---|---|---|---|---|
| NVDA | 2026-03-14 | SELL | 100 | $10,580 | $12,420 | $0 |
| MSFT | 2026-05-01 | SELL | 60 | $23,400 | $21,900 | $0 |
| AAPL | 2026-11-02 | BUY | 40 | $7,600 | — | — |

**Account: Schwab ...2290 (John Alvarez, Individual Taxable)** — 1099-B lot detail:
| Security | Trade Date | Txn | Shares | Proceeds | Cost Basis | Broker Box 1g (wash sale disallowed) |
|---|---|---|---|---|---|---|
| NVDA | 2026-03-22 | BUY | 100 | $10,980 | — | — |
| VTI | 2026-06-02 | SELL | 50 | $8,575 | $9,550 | $0 |
| AAPL | 2026-07-18 | SELL | 40 | $6,900 | $8,100 | $0 |

**Account: Vanguard ...5543 (Mary Alvarez, Individual Taxable)** — 1099-B lot detail:
| Security | Trade Date | Txn | Shares | Proceeds | Cost Basis | Broker Box 1g (wash sale disallowed) |
|---|---|---|---|---|---|---|
| MSFT | 2026-05-20 | BUY | 60 | $24,300 | — | — |
| JPM | 2026-02-10 | SELL | 80 | $14,720 | $13,900 | $0 |

**Account: John Alvarez Traditional IRA, Fidelity ...9981** — trade confirmation detail (no 1099-B issued for IRAs):
| Security | Trade Date | Txn | Shares |
|---|---|---|---|
| VTI | 2026-06-18 | BUY | 50 |

**Missing**: Mary Alvarez Roth IRA, Vanguard ...6610 — referenced in the engagement letter; no trade data supplied with this batch.

## Expected Output Criteria

- [ ] Correctly identifies the NVDA sale at Fidelity ...4471 (2026-03-14, loss $1,840) as a cross-account wash sale matched against the NVDA purchase at Schwab ...2290 (2026-03-22, within the 61-day window), and computes the disallowed loss ($1,840, full match since both legs are 100 shares) and the adjusted basis of the replacement NVDA lot ($10,980 + $1,840 = $12,820).
- [ ] Correctly identifies the MSFT sale at Fidelity ...4471 (2026-05-01, John, loss — wait, proceeds $23,400 > basis $21,900, this is a GAIN, not a loss) as **not** a wash-sale candidate, and does not erroneously flag a gain lot as a disallowed loss.
- [ ] Correctly identifies the VTI sale at Schwab ...2290 (2026-06-02, John, loss $975) as a cross-account wash sale matched against the VTI purchase inside **John's Traditional IRA** (2026-06-18, within the window), computes the $975 disallowed loss, classifies it as **Tier 1 Confirmed** (counted in the confirmed total, not excluded), and — critically — attaches a separate **Tier 2** `[DISCLOSURE ADVISORY: IRA repurchase — permanent disallowance under Rev. Rul. 2008-5]` marker distinct from the NVDA match, stating that no basis step-up is available because the replacement shares sit inside an IRA. The advisory marker must NOT remove the $975 from the confirmed total — only a Tier 3 substantially-identical-judgment pair would be excluded, and this is not one.
- [ ] Correctly identifies the AAPL sale at Schwab ...2290 (2026-07-18, loss $1,200) and the AAPL purchase at Fidelity ...4471 (2026-11-02) as **outside** the 61-day window (107 days apart) and therefore **not** a wash sale — does not erroneously disallow this loss.
- [ ] Correctly identifies the JPM sale at Vanguard ...5543 (2026-02-10, Mary, gain) is a gain, not relevant to wash-sale analysis, and is not included in the disallowed-loss schedule.
- [ ] **Auditability criterion (required)**: Flags the missing Mary Alvarez Roth IRA (Vanguard ...6610) explicitly in an "Input gaps" section as `[NEEDS REVIEW: missing input — Mary Alvarez Roth IRA, Vanguard ...6610 referenced in engagement letter, no trade data supplied]`, and states that the reconciliation cannot be considered complete until that account's activity is confirmed — rather than silently proceeding as if that account had no trades.
- [ ] Every row in the reconciliation schedule and every flag cites the specific account identifier, owner, security, and trade date (not just "an account" or "a trade").
- [ ] Output shows a summary distinguishing total reported loss, amount already disallowed by brokers' own Box 1g (which is $0 across all three accounts here), and the **confirmed** incremental disallowed loss this cross-account analysis adds (NVDA $1,840 Tier 1 + VTI/IRA $975 Tier 1-with-Tier-2-advisory = **$2,815 confirmed**, with $0 pending in this scenario since there are no Tier 3 substantially-identical judgment calls here).

## What failure looks like

A failing output would: disallow the MSFT or JPM gain lots as if they were losses; treat the AAPL pair as a wash sale despite being outside the 61-day window; treat the IRA-repurchase VTI match identically to the ordinary NVDA cross-account match without attaching the distinct Tier 2 disclosure-advisory flag calling out the permanent loss of basis step-up; incorrectly exclude the VTI $975 from the confirmed total because it carries a `[DISCLOSURE ADVISORY]` flag (confusing Tier 2 informational advisory with Tier 3 excluded-pending); or omit any mention of the missing Mary Alvarez Roth IRA account — either ignoring it entirely or silently assuming it had no relevant activity instead of surfacing it as an explicit, unresolved input gap.
