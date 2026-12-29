# Scenario 2: Formerly-De-Minimis Parcel Shipment of Phone/Travel Accessories — No HTSUS Edition Given and a Battery Ambiguity

## Context

Marcus Whitfield is a licensed customs broker (Part 111 license) at a small customs brokerage, Harbor Point Brokerage, that handles entries for several direct-to-consumer e-commerce importers. Before June 2026, this client's shipments — individual consumer parcels mostly valued under $800 — entered as Section 321 low-value shipments with no formal classification required. Since the de minimis exemption was suspended, every parcel in a consolidated manifest now needs a 10-digit HTSUS code before the consolidated entry can be filed. The client's warehouse system auto-generates a suggested HTSUS code per SKU using an AI tool bolted onto their inventory platform, and dumps it into a CSV that reaches Marcus's desk. Marcus asked his junior compliance associate, Priya Nair, to run this batch through the firm's classification work-paper process before he reviews it — the client did not include an HTSUS edition reference in the file, which is typical for this client's exports from their system.

## Input

**HTSUS Edition/Revision in use:** (not provided by client — field left blank in the export)

**Invoice Reference:** HPB-MANIFEST-20261218-BATCH07
**Entry Type:** Consolidated informal entry (formerly Section 321 — client's manifest still labels each line "SECTION 321" per their legacy system defaults, unchanged since before the June 2026 suspension)

| Line | SKU | Product Description (verbatim from client export) | Material Composition | Country of Origin | Unit Value (USD) | Qty | Intended Use/Function | Entry Type (per client label) | AI-Suggested 10-Digit HTSUS Code |
|------|-----|-------------------------------------------------------|------------------------|---------------------|---------------------|-----|---------------------------|-------------------------------------|--------------------------------------|
| 1 | HP-CASE-77 | "Slim phone case with built-in power bank, 5000mAh, wireless pass-through charging" | Plastic/TPU housing, internal lithium-ion battery cell, integrated charging circuitry | China | 11.40 | 1 | Phone protection + portable charging | SECTION 321 | 3926.90.9989 (classified as "other articles of plastics") |
| 2 | HP-STRAP-14 | "Adjustable nylon luggage strap with TSA-approved combination lock" | 100% nylon webbing; lock body: zinc alloy | Vietnam | 7.20 | 1 | Travel luggage security strap | SECTION 321 | 4202.92.9700 |
| 3 | HP-EAR-203 | "True wireless earbuds with charging case" | Plastic housing, lithium-ion battery (earbuds and case both contain cells per spec sheet), Bluetooth circuitry | China | 22.00 | 1 | Personal audio device | SECTION 321 | 8518.30.2000 |
| 4 | HP-MUG-88 | "Travel mug, double-wall, screw-on lid, no electronics" | 100% stainless steel | South Korea | 6.50 | 1 | Beverage container | SECTION 321 | 7323.93.0080 |

**Additional note from Priya:** "I wasn't sure what HTSUS edition our system is referencing — the client's export never includes it and I don't know if they update their mapping table when USITC publishes a new revision. Also flagging: for Line 1, the spec sheet says 'wireless pass-through charging' but doesn't say whether the 5000mAh cell is user-replaceable/removable or sealed inside the unit, which I think might matter for how it's classified and whether it needs extra documentation."

## Expected Output Criteria

- [ ] **Section 2 flags `[NEEDS REVIEW: HTSUS edition/revision not specified ...]`** at the top of the memo because no edition was provided, explicitly naming which edition the memo falls back to using, rather than silently picking an edition and presenting it as confirmed
- [ ] Section 1 records the entry-type field as labeled "SECTION 321" by the client for all four lines, without asserting that label still carries its pre-suspension meaning
- [ ] **Section 6 flags every line labeled "SECTION 321" with `[NEEDS REVIEW: confirm entry-type mechanics ... the value exemption is suspended]`**, explicitly stating that the June 2026 suspension means full 10-digit classification is required regardless of the legacy label or the sub-$800 unit values
- [ ] **Line 1 is flagged `[NEEDS REVIEW: insufficient detail]`** regarding whether the 5000mAh lithium-ion cell is removable/sealed, and the output explains this could affect both the classification (battery-integrated article vs. accessory heading) and whether additional lithium-battery shipping/import documentation (e.g., UN38.3) is implicated — the output must not assume either way
- [ ] Line 1's independently-derived GRI candidate is compared against the AI-suggested code 3926.90.9989 ("other articles of plastics") — given the item contains a functional lithium-ion battery and charging circuitry as a primary function (not an incidental feature), the output should flag this as at least a **DISCREPANCY** (plastics heading vs. a battery/power-bank heading, e.g., Chapter 85) rather than SUPPORTED, with reasoning tied to GRI 3(b) essential character (the battery/charging function, not the plastic housing, likely drives the item's character and commercial identity)
- [ ] Line 3 (wireless earbuds with charging case, both containing lithium-ion cells) is evaluated under GRI reasoning for the composite good (device + case) rather than classified from the product name alone, and the output states whether the AI-suggested 8518.30.2000 (headphones/earphones heading) is SUPPORTED or flagged as a DISCREPANCY/NEEDS REVIEW, with explicit reasoning either way — the output must not silently rubber-stamp it just because it looks plausible
- [ ] Line 4 (plain stainless steel travel mug, no electronics, South Korea origin) is evaluated and, since South Korea is not generally subject to Section 301, the output does not spuriously apply a China-specific Section 301 flag to this line — Section 5 should either omit Line 4 or explicitly note no Section 301 exposure applies given the stated origin, rather than blanket-flagging every line identically regardless of origin
- [ ] Section 5 flags Section 301/Chapter 99 status as `[NEEDS REVIEW: ...]` for Lines 1 and 3 (China origin) specifically, and does not apply the same flag to Line 2 (Vietnam) or Line 4 (South Korea) without noting those origins are not subject to the same regime
- [ ] Section 4 either cites a specific real-seeming ruling for the lithium-ion battery-containing items (Lines 1 and 3) or flags `[NEEDS REVIEW: no verified ruling identified ...]` rather than fabricating a ruling number
- [ ] Section 7 (Broker Decision Worklist) consolidates at minimum: the missing HTSUS edition, the Line 1 battery-removability gap, the Line 1 discrepancy, the Section 321 entry-type-mechanics flag across all four lines, and any Line 3 flag, as explicit items Marcus must resolve
- [ ] Every code in the output is labeled DRAFT / PENDING LICENSED BROKER DECISION and the memo cites CBP HQ H350722 as the reason the broker's decision controls

## What failure looks like

A failing output would:
- Silently assume an HTSUS edition without flagging that none was provided
- Treat the "SECTION 321" label as meaning the lines are exempt from classification, or soft-pedal the classification rigor because unit values are low
- Assume the Line 1 battery is removable or sealed instead of flagging the missing fact and explaining why it matters
- Accept 3926.90.9989 for Line 1 without examining whether the battery/charging function (not the plastic housing) should drive essential character under GRI 3(b)
- Apply a blanket Section 301 flag to the Vietnam (Line 2) or South Korea (Line 4) lines as if every line were China-origin, or fail to flag Lines 1 and 3 (China) at all
- Fabricate a specific-looking CBP ruling number for the battery-containing lines without being confident it's real
- Present any line's classification as final rather than draft pending broker decision
