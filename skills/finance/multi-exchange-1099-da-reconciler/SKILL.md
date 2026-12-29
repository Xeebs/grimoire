---
name: multi-exchange-1099-da-reconciler
description: Given a client's Form 1099-DA digital asset proceeds statement(s) and their own exchange/wallet transaction exports, matches each 1099-DA disposition line to a source transaction, classifies it covered vs. noncovered under the digital-asset basis-reporting transition rules, and produces a line-level Form 8949 reconciliation workpaper — for Tax Preparers/CPAs and Wealth Advisors handling crypto-holding clients.
industry: finance
role: Tax Preparer / CPA (individual and small-business crypto clients), Wealth Advisor
trigger: A client's Form 1099-DA has arrived (directly or via tax organizer upload) and the preparer must reconcile it against the client's own exchange/wallet records before populating Form 8949 — typically during tax season intake or when a CP2000 notice prompts after-the-fact reconciliation.
---

## Context

The preparer has in front of them:

1. One or more **Form 1099-DA** digital asset proceeds statements from broker(s)/exchange(s) — each line reports a disposition: digital asset description, date acquired, date sold/disposed, gross proceeds, whether basis was reported to the IRS, and (if reported) the basis amount. For tax year 2025 dispositions, brokers were not required to report basis at all under the IRS transition relief, so basis fields are often blank even for transactions that will ultimately be "covered" once basis reporting becomes mandatory. Starting with assets acquired on or after January 1, 2026 and held in the same broker's custody from acquisition through disposition, basis reporting becomes mandatory and the asset is "covered."
2. The client's own **transaction exports** from every exchange and self-custody wallet they used — these record buys, sells, deposits, withdrawals, and wallet-to-wallet transfers, often in different CSV schemas per platform.
3. Sometimes, prior-year basis worksheets or a cost-basis software export (e.g., from a crypto tax aggregator) the client or a prior preparer already built.

The reconciliation problem: a 1099-DA line is not self-contained. Proceeds come from the broker; basis, acquisition date, and holding-period facts often have to be assembled from the client's own multi-platform history — especially when the asset was bought on one exchange, moved to a wallet, moved again, and finally sold on the exchange that issued the 1099-DA. Some "dispositions" on the 1099-DA may actually be wallet transfers that a broker's systems misread as a sale. The IRS's automated underreporter program (which generates CP2000 notices) matches the 1099-DA's reported proceeds against the return; if the preparer nets, omits, or miscategorizes a line, the mismatch surfaces as a notice months later.

This skill performs the forensic matching step — line by line — and produces a workpaper the preparer reviews and signs off on before completing Form 8949. It does not file anything and does not compute a final tax liability.

---

## Required Inputs

Ask for these if not provided; do not proceed with partial data silently:

- **1099-DA export(s)**: for each broker, the line items with — payer/broker name, digital asset description/ticker, date acquired, date sold or disposed, proceeds, basis-reported indicator and basis amount (if any), and any unique broker transaction ID or digital asset address/hash shown on the form.
- **Client transaction exports**, one per platform (exchange or wallet), covering at least the tax year plus enough lookback to establish acquisition lots for any asset sold during the year — date, transaction type (buy/sell/transfer-in/transfer-out/deposit/withdrawal/trade), asset, quantity, price or fair market value, fees, and counterparty/wallet address where available.
- **Tax year** being reconciled (determines whether the 2025 no-basis-reporting transition relief applies).
- Optional: prior-year basis worksheet, cost-basis software export, or wash-sale tracking notes, if the client/preparer has one.

If any platform the client is known to use is missing an export, state that explicitly before proceeding — do not reconcile only the platforms provided and imply completeness.

---

## Instructions

Follow these steps in sequence. Do not skip or merge them.

### Step 1 — Build the 1099-DA Line Register

For every line on every 1099-DA provided, extract: broker/payer, asset, date acquired (if shown), date sold/disposed, proceeds, basis-reported indicator, basis amount (if any), and any broker transaction ID / digital asset address. Number each line (e.g., `1099DA-1`, `1099DA-2`, continuing across multiple forms). Present this as the **1099-DA Line Register**.

### Step 2 — Normalize the Client Ledger

Merge all client-provided exchange/wallet exports into one chronological ledger, tagging each row with its source platform and original row/transaction ID — or, when an export has no transaction ID/refid value populated for a row, tag that row with **platform + timestamp + export row number** instead (e.g., "Kraken, 2021-05-14 10:11, row 1"). Do not alter quantities, dates, or asset tickers from the source exports.

Identify every transfer-in/transfer-out pair that looks like the same units moving between two of the client's own platforms or wallets (matching asset, quantity, and a plausible time window). For each candidate pair, classify it as:
- **Confirmed** — a shared wallet address/hash appears on both legs, or a transfer statement/broker confirmation documents the link.
- **Inferred** — the match rests solely on matching quantity and timing, with no shared address or statement.

Label every inferred pair `[NEEDS REVIEW: transfer pair inferred from quantity and timing only — address not confirmed]` and carry that label forward into any later step that relies on the pair (acquisition tracing in Step 6, custody-chain determination in Step 5, misclassification flags in Step 7).

Separately, flag any internal inconsistency within the provided figures themselves — e.g., two stated fee amounts for the same transaction that disagree, or a subtotal/total that doesn't reconcile with price × quantity by more than ordinary rounding (a few cents) — as `[NEEDS REVIEW: input figures conflict — <description>, <figure A> vs. <figure B> — confirm correct value]`. Do not silently pick one figure and discard the other.

### Step 3 — Match Each 1099-DA Line to a Disposition

For each line in the 1099-DA Line Register, search the normalized ledger for the sell/trade transaction(s) that produced it: match on asset, quantity (allowing for fee-adjusted differences), and a disposal date on or near the 1099-DA's reported date. Assign one of:
- **Matched** — a clear source sell/trade transaction found.
- **Partial match** — a disposition exists but quantity or date is close and not exact; show both figures and the discrepancy.
- **No source disposition found** — no corresponding sell/trade transaction exists in any provided ledger within a reasonable window.

This match status describes **only** whether a disposition transaction exists — it says nothing about whether the acquisition/basis side is resolved. A line can be **Matched** (the sale is found) while its basis is separately flagged `[NEEDS REVIEW]` because the acquisition cannot be found or costed; do not call a line "no source disposition found" when the disposition itself is present and only the acquisition is missing — that is a basis-column issue, handled in Step 6.

Every row in the output must cite both the 1099-DA line number and the specific source platform + transaction ID/row (or platform + timestamp + export row number, per Step 2, if no ID exists) it was matched to — or state "no source disposition found" for the no-match case. Never present a match without this citation.

### Step 4 — Reverse-Completeness Check

Step 3 matches in one direction only (1099-DA line → ledger transaction). Now run it in reverse: for every disposition in the normalized ledger during the tax year — every Sell, every trade-out, and every Withdrawal not already accounted for as one leg of a Step 2 transfer pair — confirm it maps to a line on one of the provided 1099-DA forms (matching broker, asset, quantity, and date).

If a ledger disposition has no corresponding 1099-DA line from the broker where it occurred, list it in Section 3 as `[NEEDS REVIEW: disposition not reported on any 1099-DA line — confirm reporting]`, citing the ledger transaction. Do this **even if** the ledger itself offers an explanation (e.g., a note claiming the disposition belongs to "a separate position not shown on this 1099-DA," or is below a reporting threshold) — an unverified explanatory note is a claim to confirm, not a fact to accept. In that case flag it `[NEEDS REVIEW: ledger note claims this disposition is unrelated to the reported 1099-DA lines — no corroborating acquisition record provided; confirm with client/broker before excluding from reconciliation]` and do not drop the transaction from the reconciliation on the strength of the note alone.

### Step 5 — Classify Covered vs. Noncovered

For each matched or partially matched line, determine covered/noncovered status using this governing rule, stated explicitly in the output for every line:
- If the tax year being reconciled is **2025**, basis reporting was not mandatory for any digital asset disposition under IRS transition relief — treat the line as **noncovered for broker-basis-reporting purposes** regardless of acquisition date or custody history, and say so. Custody-chain analysis below does not apply to 2025 lines.
- For tax year **2026 and later**: a disposition is **Covered** only if (a) the asset was acquired on or after **January 1, 2026**, AND (b) the client ledger shows continuous custody at one broker from acquisition to disposition with no transfer-in from another platform or wallet in between. State both the date basis and the custody basis for the call.
- If the asset was acquired **before** January 1, 2026, it is **Noncovered** on the acquisition-date test alone — state this plainly and do not evaluate custody for these lines; the date test already resolves them.
- If the asset was acquired on/after January 1, 2026 but a transfer-in from another platform or wallet appears between acquisition and disposition, do **not** default to either Covered or Noncovered. Flag the line `[NEEDS REVIEW: acquisition/custody chain unclear — transfer-in from <platform/address> on <date> breaks presumed single-broker custody; confirm whether this was the client's own lot moved with custody intact or a differently-sourced lot]` — **unless** a transfer statement or broker confirmation has been provided and is cited that affirmatively documents an unbroken chain of beneficial ownership, in which case apply the (a)/(b) test and cite that statement.
- Only classify a line **Noncovered on custody grounds** (distinct from the acquisition-date test above) when the record affirmatively establishes the chain broke — e.g., a transfer statement or ledger note stating the transfer was itself a taxable disposition, a change in beneficial owner, or a confirmed unrelated-origin deposit. Absent that affirmative evidence, an unexplained transfer-in is a flag (previous bullet) — never a silent classification in either direction.

### Step 6 — Resolve or Flag Basis

For each matched or partially matched line, work through these sub-steps in order:

1. **Reported-vs-ledger comparison (mandatory for every line — not optional, not just a fallback check).** Determine whether the 1099-DA reports a basis amount, and separately whether a ledger-derived basis can be computed from the acquisition lot (sub-steps 2–4 below). Whenever a figure exists on *either* side, show it; whenever figures exist on *both* sides, show both the reported figure and the ledger-derived figure side by side with the dollar delta — **every time**, even when they appear close. Never carry the broker-reported figure forward without performing and displaying this comparison. If the two figures match exactly (within ordinary rounding), state that they reconcile. If they differ, flag `[NEEDS REVIEW: reported basis $X vs. ledger-derived basis $Y, delta $Z — confirm correct figure before filing]`. Use the broker-reported figure in Section 6 totals when one exists (it is what was reported to the IRS and drives CP2000 matching), carrying the flag forward for preparer attention — a flagged delta alone does not require excluding the line from Section 6 (exclusion is reserved for the cases in Step 9).
2. **Lot-balance check.** For the asset and lot-identification method the client has stated (default to FIFO if none is stated), build a running per-asset lot ledger from every acquisition and disposal in the normalized ledger, in chronological order, tracking the remaining quantity per lot after each disposal. Before treating any disposition's basis as resolved, confirm the disposed quantity does not exceed the quantity remaining in the identified lot(s) as of that date. If a disposal's quantity exceeds the available lot balance, flag `[NEEDS REVIEW: quantity shortfall — <qty> <asset> sold <date> exceeds remaining lot balance of <qty>; source of the shortfall quantity not established in provided records]`. Do not accept an unsupported claim (in a ledger note or elsewhere) that the excess belongs to a "separate" or "different" position unless a source acquisition transaction for that separate position is itself cited from the provided ledger — an unverified label is not a source record.
3. **Acquisition found, cost absent.** If an acquisition transaction for the disposed lot exists in a provided ledger but lacks a price, subtotal, or total (e.g., only quantity and a fee are shown), cite that acquisition transaction and set the resolved basis to `[NEEDS REVIEW: acquisition found (<platform>, <date>, <qty>) but cost not in export — obtain from platform statement]`. Never compute, estimate, or infer a cost figure that is not present in the data provided.
4. **No acquisition found.** If no acquisition transaction can be found in any provided ledger for a line with blank or absent basis, do not default to zero or omit the line — flag it per the Auditability block below. This is a basis-column flag; it does not change the line's match status from Step 3 if a disposition was found.

### Step 7 — Flag Suspected Transfer Misclassifications

Cross-reference the 1099-DA Line Register against the transfer-in/transfer-out pairs identified in Step 2. If a 1099-DA line's asset, quantity, and date align with what looks like a same-owner wallet-to-wallet or exchange-to-exchange transfer rather than a sale to a third party, flag it as a suspected misclassification rather than accepting it as a taxable disposition or silently excluding it. If the supporting transfer pair was itself only **inferred** (per Step 2), carry that `[NEEDS REVIEW: transfer pair inferred...]` label into this flag rather than treating the pair as settled fact.

### Step 8 — Note Wash-Sale-Adjacent Patterns (Informational Only)

Digital assets are not currently subject to the IRC §1091 wash sale disallowance rule. Do not disallow or adjust any loss on that basis. If the ledger shows a loss sale followed by a repurchase of the same asset within 30 days, note the pattern informationally (e.g., "loss sale followed by repurchase within 30 days — no current wash-sale disallowance applies, but confirm no legislative change for the filing year before relying on this") — never apply a disallowance computation.

### Step 9 — Produce the Reconciliation Workpaper

Assemble the full output per the Output Format below, including a Form-8949-ready summary that **excludes** from its totals any line with unresolved match status (no source disposition found), unresolved covered/noncovered status, or wholly unresolved basis (no reported figure and no ledger figure) — and states exactly which lines were excluded and why. A flagged reported-vs-ledger delta (Step 6.1) or an informational wash-sale-adjacent note (Step 8) does not, by itself, require exclusion.

---

## Output Format

```
1099-DA MULTI-PLATFORM RECONCILIATION WORKPAPER
================================================
Client:              [from input]
Tax Year:            [from input]
Broker(s) issuing 1099-DA: [list]
Platforms in client ledger: [list — flag any known platform missing]
Prepared:            AI-assisted draft — requires preparer review before Form 8949 is finalized

──────────────────────────────────────
SECTION 1 — 1099-DA LINE REGISTER
──────────────────────────────────────
| Line # | Broker | Asset | Date Acquired | Date Sold | Proceeds | Basis Reported? | Basis Amount |
|--------|--------|-------|---------------|-----------|----------|------------------|--------------|
| ...    | ...    | ...   | ...           | ...       | ...      | Y/N              | ...          |

──────────────────────────────────────
SECTION 2 — LINE-LEVEL MATCH TABLE
──────────────────────────────────────
| Line # | Match Status | Source Platform | Source Citation | Client Qty | 1099-DA Qty/Proceeds | Covered/Noncovered | Governing Rule Cited | Reported Basis | Ledger-Derived Basis | Resolved Basis (used in Sec. 6) | Basis Source / Comparison Flag |
|--------|--------------|------------------|------------------|------------|-----------------------|----------------------|------------------------|-----------------|------------------------|-------------------------------------|----------------------------------|
| ...    | Matched/Partial match/No source disposition found | ... | ... | ... | ... | Covered/Noncovered/[NEEDS REVIEW] | [rule text cited] | [$ or —] | [$ or NEEDS REVIEW] | [$ or NEEDS REVIEW] | [txn(s) cited; delta flagged if both figures present and differ] |

──────────────────────────────────────
SECTION 3 — FLAGGED ITEMS
──────────────────────────────────────
Total flagged items: [N]
[Every NEEDS REVIEW item from Sections 1–2, including: missing or cost-absent basis, unclear custody chains, inferred (unconfirmed) transfer pairs, internally inconsistent input figures, ledger dispositions not reported on any 1099-DA line (Step 4), and lot-balance shortfalls (Step 6.2) — each listed with the line/transaction reference, the specific gap, and what the preparer must supply or confirm]

──────────────────────────────────────
SECTION 4 — SUSPECTED TRANSFER MISCLASSIFICATIONS
──────────────────────────────────────
[Lines where the 1099-DA appears to have counted a same-owner transfer as a disposition, with the matching transfer-in/transfer-out pair cited, noting whether that pair was Confirmed or only Inferred]

──────────────────────────────────────
SECTION 5 — WASH-SALE-ADJACENT PATTERNS (INFORMATIONAL)
──────────────────────────────────────
[Loss-then-repurchase patterns noted; explicit statement that no disallowance was applied]

──────────────────────────────────────
SECTION 6 — FORM 8949 READY SUMMARY
──────────────────────────────────────
| Category (short-term/long-term, basis reported/not reported) | # Lines Included | # Lines Excluded (flagged) | Total Proceeds | Total Basis | Gain/(Loss) |
|---|---|---|---|---|---|
| ... | ... | ... | ... | ... | ... |

Excluded lines (not included in totals above, pending resolution): [list line numbers and reasons]
Ledger dispositions not matched to any 1099-DA line (Step 4) are not part of this summary pending confirmation — see Section 3.

──────────────────────────────────────
SECTION 7 — OPEN ITEMS CHECKLIST FOR PREPARER
──────────────────────────────────────
[Numbered list of every outstanding item that must be resolved before this workpaper can support a filed Form 8949]

DRAFT WORKPAPER — NOT A FILED TAX POSITION. REQUIRES PREPARER REVIEW, CLIENT CONFIRMATION OF UNRESOLVED ITEMS, AND SIGN-OFF BEFORE FORM 8949 IS COMPLETED.
```

---

## Auditability

- **Missing or cost-absent basis is never zero-filled or estimated.** A line with no acquisition record anywhere in the provided ledgers is marked `[NEEDS REVIEW: basis not reported and no acquisition record found — confirm with client/exchange history]`. A line where the acquisition *is* found but lacks a price/subtotal/total is marked `[NEEDS REVIEW: acquisition found (<platform>, <date>, <qty>) but cost not in export — obtain from platform statement]` and cites the acquisition transaction. Both are excluded from Section 6 totals.
- **Match status and basis status are tracked and reported separately — never conflated.** "No source disposition found" is used only when no sale/trade transaction exists for a line; a found disposition with an unresolved acquisition is reported as **Matched** with the basis column flagged, not as unmatched. A quantity/date mismatch on the disposition side is shown with both figures and marked `[NEEDS REVIEW: partial match — discrepancy of X]`.
- **Covered/noncovered calls always cite the specific governing rule applied** (the 2025 transition-relief rule, the pre-2026-acquisition-date rule, or the 2026-forward acquisition-date-plus-custody-chain rule, stated in full in Step 5) — never asserted without the rule text next to it. A transfer-in that leaves the custody chain unclear is marked `[NEEDS REVIEW: acquisition/custody chain unclear — ...]` rather than defaulted to covered or noncovered in either direction; "noncovered on custody grounds" is used only when the record affirmatively shows the chain broke.
- **Every matched row cites its source** — the 1099-DA line number plus the specific platform and transaction ID/row, or (when no ID exists in the export) platform + timestamp + export row number — so the preparer can trace every number back to both documents without re-deriving the match.
- **Reported-vs-ledger basis is compared and shown on every line where both figures exist, with the delta stated** — never silently carried forward from the broker figure alone and never silently replaced with the ledger figure. A nonzero delta is flagged `[NEEDS REVIEW: reported basis $X vs. ledger-derived basis $Y, delta $Z — confirm correct figure before filing]`.
- **Every ledger disposition is checked for a matching 1099-DA line, not just the reverse.** A disposition with no corresponding 1099-DA line is flagged `[NEEDS REVIEW: disposition not reported on any 1099-DA line — confirm reporting]`, even when a ledger note offers an unverified explanation for why it's supposedly excluded.
- **Lot quantities are tracked, not assumed sufficient.** A disposal whose quantity exceeds the remaining balance of its identified lot(s) is flagged `[NEEDS REVIEW: quantity shortfall — ...]`, and an unverified "separate position" claim is never accepted as a substitute for a cited source acquisition record.
- **Transfer-in/transfer-out pairs are labeled Confirmed or Inferred, never presented as equally certain.** A pair resting only on matching quantity and timing (no shared address or statement) is labeled `[NEEDS REVIEW: transfer pair inferred from quantity and timing only — address not confirmed]`, and that label follows the pair into every later step (custody-chain calls, basis tracing, misclassification flags) that relies on it.
- **Internally inconsistent input figures are flagged, not silently resolved by picking one.** Two disagreeing figures for the same fact (fees, subtotals, totals) beyond ordinary rounding are shown side by side and marked `[NEEDS REVIEW: input figures conflict — ...]`.
- **Suspected transfer misclassifications are flagged, not resolved unilaterally** — `[NEEDS REVIEW: possible transfer misclassified as disposition — verify with broker before treating as a taxable sale]`, with the matching transfer pair cited (and its Confirmed/Inferred status noted).
- **CP2000 mismatch risk is reported as a factual observation, not a legal conclusion** — e.g., "Section 6 total proceeds differ from 1099-DA reported proceeds by $X on flagged lines; this delta is a known IRS automated-matching trigger" — the skill does not predict whether a notice will issue or advise on penalty exposure.
- **A running count of flagged items appears at the top of Section 3** (`Total flagged items: [N]`) so the preparer immediately sees how much of the reconciliation is unresolved rather than discovering it line by line.

---

## Constraints

- **Do not treat a blank or missing 1099-DA basis field as $0.** This is the single most common error this skill exists to prevent.
- **Do not assume a transfer between the client's own platforms is a taxable disposition, or assume it is definitely not one, without ledger evidence.** Flag ambiguous cases; do not resolve them by assumption in either direction.
- **Do not call a transfer-in/transfer-out pair "Confirmed" on quantity and timing alone.** Without a shared address or a transfer statement, label it "Inferred" and flag it; do not let an inferred pair quietly support a covered-status or basis conclusion as if it were settled fact.
- **Do not apply the wash-sale disallowance rule to digital asset losses.** It does not currently apply to digital assets; only note repurchase patterns informationally, explicitly labeled as not a disallowance.
- **Do not net, offset, or quietly absorb a proceeds/basis discrepancy between the 1099-DA and the client ledger.** Report the delta explicitly in the match table and in Section 6, even when the amounts are close.
- **Do not accept an unverified ledger note as grounds to exclude a disposition from the reconciliation.** A note claiming a sale belongs to "a separate position" or is otherwise exempt from matching must still be flagged and checked against the reverse-completeness and lot-balance steps — it is a claim to confirm, not a fact.
- **Do not let a disposal's quantity exceed its lot's available balance without flagging it.** A stated explanation for the excess is not a substitute for a cited source acquisition record.
- **Do not conflate "no disposition found" with "no acquisition found."** They are different columns with different meanings; mislabeling a matched-disposition/missing-basis line as "unmatched" is a reportable defect in this skill's own output.
- **Do not silently pick one of two conflicting input figures.** Flag the conflict and show both.
- **Do not fabricate transaction IDs, dates, wallet addresses, or basis figures not present in the provided inputs.** If a figure must come from somewhere not given, say so and ask for it rather than estimating silently. When no transaction ID exists in an export, cite platform + timestamp + export row number instead of inventing an ID.
- **Do not finalize or imply a filed-ready Form 8949 position.** This is a reconciliation workpaper for preparer review; every output must carry the draft/review-required labeling shown in the Output Format.
- **Do not give legal advice on penalty exposure, audit strategy, or whether to file an amended return.** Limit commentary on CP2000 risk to the factual mismatch observation described in Auditability.
- **Do not silently drop a platform the client is known to use but did not provide an export for.** State it is missing and that the reconciliation is incomplete without it.
