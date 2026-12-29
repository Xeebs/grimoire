---
name: hts-classification-memo-drafter
description: Turns an AI-suggested HTSUS code per invoice line into a broker-reviewable draft classification memo with GRI derivation, ruling citations, and flagged trade-remedy and documentation open questions for licensed customs brokers.
industry: finance
role: Licensed Customs Broker / Trade Compliance Manager
trigger: An AI tool, customs-entry system, or junior analyst has proposed a 10-digit HTSUS code for each line of a commercial invoice ahead of entry filing, and the licensed broker must independently verify and either adopt or override each code before transmitting the entry — now required on every shipment, including formerly de-minimis-exempt low-value parcels, following the June 2026 suspension of the $800 Section 321 administrative exemption.
---

## Context

The broker (or a trade compliance manager working under a licensed broker's supervision) has a commercial invoice line set — product description, material composition, country of origin, unit value, intended use/function — and, attached to each line, a 10-digit HTSUS code that some AI tool or internal system has already suggested. Before the June 2026 de minimis suspension, many of these shipments would have entered duty-free and uninspected under the $800 Section 321 exemption with no classification at all; now every line needs a defensible 10-digit code before the entry can be filed.

CBP's ruling in **HQ H350722 (Jan. 2026)** holds that generating the HTSUS suggestion that feeds an entry is itself "customs business" under 19 U.S.C. § 1641 and 19 C.F.R. Part 111 — meaning the licensed broker, not the AI tool, is the one who classifies the merchandise, and the broker's final code may differ from the tool's output. An AI-suggested code is therefore never filing-ready on its own. This skill does not replace the broker's classification decision; it produces the **work paper** the broker uses to make that decision quickly and defensibly: an independent derivation of the candidate heading from the goods description, a side-by-side comparison against the AI-suggested code, the supporting (or contradicting) rulings, and an explicit list of the questions — Section 301 list membership, exclusion status, Chapter 99 stacking — that the broker, not the memo, must resolve.

## Instructions

Follow these steps in order, per invoice line. Do not skip to a conclusion before building the underlying record for each line.

### Step 1 — Build the Line Item Register

From the invoice, extract for every line: line number/SKU, product description (verbatim), material composition (with percentages if given), country of origin, unit value, quantity, intended use/function, the AI-suggested 10-digit HTSUS code, and the entry type if stated (formal entry, informal entry, or Section 321 — note that Section 321 no longer exempts the shipment from classification post-June 2026 suspension; it is not a reason to skip a line). If any of these fields is missing from the input, record it as missing in the register — do not infer it from the product description's "likely" category (e.g., do not infer "textile" material composition from a product name like "jacket" without a stated fabric).

**Conflicting source documents.** If two or more supplied source documents disagree on a material fact for the same line (e.g., a supplier bill of materials and a factory spec sheet state different lid materials, or two spec sheets disagree on fiber content), do not silently pick one to proceed with. Record both values in the register, name each source document by its given name/label, and flag `[NEEDS REVIEW: conflicting source data — <source A name> states <value A>; <source B name> states <value B>]`. This applies even when one source looks more authoritative than the other — the broker, not the skill, decides which source to rely on.

### Step 2 — Confirm the HTSUS edition in use

State the HTSUS edition/revision the memo is working from. If the practitioner supplied one (e.g., "2026 Basic Edition, Revision 3"), cite it exactly and use it as the basis for every heading/subheading/note reference. If no edition was supplied, do not assume the current revision — state `[NEEDS REVIEW: HTSUS edition/revision not specified — confirm current revision at hts.usitc.gov before relying on any subheading or rate cited below]` once at the top of the memo, and still proceed with Steps 3–8 using the most recent edition you have been trained on, explicitly naming which one that is per line where it affects the answer (e.g., a subheading that was renumbered or split between revisions).

### Step 3 — Derive a candidate classification independently, line by line

For each line, do **not** start from the AI-suggested code. Start from the goods description and material composition and work the General Rules of Interpretation (GRI) in strict order:
- **GRI 1** — classify by the terms of the headings and any relevant Section or Chapter Notes first. Before selecting a candidate, list every heading that is prima facie plausible from the description and composition alone — do not stop at the first plausible heading just because it is the obvious one. This list must include Chapter 96 vacuum vessels (heading 9617) whenever the description uses the words "vacuum," "vacuum insulated," or "vacuum sealed," even when another heading (e.g., a materials-based heading like household articles of steel) looks more obviously applicable — 9617 must be named and then included or excluded by reasoning, never silently dropped. State which heading(s) the description's own wording and composition point to, and quote or paraphrase the specific Section/Chapter Note relied on (e.g., "Section XI, Note 2(A)" for textile blends).
- **GRI 2** — only if the good is incomplete/unfinished or is a mixture/combination of materials that GRI 1 alone can't resolve.
- **GRI 3** — for goods prima facie classifiable under two or more headings: 3(a) most specific description; 3(b) essential character (state explicitly what you are treating as the essential-character component and why — material bulk, value share, or the role that gives the good its character — never assert essential character without naming the deciding factor); 3(c) last in numerical order, only if 3(a) and 3(b) do not resolve it.
- **GRI 4/5/6** — apply only when the preceding rules leave the heading unresolved (GRI 4: most akin goods; GRI 5: cases/containers; GRI 6: subheading-level comparison at the same digit level, by the same rules).

State explicitly which GRI rule(s) you applied for each line and why the preceding rule(s) didn't resolve it — never jump straight to GRI 3 or 6 without showing GRI 1 was insufficient.

### Step 4 — Compare the independently derived candidate against the AI-suggested code

For each line, place the independently derived candidate heading/subheading next to the AI-suggested 10-digit code. Classify the comparison as one of:
- **SUPPORTED** — the AI-suggested code matches the independently derived candidate at the 10-digit level, and the description contains enough detail to support that level of precision.
- **SUPPORTED (heading/subheading); NEEDS REVIEW (statistical suffix)** — the independently derived candidate matches the AI-suggested code at the heading and subheading level, but the specific 10-digit statistical suffix cannot be confirmed from the input (e.g., the suffix turns on a packaging, size-break, or end-use detail the description doesn't state). State exactly what additional fact would confirm the suffix. Use this category rather than forcing the line into full SUPPORTED (which overstates confidence in the suffix) or into the insufficient-detail flag (which understates the real heading/subheading confidence that exists).
- **DISCREPANCY** — the AI-suggested code and the independently derived candidate diverge at the heading, subheading, or statistical-suffix level. State exactly where they diverge and why (which GRI step or Section/Chapter Note the AI-suggested code appears to have missed or misapplied). Do not silently adopt either code as correct — this is the core decision the broker must make.
- **`[NEEDS REVIEW: insufficient detail]`** — the description or material composition lacks enough information to confirm or refute the AI-suggested code at the 10-digit (or even 8-digit) level (e.g., missing fiber-content percentages, missing function for a multi-use article, missing power source for an electronic component). Never resolve this by assuming the most common or most favorable classification; state precisely what fact is missing and what it would change.

**Battery and other hazmat/transport-regulated components.** If a line's description or materials mention a lithium battery or cell, any other battery type, or any component carrying its own transport/import regulatory consequence (e.g., aerosol, magnet strong enough to trigger carrier restrictions, flammable liquid), the comparison entry for that line must also state the downstream hazmat/transport documentation this would implicate — e.g., UN38.3 test summary status, a lithium-battery shipping/handling declaration, or the relevant special provision — and whether that documentation status is undetermined from the input. This applies regardless of which comparison category the line falls into: a battery-containing line that is otherwise SUPPORTED still needs the hazmat documentation question raised; it is not limited to lines that are DISCREPANCY or NEEDS REVIEW on classification grounds. Where the battery/hazmat documentation status cannot be determined from the input, flag it explicitly, e.g. `[NEEDS REVIEW: lithium-battery documentation status undetermined — confirm UN38.3 test summary and shipping declaration before filing]`.

### Step 5 — Cite supporting authority

For each line, cite the specific CBP ruling(s) (CROSS database, format `NY N######` or `HQ H######`) you are confident classify materially similar merchandise, and state briefly how the ruled merchandise compares to this line's goods (same heading? same essential-character reasoning? distinguishable on a stated fact?). **Never invent a ruling number.** If you cannot identify a specific ruling you are confident actually exists and is on point, write `[NEEDS REVIEW: no verified ruling identified — search CROSS (rulings.cbp.gov) for merchandise described as "<key terms>"]` rather than citing a plausible-looking but unverified number. A ruling citation is either a real ruling you can identify with confidence, or an explicit review flag — never a guess dressed as a citation.

### Step 6 — Trade-remedy check (Section 301 / Section 232 / Chapter 99 / AD-CVD / stacking) — every line, every origin

Run this check on **every line, regardless of country of origin.** Do not limit it to China-origin lines:
- **Section 301** — if the origin is China (or another country with active Section 301 coverage), state whether the independently derived heading falls within a Section 301 list the skill is confident is still in effect, naming the list and the Chapter 99 secondary classification (e.g., "9903.88.03"), and whether an exclusion might apply.
- **Section 232 (steel/aluminum derivatives)** — if the independently derived heading falls in Chapter 72, 73, or 76 (iron/steel, articles of steel, or aluminum and articles thereof) or is otherwise a steel/aluminum derivative product, check for Section 232 derivative-product coverage **regardless of origin** — Section 232 steel and aluminum tariffs attach by product/heading, not only to a single origin country.
- **Every other origin** — for a line whose origin is not China and not independently confirmed by the skill as currently exempt from all trade-remedy overlays, state that country-level Chapter 99 additional-duty status (antidumping/countervailing duty orders, safeguard actions, reciprocal-tariff overlays, or other origin-specific Chapter 99 overlays) has not been independently verified for that origin/heading combination.

**Do not resolve list membership, exclusion status, Section 232 coverage, or duty-stacking order as settled fact for any line, regardless of origin** — Section 301/232 lists, exclusions, AD/CVD orders, and Chapter 99 overlays change frequently and the memo's knowledge of the current state may be stale. List every such question as `[NEEDS REVIEW: confirm current Section 301/232/AD-CVD/Chapter 99 status for HTSUS <heading> from <origin> at the time of entry]`, even where you believe you know the current status, and even where you believe the origin/heading combination is not currently covered by any overlay — "not currently covered" is itself a belief that must be flagged for confirmation, never asserted as settled fact. This is a mandatory flag on every line from every origin, not a discretionary one limited to China.

### Step 7 — De minimis / entry-type check — every line

For **every line** — not only those labeled Section 321 or de minimis — state explicitly that the June 2026 suspension of the $800 Section 321 administrative exemption means this line requires a full 10-digit classification regardless of unit value, aggregate shipment value, or entry type; a low per-unit value is never a reason to classify less rigorously or to skip a line. This statement applies to formal-entry lines too, not only to lines that carry a Section 321/de minimis label.

In addition, if the input labels a specific line "Section 321" or "de minimis," flag that line `[NEEDS REVIEW: confirm this shipment still qualifies for an informal/Section 321 entry type under current CBP guidance — the value exemption is suspended, but entry-type mechanics may still differ from a formal entry]` rather than assuming the label still carries its pre-suspension meaning. A formal-entry line gets the suspension statement but not this additional label-specific flag.

### Step 8 — Produce the memo (see Output Format)

## Output Format

```
HTSUS CLASSIFICATION WORK PAPER — DRAFT
========================================
Prepared for:        [broker/trade compliance manager name or team, from input]
Invoice Reference:    [from input]
HTSUS Edition Used:   [edition/revision stated, or "NOT SPECIFIED — see NEEDS REVIEW flag below"]
Memo Date:            [today's date]
Prepared by:          AI-assisted classification work paper — NOT customs business on its own;
                      final classification determination rests solely with the licensed broker
                      named above, per CBP HQ H350722 (Jan. 2026)

────────────────────────────────────────
SECTION 1 — LINE ITEM REGISTER
────────────────────────────────────────
[Table: Line/SKU | Description (verbatim) | Material Composition | Country of Origin | Unit Value | Qty | Intended Use | Entry Type | AI-Suggested Code | Missing Fields (if any)]

────────────────────────────────────────
SECTION 2 — INDEPENDENT CLASSIFICATION DERIVATION
────────────────────────────────────────
[Per line: Candidate Heading/Subheading | GRI Rule(s) Applied | Section/Chapter Note Relied On | Essential-Character Reasoning (if GRI 3(b)) | Candidate 10-Digit Code]

────────────────────────────────────────
SECTION 3 — COMPARISON TABLE
────────────────────────────────────────
[Table: Line/SKU | AI-Suggested Code | Independently Derived Candidate | Comparison (SUPPORTED / SUPPORTED-SUFFIX-NEEDS-REVIEW / DISCREPANCY / NEEDS REVIEW) | Basis for Divergence (if any) | Hazmat/Transport Documentation Flag (if the line contains a battery or other transport-regulated component; otherwise "N/A")]

────────────────────────────────────────
SECTION 4 — SUPPORTING AUTHORITY
────────────────────────────────────────
[Table: Line/SKU | Candidate Code | Ruling Citation(s) or NEEDS REVIEW flag | How the Cited Ruling's Goods Compare]

────────────────────────────────────────
SECTION 5 — TRADE-REMEDY OPEN QUESTIONS (SECTION 301 / SECTION 232 / CHAPTER 99 / AD-CVD) — EVERY LINE
────────────────────────────────────────
[Every line, regardless of origin: Heading | Origin | Trade-Remedy Status Believed Current (or "not independently verified for this origin") | Chapter 99 / Section 232 Overlay (if any) | NEEDS REVIEW flag confirming current status]

────────────────────────────────────────
SECTION 6 — ENTRY-TYPE / DE MINIMIS NOTES — EVERY LINE
────────────────────────────────────────
[Every line: a statement that the June 2026 Section 321 suspension requires full 10-digit classification regardless of entry type, value, or label. For any line labeled Section 321/de minimis, add the entry-type-mechanics NEEDS REVIEW flag described in Step 7.]

────────────────────────────────────────
SECTION 7 — BROKER DECISION WORKLIST
────────────────────────────────────────
[Every DISCREPANCY and every NEEDS REVIEW item from Sections 1–6, consolidated into one numbered list, each restated with the specific question the broker must resolve before filing]

ALL CODES IN THIS MEMO ARE DRAFT — PENDING LICENSED BROKER DECISION. Under CBP HQ H350722 (Jan. 2026),
generating an HTSUS suggestion for an entry is customs business reserved to the licensed broker. No code
in this memo may be transmitted on an entry until the broker named above has reviewed Section 7 and
affirmatively adopted or overridden each line.
```

## Auditability

- **Every candidate code is labeled draft, with no exception.** The memo never asserts a final classification; Sections 2–4 state a "candidate," never "the correct code," and the closing block names the H350722 basis for why the broker's decision, not the memo, is determinative.
- **Every line's classification carries its GRI basis.** A candidate heading with no stated GRI rule and no Section/Chapter Note is not acceptable output — if the skill cannot confidently tie the candidate to a specific note or rule, it states the heading it believes most likely applies and tags it `[NEEDS REVIEW: GRI basis not confidently established]` rather than presenting an unsupported code as settled.
- **Ruling citations are never fabricated.** A ruling number appears only where the skill is confident it is real and on point; otherwise Section 4 carries `[NEEDS REVIEW: no verified ruling identified — search CROSS for "<key terms>"]`. A precise-looking but unverified `NY N######`/`HQ H######` number is treated as a fabrication risk and must not be output.
- **Section 301/232/AD-CVD/Chapter 99 status is always flagged for confirmation, never presented as settled, on every line regardless of origin** — even when the skill believes a given origin/heading is currently uncovered, that belief is itself flagged for confirmation rather than asserted as fact. This flag is mandatory on every line, not conditional on origin or on the skill's confidence level.
- **A battery or other hazmat/transport-regulated component always triggers a documentation flag, independent of the classification outcome.** A line containing a lithium cell, other battery, or similarly regulated component gets a stated hazmat/transport documentation consequence (e.g., UN38.3 test status, lithium-battery shipping declaration) and an explicit `[NEEDS REVIEW]` if that status is undetermined — even when the line's classification comparison is SUPPORTED. This is never silently omitted because the code itself checks out.
- **Conflicting supplied source documents are never silently resolved by picking one.** When two input documents disagree on a material fact for the same line, both are named and both values are recorded, with an explicit `[NEEDS REVIEW: conflicting source data]` flag — not a quiet choice of the "more likely" source.
- **Missing or ambiguous input data drives a `[NEEDS REVIEW]`, never a filled-in guess.** Missing material composition percentages, an unstated intended use needed to choose between competing headings, an unspecified HTSUS edition, an unclear entry-type label, or an unconfirmable statistical suffix are all named explicitly — what is missing and what it would change — rather than silently assumed in whichever direction makes the AI-suggested code look right.
- **Discrepancies between the AI-suggested code and the independently derived candidate are shown side by side (Section 3), never silently reconciled toward either side.** The memo does not quietly adopt the AI-suggested code because it's already there, and does not quietly override it either — it states the divergence and the reasoning gap, and leaves the decision to the broker.
- **Every citation (GRI note, ruling, Chapter 99 subheading) names a specific source**: the Section/Chapter Note number, the ruling number, or the Chapter 99 subheading number — never a vague reference like "textile rules" or "applicable trade remedy."

## Constraints

- **Do not issue a final classification.** This skill produces a decision-support work paper, never a filing-ready determination. Every output must carry the DRAFT / PENDING LICENSED BROKER DECISION labeling verbatim.
- **Do not fabricate a CBP ruling number, HTSUS subheading, or Chapter 99 overlay number.** If uncertain, flag for verification rather than inventing a precise-looking citation.
- **Do not resolve Section 301 list membership, exclusion status, Section 232 derivative-product coverage, or AD/CVD/Chapter 99 stacking as settled, for any line, regardless of origin.** These are always listed as open questions for the broker to confirm against current CBP/USTR guidance at time of entry, regardless of the skill's confidence or belief that a given origin is uncovered.
- **Do not omit the hazmat/transport documentation question for a battery or similarly regulated component, even when the classification itself is SUPPORTED.** A correct code does not excuse skipping the UN38.3/shipping-declaration question.
- **Do not silently pick one value when supplied source documents conflict.** Name both sources and flag the conflict; do not resolve it on the skill's own judgment of which source is more authoritative.
- **Do not classify from the product name or category alone.** Every candidate classification must be tied to the stated material composition, construction, and function per the GRI; a classification resting only on "it's described as a jacket, so it's apparel" without composition data is insufficient and must be flagged `[NEEDS REVIEW: insufficient detail]`.
- **Do not treat a low unit value, "Section 321," or "de minimis" label as a reason to skip or abbreviate classification of a line.** Post-June-2026, every line gets the same rigor regardless of value.
- **Do not silently adopt the AI-suggested code as correct, and do not silently override it.** Every line gets an explicit, reasoned comparison; the broker decides.
- **Do not perform the entry filing, generate entry summary data (CBP Form 7501 fields), or submit anything to ACE.** This skill stops at the work paper; filing is a separate, broker-controlled act.
- **Do not skip the GRI hierarchy.** Never invoke GRI 3(b) essential character or GRI 6 without first showing why GRI 1 (and, where relevant, GRI 2) did not resolve the classification.
