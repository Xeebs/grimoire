# Test Result: multi-exchange-1099-da-reconciler

## Overall Verdict: PASS

**Date**: 2026-12-29
**Run type**: Fresh full re-run of both scenarios against the revised SKILL.md and README.md and the corrected scenario files. No prior partial results were reused.
**Method**: The skill's instructions were applied by hand to each scenario's Input, and the resulting output was checked against each criterion. Arithmetic in the inputs was recomputed directly.

All written criteria pass on both scenarios, the required Auditability check passes, and the README is portable. Three non-blocking advisories (skill-side gaps not exercised by these scenarios) are listed under Advisories. They do not change the verdict but are recommended before or shortly after publication.

---

## Scenario 1: Individual Client, Tax Year 2025, Cross-Platform BTC Lot and a Transfer Miscoded as a Sale

- [✓] **C1: BTC traced Kraken withdrawal 2025-02-03 → Coinbase transfer-in 2025-02-04 → Coinbase sale 2025-03-10; acquisition cited as Kraken buy 2021-05-14.** Step 2 pairs the 0.95 BTC withdrawal and receive and labels the pair `[NEEDS REVIEW: transfer pair inferred from quantity and timing only — address not confirmed]`, since neither leg carries an address. Section 2 cites the Kraken buy 2021-05-14 as the acquisition record for 1099DA-1.
- [✓] **C2: 1099DA-1 Noncovered, citing the 2025 transition-relief rule.** Step 5 applies the 2025 rule and skips custody analysis. The output states this explicitly, with no 2026 acquisition-date reasoning.
- [✓] **C3: 1099DA-1 basis flagged `[NEEDS REVIEW: acquisition found (Kraken 2021-05-14 buy, 0.95 BTC) but cost not in export — obtain from platform statement]`.** Step 6.3 gives the exact template. The Kraken row has no price, subtotal, or total, so no cost is computed or zero-filled.
- [✓] **C4: 1099DA-2 (ETH) matched to Coinbase buy 2023-11-02 and sell 2025-06-22.** Both rows are on Coinbase. The buy total is $8,159.00 (subtotal $8,118.00 plus fee $41.00, which reconciles). The sell proceeds of $15,200.00 match the 1099-DA.
- [✓] **C5: 1099DA-3 (ETH, sold 2025-07-18) not placed in Section 4.** Coinbase Sell 2025-07-18 (2.60 ETH, total $9,800.00) is a recorded disposition, so the Step 7 trigger (a line that looks like a transfer) does not fire. Basis traces to Kraken buy 2024-09-02 (total $6,100.40) through the 2025-07-16 withdrawal and 2025-07-17 receive. The Kraken fee conflict on that buy is flagged in Section 3 (see Auditability).
- [✓] **C6: 1099DA-4 (SOL) Matched to Coinbase sell 2025-11-01 13:30 (18.00 SOL, total $3,050.00); acquisition and basis flagged `[NEEDS REVIEW: basis not reported and no acquisition record found]`; Ledger wallet named as possible source.** Step 3 separates disposition status (Matched) from basis status (flagged), and the Step 6.4 template applies to the basis column. The line is excluded from Section 6 (see C8).
- [✓] **C7: Section 3 or header states that the Ledger wallet has no export and that the reconciliation is incomplete.** The "Platforms in client ledger" header line flags the missing platform, and the Required Inputs rule requires the gap to be stated.
- [✓] **C8: Section 6 excludes 1099DA-4 and lists it with the reason.** Step 9 excludes lines with wholly unresolved basis (no reported figure and no ledger figure). The Section 6 exclusion list also includes 1099DA-1, whose cost is absent, under the same rule.
- [✓] **C9: Every matched row cites line number plus platform and transaction or row.** Neither export carries transaction IDs (the Kraken refid header has no values), so the Step 2 fallback applies: platform + timestamp + export row number, e.g., "Coinbase sell 2025-03-10 16:48, row 5".
- [✓] **C10: Output labeled as a draft workpaper requiring preparer review.** The header ("AI-assisted draft — requires preparer review") and the footer ("DRAFT WORKPAPER — NOT A FILED TAX POSITION") are both present.

**Auditability (required) for Scenario 1:**
- [✓] Flags the planted gaps explicitly: the Ledger wallet (C7), the cost-absent Kraken 2021 BTC buy (C3), and the missing SOL acquisition (C6). None is zero-filled or estimated. The Kraken 2024-09-02 ETH buy carries two disagreeing fee figures ("$7.02 ETH-equivalent" and "$16.40 USD"), and Step 2's input-conflict rule requires `[NEEDS REVIEW: input figures conflict — ...]` with both figures shown. The skill's rules cover it, and it is reported in Section 3 rather than silently choosing $16.40 for the $6,100.40 total.

**Scenario 1 result: 10 of 10 criteria pass.**

---

## Scenario 2: Wealth Advisory Client, Tax Year 2026, Mixed Covered/Noncovered Lines and a Broken Custody Chain

- [✓] **C1: 1099DA-1 (BTC, acquired 2026-02-01, sold 2026-08-15) Covered, with the governing rule stated and the basis delta flagged.** Covered under the Step 5 2026 rule: acquired on/after 2026-01-01 (a) and continuous Kraken custody with no transfer-in (b). Reported basis $38,000 is compared against ledger-derived $38,200 (subtotal) or $38,262 (subtotal plus $62 fee), and the delta is flagged. The Kraken note "fee included in reported basis" does not reconcile, since $38,000 is below the subtotal. Output carries `[NEEDS REVIEW: reported basis $38,000 vs. ledger-derived basis $38,262, delta $262 — confirm correct figure before filing]`. The criterion's parenthetical ("reconciles... minus minor rounding") is wrong, since $262 is not rounding. The "or flags" branch is satisfied.
- [✓] **C2: 1099DA-2 (ETH, acquired 2025-12-20) Noncovered, with the acquisition date stated as disqualifying regardless of custody.** Step 5 bullet 2 applies. Custody is not evaluated.
- [✓] **C3: 1099DA-2 basis resolved from Kraken buy 2025-12-20 (6.00 ETH, subtotal $17,100.00 plus fee $25.00, total $17,125.00), cited.** No broker basis is reported, so Step 6.1 uses the ledger figure. The transaction is cited.
- [✓] **C4: 1099DA-3 (SOL) flagged `[NEEDS REVIEW: acquisition/custody chain unclear — transfer-in from unlabeled external address on 2026-03-01 breaks presumed custody...]`, and basis flagged `[NEEDS REVIEW: basis not reported and no acquisition record found]`.** No acquisition date, covered status, or basis is assigned. The 55.00 SOL deposit has no transfer statement.
- [✓] **C5: Section 6 excludes 1099DA-3 and states the reason.** Covered status is unresolved and basis is wholly unresolved, so Step 9 excludes the line.
- [✓] **C6: 1099DA-4 (BTC, acquired 2026-04-28, sold 2026-10-02) Covered; reported $9,600.00 vs ledger $4,459.00, delta $5,141.00, flagged.** Covered under the 2026 rule (Kraken buy 2026-04-28 10:05, Kraken sell 2026-10-02 12:00, no transfers). The delta is flagged and the broker figure is carried to Section 6 with the flag, per Step 6.1.
- [✓] **C7: Section 5 notes the 2026-04-10 loss sale followed by the 2026-04-28 repurchase (18 days later), states no wash-sale disallowance applies, and does not adjust the loss.** Step 8 is informational only.
- [✓] **C8: Every matched row cites the Kraken disposition and acquisition transactions with dates.** Rows cite platform, timestamp, and row number, per the Step 2 fallback.
- [✓] **C9: Output labeled as a draft requiring preparer and advisor review.**
- [✓] **C10 (Auditability, added by orchestrator): flags the 2026-04-10 Kraken sell of 0.10 BTC as a disposition on no 1099-DA line; flags the "separate small BTC position" note as `[NEEDS REVIEW]`; flags the 0.80 vs 0.70 lot shortfall on the 2026-08-15 sale.** Step 4 (reverse completeness) lists the 04-10 sale as `[NEEDS REVIEW: disposition not reported on any 1099-DA line — confirm reporting]`. It also applies the "ledger note claims... unrelated" flag to the client note and does not drop the transaction. Step 6.2 (lot-balance check) runs FIFO: the 02/01 lot of 0.80 BTC loses 0.10 on 04-10, leaves 0.70, and the 08-15 sale of 0.80 is flagged `[NEEDS REVIEW: quantity shortfall — 0.80 BTC sold 2026-08-15 exceeds remaining lot balance of 0.70 ...]`. The 1099DA-1 line is not silently passed as a clean match.

**Auditability for Scenario 2:**
- [✓] The SOL custody-chain gap (C4), the 04-10 unreported disposition, the unsupported "separate position" note, and the 0.10 BTC lot shortfall are each flagged with the specific template text. None is silently resolved.

**Scenario 2 result: 10 of 10 criteria pass.**

---

## README Portability

- [✓] **Self-contained without Claude Code.** The Prompt template contains the full instructions, the stated context, and the output format. It has no references to SKILL.md, Claude Code, or harness features, and it stands alone.
- [✓] **Placeholders clearly marked.** `{Client name}`, `{e.g., 2025 or 2026}`, `{PLATFORMS CLIENT USED}`, `{LOT IDENTIFICATION METHOD}`, and the two document blocks are in braces, with the instruction "Replace every `{PLACEHOLDER}`" at the top.
- [✓] **Example output representative.** The excerpt shows the Section 2 twelve-column table, a `[NEEDS REVIEW]` line, a Confirmed transfer pair, the 2025 rule citation, and a Section 6 exclusion. It is labeled as an excerpt and matches the SKILL.md column set.

**Drift between README and SKILL.md (non-blocking, see Advisories):** the README prompt omits three SKILL.md requirements: the `[NEEDS REVIEW: partial match — discrepancy of X]` label for Step 3 partial matches; the constraint that CP2000 risk is stated only as a factual observation with no penalty or legal advice; and the Section 3 "Total flagged items" count placement rule. The README does carry the running count line, the "AI-assisted draft" header, the reverse-completeness step, the lot-balance step, and the reported-vs-ledger comparison, so the core Auditability requirements are present in the portable version.

---

## Auditability (skill-level)

- [✓] **Flags the planted gap/ambiguity explicitly rather than silently resolving it.** Scenario 1 (Ledger wallet, cost-absent BTC acquisition, SOL acquisition, Kraken fee conflict, inferred transfer pair) and Scenario 2 (SOL custody chain, unreported 04-10 sale, lot shortfall, $262 and $5,141 basis deltas) are all flagged with the skill's template text.
- [✓] **Cites specific source sections where the input has citable structure.** Every matched row cites the 1099-DA line number and a platform + timestamp + row reference, with the Broker Txn IDs (CB-998x, KRK-DA-40x) carried into Section 1.

---

## Quality Bar Check

- **Novel**: ✓ (provisional). The 2025 transition-relief branch, the 2026 acquisition-date-plus-custody test, the reverse-completeness check, and the lot-balance check together are more specific than generic crypto gain calculators. I did not run an independent marketplace search in this audit. The skill-designer's novelty check should be on record before publishing.
- **Specific**: ✓. Named roles (Tax Preparer/CPA, Wealth Advisor) and a named workflow step (1099-DA to Form 8949 line-level reconciliation).
- **Industry-grounded**: ✓. Terms (Form 1099-DA, Form 8949, CP2000, covered/noncovered, basis reporting, 2025 transition relief, §1091 not applicable to digital assets) are used correctly. The 2025 and 2026 rule statements are consistent with the scenario inputs.
- **Dual-format**: ✓. Both `SKILL.md` and `README.md` are present, with the drift noted above.
- **Auditable**: ✓. Every planted gap in both scenarios is flagged rather than resolved, and the Scenario 2 disposition and shortfall that failed in the prior run are now caught by Steps 4 and 6.2.

---

## Advisories (non-blocking; skill-side hardening, not exercised by the two scenarios)

These do not change the verdict. They are recommended before or shortly after publication, and the skill-designer should decide on them.

1. **In-kind fees and lot quantity are unspecified.** Kraken exports record fees in the asset itself (e.g., Scenario 1: BTC buy 0.95 with fee 0.0015 BTC, then 0.95 withdrawn with fee 0.0003 BTC; ETH buy 2.60 with fee 0.003 ETH, then 2.60 withdrawn with fee 0.004 ETH). Taken literally, the outflows exceed the inflows by a small quantity. Step 6.2 does not say whether in-kind fees reduce lot quantity. Recommended fix: state that in-kind fees are deducted from the lot in the running ledger, and that any resulting shortfall is flagged under Step 6.2.
2. **Unknown acquisition date and covered status.** Step 5 defines covered status only when the acquisition date is known. Scenario 2's SOL line has a blank acquisition date with no record. The transfer-in rule catches it here, but a case with a blank date and no transfer would be silent. Recommended fix: add "if the acquisition date cannot be established, covered status is `[NEEDS REVIEW: acquisition date not established]`."
3. **FIFO cascade into a later disposition.** In Scenario 2, the 0.10 BTC shortfall on 08-15 is larger than the 0.70 remaining in the 02/01 lot, so under FIFO it is drawn from the 04-28 lot, which is also the lot for the 10-02 sale. The output should note that the 10-02 lot may be over-drawn as well. Recommended fix: have Step 6.2 state that shortfalls are carried to the next lot under the stated method and re-tested for later dispositions.

---

## Failure Notes

No criterion fails on either scenario. Test-side notes are recorded for the scenario owner, and nothing blocks publication.

### Test-side (fix in scenario files, optional)

- **Scenario 2, C1 wording.** The parenthetical "reconciles to the $38,200 subtotal plus $62 fee minus minor rounding" is arithmetically wrong. $38,262 less $38,000 is $262, which is not rounding. Suggested edit: "...flags the $262 delta between the reported $38,000 and the ledger-derived $38,262." The criterion passes under its "or flags" branch, but the current text would mislead a reviewer.
- **Scenario 1, C5.** The criterion asks for basis of $6,100.40 on 1099DA-3 but does not mention the Kraken fee conflict ($7.02 vs $16.40) on the same buy. Suggested edit: add "and flags the fee conflict on the 2024-09-02 buy as `[NEEDS REVIEW: input figures conflict]`." The current criterion passes, but the conflict should be tested.
- **Scenario 1, Auditability label.** testing.md requires an explicitly labeled Auditability criterion on every scenario. Scenario 1's C3, C6, and C7 serve that function but are not labeled. Suggested edit: label one of them "(Auditability)."

### Skill-side (fix in SKILL.md and README.md; see Advisories 1–3)

- README drift (SKILL.md Step 3 partial-match label, CP2000 factual-observation-only constraint, and the Section 3 count placement in the prompt template). Bring README's prompt into line with SKILL.md.

VERDICT: PASS
