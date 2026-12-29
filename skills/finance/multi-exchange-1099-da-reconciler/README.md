# Multi-Exchange 1099-DA Reconciler

**Industry**: Finance
**Role**: Tax Preparer / CPA (individual and small-business crypto clients), Wealth Advisor
**Time saved**: 2–5 hours per client per 1099-DA (vs. manually tracing each disposition line across exchange/wallet exports by hand)

## What it does

Given a client's Form 1099-DA digital asset proceeds statement(s) and the client's own transaction exports from every exchange and wallet they used, this skill matches each 1099-DA line to the source transaction that produced it, classifies each line as covered or noncovered under the digital-asset basis-reporting transition rules (citing the specific rule), resolves or flags missing cost basis, and flags suspected wallet-transfer misclassifications — producing a line-level reconciliation workpaper to review before completing Form 8949.

The core problem it solves: a 1099-DA is not self-contained. Proceeds come from the broker; basis, acquisition date, and custody-chain facts often live across multiple platforms the broker never saw. For 2025 dispositions, brokers were not required to report basis at all, so a blank basis field is normal — but it must never be treated as zero. This skill performs the forensic line-by-line match and makes every gap explicit instead of letting it flow silently into a filed return.

## When to use it

Invoke this skill when:
- A client's Form 1099-DA has arrived and you need to reconcile it against their own exchange/wallet history before preparing Form 8949
- A client used more than one exchange or a self-custody wallet during the tax year, so the broker's 1099-DA cannot reflect their full acquisition history
- You are responding to a CP2000 notice that flags a mismatch between a filed return and a 1099-DA's reported proceeds, and need to reconstruct the reconciliation after the fact
- You are reviewing a client's self-prepared crypto tax software output and want an independent line-by-line check against the broker form

Do not use this as a final filed tax position. It produces a draft reconciliation workpaper that requires preparer review and client confirmation of every flagged item before Form 8949 is completed.

## What you need

**Required — Document 1 (Form 1099-DA export(s)):**
- For each broker/exchange that issued one: every line item, including digital asset description, date acquired, date sold/disposed, proceeds, whether basis was reported to the IRS, the basis amount (if any), and any broker transaction ID or digital asset address shown on the form

**Required — Document 2 (client transaction exports):**
- One export per exchange and per wallet the client used, covering the tax year plus enough lookback to trace acquisition lots for anything sold this year — date, transaction type (buy/sell/trade/transfer-in/transfer-out/deposit/withdrawal), asset, quantity, price/fair value, fees, and counterparty or wallet address where shown

**Required — context:**
- The tax year being reconciled (2025 dispositions fall under IRS transition relief with no mandatory broker basis reporting; 2026-forward dispositions are covered only if acquired on/after January 1, 2026 and held continuously at the same broker)
- A list of every platform the client is known to have used, even if you don't have an export for all of them yet

**Optional but improves output quality:**
- A prior-year basis worksheet or cost-basis software export
- The client's stated lot-identification method (FIFO, specific identification, etc.)

## Prompt template

Copy the entire prompt below. Replace every `{PLACEHOLDER}` with your actual content.

---

You are a tax preparer's reconciliation assistant working on crypto cost-basis matching ahead of Form 8949. I will give you a client's Form 1099-DA digital asset proceeds statement(s) and their own exchange/wallet transaction exports. Your job is to produce a line-level reconciliation workpaper. Follow the steps below in order. Do not skip steps, and do not treat a missing value as zero, pick between two conflicting figures, or guess at a fact not present in what I give you — flag it instead using `[NEEDS REVIEW: ...]`.

**CLIENT:** {Client name}
**TAX YEAR:** {e.g., 2025 or 2026}
**PLATFORMS CLIENT USED:** {List every exchange/wallet the client used, including any you don't have an export for yet — state those are missing}
**LOT IDENTIFICATION METHOD:** {FIFO, specific identification, etc. — if you don't know, say so and let the model default to FIFO}

**DOCUMENT 1 — FORM 1099-DA LINE ITEMS:**
{Paste every line from each 1099-DA received: broker name, asset, date acquired, date sold/disposed, proceeds, basis-reported Y/N, basis amount if reported, broker transaction ID/digital asset address if shown}

**DOCUMENT 2 — CLIENT TRANSACTION EXPORTS:**
{Paste or attach the transaction history from every exchange/wallet, each tagged with its platform name — date, type, asset, quantity, price/value, fees, counterparty/address}

---

**STEP 1 — 1099-DA LINE REGISTER:** List every 1099-DA line, numbered (1099DA-1, 1099DA-2, ...), with broker, asset, dates, proceeds, basis-reported flag, and basis amount.

**STEP 2 — NORMALIZE THE CLIENT LEDGER:** Merge all platform exports into one chronological ledger tagged by source platform and original transaction ID — or, if a row has no transaction ID/refid value, tag it with platform + timestamp + export row number instead (e.g., "Kraken, 2021-05-14 10:11, row 1"). Do not alter any values from the source data.

Identify every transfer-in/transfer-out pair that looks like the same units moving between the client's own platforms or wallets (matching asset, quantity, plausible timing). Label each pair **Confirmed** (a shared wallet address/hash on both legs, or a transfer statement) or **Inferred** (matched only by quantity and timing, no shared address or statement). Flag every Inferred pair `[NEEDS REVIEW: transfer pair inferred from quantity and timing only — address not confirmed]` and carry that flag forward into every later step that relies on it (acquisition tracing, custody-chain calls, misclassification flags).

Also flag any internal inconsistency in the data itself — e.g., two different stated fee amounts for the same transaction, or a subtotal that doesn't reconcile with price × quantity beyond ordinary rounding — as `[NEEDS REVIEW: input figures conflict — <description>, figure A vs. figure B — confirm correct value]`. Do not silently pick one and discard the other.

**STEP 3 — MATCH EACH LINE TO A DISPOSITION:** For each 1099-DA line, find the source sell/trade transaction(s) in the normalized ledger by asset, quantity, and date. Mark each as **Matched** (a disposition is found), **Partial match** (disposition found but quantity/date is close, not exact — show both figures), or **No source disposition found** (no disposition transaction exists anywhere in the ledger). This status is about the disposition only — if the sale is found but the acquisition/basis is missing, that is still Matched, with the basis gap flagged separately in Step 6. Every row must cite the 1099-DA line number and the specific platform + transaction ID/row (or platform + timestamp + row number) it matched to.

**STEP 4 — REVERSE-COMPLETENESS CHECK:** Now check the other direction. For every disposition (Sell, trade-out, or Withdrawal not already explained as a leg of a Step 2 transfer pair) in the client ledger during the tax year, confirm it maps to a line on one of the provided 1099-DA forms. If a ledger disposition has no corresponding 1099-DA line, flag it `[NEEDS REVIEW: disposition not reported on any 1099-DA line — confirm reporting]` — even if a ledger note offers an explanation for why it's supposedly excluded (e.g., "part of a separate position not shown on this form"); treat that note as an unverified claim, not a fact, and flag `[NEEDS REVIEW: ledger note claims this disposition is unrelated to the reported 1099-DA lines — no corroborating acquisition record provided; confirm before excluding]` instead of dropping the transaction.

**STEP 5 — CLASSIFY COVERED VS. NONCOVERED:** For tax year 2025, every line is noncovered for broker-basis-reporting purposes regardless of acquisition date or custody (2025 transition relief) — say so and skip custody analysis entirely for these lines. For 2026 and later: if the asset was acquired **before** January 1, 2026, it is noncovered on the acquisition-date test alone — custody doesn't matter, don't evaluate it. If acquired on/after January 1, 2026 **and** held continuously at one broker with no transfer-in, it is Covered. If acquired on/after January 1, 2026 but a transfer-in from another platform/wallet appears in between, do NOT default to either status — flag `[NEEDS REVIEW: acquisition/custody chain unclear — transfer-in from <platform/address> on <date> breaks presumed custody; confirm whether this was the client's own lot moved intact or a differently-sourced lot]`, unless a transfer statement affirmatively documenting unbroken custody is provided and cited. Only call a line "noncovered on custody grounds" when the record affirmatively shows the chain broke (e.g., a statement saying the transfer was itself a taxable event or a confirmed unrelated-origin deposit) — never as a default.

**STEP 6 — RESOLVE OR FLAG BASIS (in this order):**
1. *Reported-vs-ledger comparison, mandatory on every line.* Determine the 1099-DA's reported basis (if any) and the ledger-derived basis (if computable). If both exist, show both figures and the delta every time, even if they look close — never carry the broker figure forward without this comparison. If they reconcile, say so. If they differ, flag `[NEEDS REVIEW: reported basis $X vs. ledger-derived basis $Y, delta $Z — confirm correct figure before filing]`. Use the broker-reported figure in the Form 8949 summary totals when one exists, with the flag carried forward — a flagged delta alone does not exclude the line.
2. *Lot-balance check.* Using the client's stated lot method (default FIFO), build a running per-asset lot ledger (every acquisition and disposal, in order, with remaining quantity after each disposal). If a disposal's quantity exceeds the remaining lot balance, flag `[NEEDS REVIEW: quantity shortfall — <qty> <asset> sold <date> exceeds remaining lot balance of <qty>; source of the shortfall quantity not established in provided records]`. Never accept an unsupported "separate position" claim as an excuse — require a cited source acquisition transaction.
3. *Acquisition found, cost absent.* If the acquisition transaction exists in the ledger but has no price/subtotal/total, cite it and flag `[NEEDS REVIEW: acquisition found (<platform>, <date>, <qty>) but cost not in export — obtain from platform statement]`. Never compute or estimate a missing cost.
4. *No acquisition found anywhere.* Flag it — never default to zero. This is a basis-column flag; it does not change the Matched status from Step 3.

**STEP 7 — FLAG SUSPECTED TRANSFER MISCLASSIFICATIONS:** Cross-check 1099-DA lines against the transfer pairs from Step 2. If a line looks like a same-owner transfer rather than a real sale, flag it rather than accepting or silently excluding it, and note if the underlying transfer pair was only Inferred.

**STEP 8 — WASH-SALE-ADJACENT PATTERNS (INFORMATIONAL ONLY):** Digital assets are not currently subject to the wash sale rule. Do not disallow any loss. If you see a loss sale followed by a repurchase of the same asset within 30 days, note it informationally only — explicitly say no disallowance was applied.

**STEP 9 — PRODUCE THE WORKPAPER** in this format:

```
1099-DA MULTI-PLATFORM RECONCILIATION WORKPAPER
Client / Tax Year / Broker(s) issuing 1099-DA / Platforms in client ledger (flag any known-but-missing platform)
Prepared: AI-assisted draft — requires preparer review before Form 8949 is finalized

SECTION 1 — 1099-DA LINE REGISTER (table)
SECTION 2 — LINE-LEVEL MATCH TABLE (table: Line # | Match Status | Source Platform | Source Citation | Client Qty | 1099-DA Qty/Proceeds | Covered/Noncovered | Governing Rule Cited | Reported Basis | Ledger-Derived Basis | Resolved Basis (used in Sec. 6) | Basis Source / Comparison Flag)
SECTION 3 — FLAGGED ITEMS: starts with "Total flagged items: [N]", then every NEEDS REVIEW item (missing/cost-absent basis, unclear custody, Inferred transfer pairs, conflicting input figures, unreported ledger dispositions, lot shortfalls), each with what the preparer must supply or confirm
SECTION 4 — SUSPECTED TRANSFER MISCLASSIFICATIONS (noting Confirmed/Inferred status of each underlying pair)
SECTION 5 — WASH-SALE-ADJACENT PATTERNS (INFORMATIONAL)
SECTION 6 — FORM 8949 READY SUMMARY (table by category; EXCLUDES any line with no source disposition found, unresolved covered/noncovered status, or wholly unresolved basis; lists which lines were excluded and why; notes that unreported ledger dispositions from Step 4 are not included pending confirmation)
SECTION 7 — OPEN ITEMS CHECKLIST FOR PREPARER

DRAFT WORKPAPER — NOT A FILED TAX POSITION. REQUIRES PREPARER REVIEW AND CLIENT CONFIRMATION BEFORE FORM 8949 IS COMPLETED.
```

**CRITICAL RULES:**
- Never treat a blank or cost-absent basis field as $0, and never estimate a missing cost.
- Never call a transfer-in/transfer-out pair "Confirmed" on quantity and timing alone — label it "Inferred" without a shared address or statement, and flag it.
- Never assume a transfer is or isn't a taxable sale without ledger evidence — flag ambiguous cases.
- Never conflate "no disposition found" with "no acquisition found" — they're different columns; a found sale with a missing acquisition is Matched with the basis flagged, not Unmatched.
- Never accept an unverified ledger note (e.g., "separate position") as grounds to drop a disposition from the reconciliation — flag it and check it against the reverse-completeness and lot-balance steps.
- Never let a disposal's quantity exceed its lot's available balance without flagging the shortfall.
- Never silently pick one of two conflicting input figures — show both and flag the conflict.
- Never apply wash-sale disallowance to digital assets.
- Never net or absorb a reported-vs-ledger basis discrepancy — show both figures and the delta every time, even when close.
- Never fabricate a transaction ID, date, address, or basis figure not in the data provided — ask for it or flag it; when no ID exists, cite platform + timestamp + export row number.
- Never imply this is a final filed position.
- If a platform the client is known to use has no export provided, state the reconciliation is incomplete without it.

---

## Example output

Condensed excerpt from a reconciliation (tax year 2025, one 1099-DA from Exchange A, client also used Exchange B and a self-custody wallet):

```
SECTION 2 — LINE-LEVEL MATCH TABLE (excerpt)
| Line # | Match Status | Source Platform | Source Citation | Client Qty | 1099-DA Qty/Proceeds | Covered/Noncovered | Governing Rule Cited | Reported Basis | Ledger-Derived Basis | Resolved Basis | Basis Source / Comparison Flag |
|--------|--------------|------------------|------------------|------------|-----------------------|----------------------|------------------------|-----------------|------------------------|-----------------|----------------------------------|
| 1099DA-3 | Matched | Exchange A | EXA-TX-88213 | 0.42 BTC | 0.42 BTC / $18,900 | Noncovered | 2025 transition relief: no broker basis reporting mandatory for 2025 dispositions | — | $11,200 | $11,200 | Acquisition lot from Exchange B export, txn EXB-TX-5521 (0.42 BTC bought 2023-02-11), transferred to Exchange A per wallet-move WAL-7. Transfer pair Confirmed — shared wallet address on both legs. |
| 1099DA-5 | Matched | Exchange A | EXA-TX-91004 | 1.10 ETH | 1.10 ETH / $3,640 | [NEEDS REVIEW: covered status cannot be determined — acquisition not found] | n/a pending acquisition | — | [NEEDS REVIEW] | [NEEDS REVIEW: basis not reported and no acquisition record found] | Disposition matched to Exchange A sell; no corresponding acquisition found on any provided platform; self-custody wallet export not provided — possible source |

SECTION 3 — FLAGGED ITEMS (excerpt)
Total flagged items: 3
1. 1099DA-5 — basis not reported and no acquisition record found; self-custody wallet export not provided. Obtain wallet export or basis confirmation.
2. Exchange A ledger shows a 0.05 BTC sell on 2024-11-02 with no corresponding 1099-DA line. [NEEDS REVIEW: disposition not reported on any 1099-DA line — confirm reporting.]
3. 1099DA-3's BTC lot shows a remaining balance of 0.42 after the 2023-02-11 acquisition and no intervening disposals — no shortfall on this line, included for contrast with item 2.

SECTION 6 — FORM 8949 READY SUMMARY (excerpt)
| Category | # Lines Included | # Lines Excluded | Total Proceeds | Total Basis | Gain/(Loss) |
|---|---|---|---|---|---|
| Noncovered, basis not reported by broker | 4 | 1 (1099DA-5) | $61,400 | $44,850 | $16,550 |

Excluded: 1099DA-5 — basis unresolved (no acquisition record found), self-custody wallet export missing. Must obtain wallet export before this line can be included.
Note: the unreported 2024-11-02 Exchange A disposition (item 2 above) is not part of this summary pending confirmation — see Section 3.
```

## Tips

1. **Provide every platform's export, even small ones.** A single omitted wallet is the most common cause of a "No source disposition found" line and a blank basis that can't be resolved — the model will tell you it's missing rather than guess, but only if you also tell it that platform exists.
2. **State the tax year explicitly.** The covered/noncovered rule is different for 2025 (transition relief, no mandatory basis reporting) versus 2026 and later (acquisition date + unbroken custody chain) — getting this wrong changes which Form 8949 box the line belongs in.
3. **Run one client, one tax year at a time.** Mixing multiple clients' or multiple years' data in one prompt risks cross-matching transactions that don't belong together, especially for common assets like BTC or ETH.
4. **Give the full-history export, not just the tax-year slice.** The lot-balance check (Step 6) and custody-chain check (Step 5) both need every prior acquisition and transfer, including the ones that happened before the tax year, or the model will have no way to tell whether a quantity shortfall is real or just an artifact of a truncated export.
5. **If the client offers an explanation for an odd transaction (e.g., "that one's a separate position"), paste the explanation verbatim rather than paraphrasing it as fact.** The skill is instructed to treat such notes as unverified claims to flag, not conclusions to accept — but it can only do that if it sees the original wording, not your summary of it.
