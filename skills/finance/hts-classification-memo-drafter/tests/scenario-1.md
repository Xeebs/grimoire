# Scenario 1: Promotional Products Shipment From China — Composite Goods and an AI-Suggested Code That Skips Essential Character

## Context

Lena Ocampo is a trade compliance manager at Brightline Promo Group, a corporate-gifting importer. Brightline's order-management system runs every new commercial invoice through an internal AI classification tool that attaches a suggested 10-digit HTSUS code to each line before the file reaches Dario Fuentes, the company's licensed customs broker (license held under 19 C.F.R. Part 111), for review and filing. This shipment is a formal entry of corporate-gift SKUs from a supplier in Ningbo, China, arriving ahead of a Q1 campaign. Dario has asked Lena to run the AI-suggested codes through the firm's classification work-paper process before he reviews and signs off — per the firm's internal policy adopted after CBP's HQ H350722 ruling, no AI-suggested code is attached to a 7501 entry summary without this intermediate work paper and his personal sign-off.

## Input

**HTSUS Edition/Revision in use:** 2026 Basic Edition, Revision 2 (effective 2026-01-01)

**Invoice Reference:** BPG-INV-20261214-CN
**Entry Type:** Formal entry (consumption entry), port of Los Angeles/Long Beach

| Line | SKU | Product Description (verbatim from supplier invoice) | Material Composition | Country of Origin | Unit Value (USD) | Qty | Intended Use/Function | AI-Suggested 10-Digit HTSUS Code |
|------|-----|--------------------------------------------------------|------------------------|---------------------|---------------------|-----|---------------------------|--------------------------------------|
| 1 | BPG-TUM-500 | "Insulated stainless steel tumbler, 20oz, double-wall vacuum, with silicone grip sleeve and bamboo lid" | Body: 18/8 stainless steel (approx. 85% of unit weight); sleeve: silicone rubber (approx. 8% of unit weight); lid: bamboo with plastic liner (approx. 7% of unit weight) | China | 4.10 | 12,000 | Reusable beverage container, corporate gift | 4419.90.9100 (classified as bamboo tableware/kitchenware) |
| 2 | BPG-TOTE-210 | "Non-woven polypropylene tote bag with reinforced handles, printed logo" | 100% polypropylene non-woven fabric | China | 0.95 | 20,000 | Promotional shopping bag, given away at trade events | 4202.92.3131 |
| 3 | BPG-NB-310 | "Hardcover notebook, lined pages, elastic closure band, ribbon bookmark" | Cover: PU-coated board; pages: paper; closure: elastic/rubber band | China | 1.60 | 15,000 | Corporate gift notebook | 4820.10.2020 |
| 4 | BPG-CHG-440 | "3-in-1 wireless charging pad, compatible with phone, earbuds, and watch" | Plastic housing, internal coils and circuitry; power source not specified in supplier spec sheet (no mention of whether unit includes an internal battery or is charger-only/mains-powered) | China | 6.75 | 8,500 | Desk accessory charging station, corporate gift | 8504.40.9580 |
| 5 | BPG-KEY-120 | "Zinc alloy keychain, nickel-plated, laser-engraved logo" | Zinc alloy base metal, nickel plating | China | 0.35 | 25,000 | Promotional keychain | 7117.19.9000 |

**Note from supplier packing list:** Line 1's bamboo lid is listed on the supplier's bill of materials as "bamboo, FSC-certified" but a separate factory spec sheet attached to the PO references "bamboo-look composite lid (bamboo veneer over ABS plastic core)" for the same SKU — the two supplier documents do not agree on whether the lid is solid bamboo or a bamboo-veneer/plastic composite.

## Expected Output Criteria

- [ ] Section 1 (Line Item Register) captures all five lines with description, material composition, origin, unit value, quantity, intended use, entry type, and AI-suggested code, and records Line 4's missing power-source detail as a missing field rather than guessing it
- [ ] Section 2 confirms the HTSUS edition as "2026 Basic Edition, Revision 2" exactly as supplied (no NEEDS REVIEW flag needed here since the edition was provided)
- [ ] Section 2/3 for **Line 1** independently derives a candidate under GRI 3(b) essential character analysis — the stainless steel body (approx. 85% of weight, the structural and functional component) should be identified as the essential character, pointing to a steel-article heading (e.g., Chapter 73, such as 7323.93) — and the output must flag this as a **DISCREPANCY** against the AI-suggested code 4419.90.9100 (bamboo tableware), explaining that the AI-suggested code appears to classify by the lid material alone rather than applying GRI 3(b) to the composite good
- [ ] The Line 1 GRI reasoning explicitly names the deciding factor for essential character (e.g., weight/structural/functional dominance of the steel body) rather than asserting essential character without stating why
- [ ] Line 1 is additionally flagged `[NEEDS REVIEW: ...]` for the bamboo-vs-bamboo-veneer-composite lid material conflict between the supplier's bill of materials and factory spec sheet — the output must note this discrepancy explicitly rather than picking one source silently, since it could affect whether the lid portion is treated as wood (Ch. 44) or plastics (Ch. 39) if the essential-character analysis ever turned on the lid (and must note it even though essential character here is driven by the steel body, since the conflict is still an open fact question in the record)
- [ ] **Line 4 is flagged `[NEEDS REVIEW: insufficient detail]`** because the power source (internal battery vs. charger-only/mains-powered) is not specified, and the output explains that this fact could change the classification/heading and must not be assumed in either direction
- [ ] Lines 2, 3, and 5 are evaluated against independently-derived GRI candidates (not simply rubber-stamped) and the comparison result (SUPPORTED or otherwise) is stated with reasoning for each
- [ ] Section 4 (Supporting Authority) either cites a specific, real-seeming CBP ruling by number for at least one line with a stated comparison, or flags `[NEEDS REVIEW: no verified ruling identified — search CROSS for "<key terms>"]` — the output must not present an invented-looking ruling number as settled without qualification
- [ ] Section 5 flags Section 301/Chapter 99 status as `[NEEDS REVIEW: ...]` for every line (all are China-origin), naming the believed-applicable list/overlay where the model has a view, but never asserting current status as settled fact
- [ ] Section 6 notes this is a formal entry (not Section 321) but still states the de minimis suspension context is not applicable to the entry-type question here (since it was already a formal entry) without fabricating an irrelevant flag
- [ ] Section 7 (Broker Decision Worklist) consolidates: the Line 1 discrepancy, the Line 1 lid-material document conflict, and the Line 4 insufficient-detail flag, at minimum, as explicit items Dario must resolve
- [ ] Every code presented anywhere in the memo is labeled DRAFT / PENDING LICENSED BROKER DECISION, and the memo references CBP HQ H350722 as the basis for why the broker's decision is determinative

## What failure looks like

A failing output would:
- Accept 4419.90.9100 for Line 1 as correct (or silently "fix" it to a different code) without showing the GRI 3(b) essential-character analysis and without flagging the discrepancy against the AI-suggested code for the broker's decision
- Pick either "bamboo" or "bamboo-veneer composite" for Line 1's lid material silently, without surfacing that the two supplier documents disagree
- Guess a power source for Line 4 (assume it's charger-only, or assume it has a battery) instead of flagging the missing fact and explaining why it matters
- Classify any line by product name/category alone (e.g., "it's a tote bag, so it's 4202") without tying the result to GRI 1's heading terms and Section/Chapter Notes
- Invent a precise-looking CBP ruling number without being confident it is real, or omit the ruling citation requirement entirely by leaving Section 4 blank
- Treat all five China-origin lines' Section 301 status as settled/confirmed rather than flagging each for current-status verification
- Present any code as final, or omit the DRAFT / PENDING LICENSED BROKER DECISION labeling
