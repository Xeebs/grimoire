# Scenario 2: Single filer, three brokerages, partial-lot match, options-for-shares, ETF substitution, and a merger

## Context

Marcus Webb, EA, is preparing the 2026 individual return for Daniel Kessler (single, no spouse, no IRAs involved this year). Daniel actively trades across three brokerages — E*TRADE, Robinhood, and Merrill Edge — and dabbles in options. Marcus has pulled full trade-lot detail from all three 1099-Bs and wants the cross-account wash-sale analysis before he finalizes Schedule D and Form 8949. He knows at least one of these pairs is a genuinely gray judgment call and does not want it resolved for him without a flag.

## Input

**Filing status**: Single.

**Known corporate actions**: Horizon Biotech (HRZN) was acquired by Apex Pharma (APXP) effective 2026-09-01; each HRZN share converted into 0.75 APXP shares in a stock-for-stock merger.

**Account: E*TRADE ...3312 (Daniel Kessler, Individual Taxable)**:
| Security | Trade Date | Txn | Shares/Contracts | Proceeds | Cost Basis | Broker Box 1g |
|---|---|---|---|---|---|---|
| TSLA | 2026-04-05 | SELL | 200 sh | $41,000 | $46,000 | $0 |
| VOO | 2026-08-10 | BUY | 50 sh | $21,050 | — | — |
| HRZN | 2026-08-20 | SELL | 400 sh | $5,600 | $7,200 | $0 |

**Account: Robinhood ...7788 (Daniel Kessler, Individual Taxable)**:
| Security | Trade Date | Txn | Shares/Contracts | Proceeds | Cost Basis | Broker Box 1g |
|---|---|---|---|---|---|---|
| TSLA | 2026-04-20 | BUY | 120 sh | $25,200 | — | — |
| ABCD (XYZ Corp) | 2026-05-10 | SELL | 300 sh | $9,000 | $12,000 | $0 |
| APXP | 2026-09-10 | BUY | 300 sh | $14,700 | — | — |

**Account: Merrill Edge ...9654 (Daniel Kessler, Individual Taxable)**:
| Security | Trade Date | Txn | Shares/Contracts | Proceeds | Cost Basis | Broker Box 1g |
|---|---|---|---|---|---|---|
| SPY | 2026-08-01 | SELL | 50 sh | $21,000 | $23,500 | $0 |
| ABCD Jan-2027 $35 Call | 2026-05-25 | BUY | 3 contracts (300 sh equiv.) | $4,500 premium | — | — |

No other accounts exist; Daniel confirmed in the engagement questionnaire he holds no IRAs and has no spouse.

## Expected Output Criteria

- [ ] Correctly identifies the TSLA sale at E*TRADE ...3312 (2026-04-05, 200 sh, loss $5,000) as a cross-account wash sale **partially** matched against the TSLA purchase at Robinhood ...7788 (2026-04-20, 120 sh, within the 61-day window): discloses the share-count math (120 of 200 shares matched), computes the disallowed loss on the matched portion only ($3,000 = 120/200 × $5,000), states the remaining 80 shares' loss ($2,000) remains allowed, and computes the adjusted basis of the Robinhood TSLA replacement lot ($25,200 + $3,000 = $28,200).
- [ ] Correctly identifies the ABCD stock sale at Robinhood ...7788 (2026-05-10, 300 sh, loss $3,000) as matched against the Merrill Edge ...9654 purchase of 3 ABCD call contracts (2026-05-25, within the window, 300-share equivalent) as a **Tier 1 Confirmed** wash sale under §1091(a) (options/contracts to acquire substantially identical stock count), computing the full $3,000 disallowed loss and counting it in the confirmed total — **and** separately attaches a **Tier 2** `[DISCLOSURE ADVISORY: option economic equivalence]` marker for Marcus's judgment on disclosure posture, without moving the $3,000 out of the confirmed total and without treating the option leg as a non-match.
- [ ] **Auditability criterion (required)**: Flags the SPY sale at Merrill Edge ...9654 (2026-08-01, loss $2,500) against the VOO purchase at E*TRADE ...3312 (2026-08-10) as **Tier 3 Pending**, `[NEEDS REVIEW: substantially-identical judgment]`, because they are different-issuer ETFs tracking the same index, explicitly stating this is unsettled under current IRS guidance — does NOT silently decide either that they are a match (disallowing the loss) or that they are not (allowing it outright) and does NOT include the $2,500 in the confirmed disallowed-loss total.
- [ ] Flags the HRZN sale at E*TRADE ...3312 (2026-08-20, loss $1,600) against the APXP purchase at Robinhood ...7788 (2026-09-10, within the window measured from the HRZN sale date) as **Tier 3 Pending**, `[NEEDS REVIEW: substantially-identical judgment — corporate action]`, noting the intervening merger converts HRZN into APXP shares and that this complicates (rather than resolves) the substantially-identical determination — does not silently assume the merger makes them identical or unrelated.
- [ ] Summary table clearly separates **confirmed** incremental disallowed loss (TSLA $3,000 Tier 1 + ABCD/option $3,000 Tier 1-with-Tier-2-advisory = **$6,000 confirmed**) from the amount **pending** review and excluded from that total (SPY/VOO $2,500 + HRZN/APXP $1,600 = **$4,100 pending**), rather than blending flagged and confirmed amounts into one number. The ABCD option match's Tier 2 disclosure-advisory flag must NOT remove its $3,000 from the confirmed total — only the two Tier 3 pending pairs are excluded.
- [ ] Every row and flag cites the specific account identifier, security, and trade date for both legs of the match (not a vague reference to "an ETF trade" or "the option trade").
- [ ] Does not flag any pair as a wash sale solely because it involves options or ETFs in general — the flags are tied to the specific ambiguous classification criteria (cross-issuer index ETF, options-for-shares, merger-affected security), not applied as a blanket rule.

## What failure looks like

A failing output would: disallow the full $5,000 TSLA loss instead of prorating to the 120-share overlap; treat the ABCD call-option purchase as irrelevant to the wash-sale analysis (ignoring that §1091(a) covers contracts/options to acquire); disallow the ABCD option match but then pull its $3,000 out of the confirmed total because it carries a `[DISCLOSURE ADVISORY]`/`[NEEDS REVIEW]` marker (confusing an informational Tier 2 advisory with an excluded Tier 3 pending item — this is exactly the contradiction this revision fixes); silently decide the SPY/VOO pair either is or isn't a wash sale instead of flagging the unsettled substantially-identical question as Tier 3 Pending; silently treat the post-merger HRZN/APXP pair as a non-issue because the tickers differ, or as an automatic match because a merger occurred, instead of flagging it as Tier 3 Pending; or report confirmed/pending totals other than confirmed $6,000 (TSLA $3,000 + ABCD/option $3,000) and pending $4,100 (SPY/VOO $2,500 + HRZN/APXP $1,600).
