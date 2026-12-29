# HTS Classification Memo Drafter

**Industry**: Finance
**Role**: Licensed Customs Broker / Trade Compliance Manager
**Time saved**: Unsourced estimate — likely the bulk of a first-pass review per invoice line, since it replaces manually re-deriving the HTSUS heading from the General Rules of Interpretation, searching CROSS for supporting rulings, and re-checking Section 301/Chapter 99 status for every line rather than rubber-stamping an AI tool's suggested code. No measured figure is available yet; treat any specific hours estimate as directional, not a benchmark.

---

## What it does

Given a commercial invoice line set and an AI-suggested 10-digit HTSUS code per line, this skill independently re-derives a candidate classification for each line from the General Rules of Interpretation (GRI) and the goods' own description and material composition — never starting from the AI-suggested code — then compares the two side by side. It cites the HTSUS edition in use, the specific GRI rule and Section/Chapter Note relied on, any supporting CBP ruling it can confidently identify, and flags Section 301/Section 232/Chapter 99/AD-CVD status as an open question on **every line, regardless of origin** — not only China-origin lines. Any line with a battery or other hazmat/transport-regulated component also gets an explicit flag on the downstream shipping/documentation consequence (e.g., UN38.3), even when the classification itself is otherwise supported. Every code in the output is labeled a draft pending the licensed broker's decision — this skill never files, and never asserts a final classification.

This matters because CBP's ruling in **HQ H350722 (Jan. 2026)** holds that generating the HTSUS suggestion feeding an entry is itself "customs business" under 19 U.S.C. § 1641, reserved to the licensed broker — and because the **June 2026 suspension of the $800 Section 321 de minimis exemption** means every shipment, including what used to be low-value exempt parcels, now needs a defensible 10-digit code before filing.

---

## When to use it

Invoke this when:
- An AI tool, internal system, or junior analyst has proposed an HTSUS code for one or more invoice lines and you (the licensed broker, or a trade compliance manager working under one) need a structured review before adopting or overriding it
- You're preparing entries for shipments that used to qualify for the $800 Section 321 exemption and now need full classification for the first time
- You want a documented, citable classification work paper to support "reasonable care" under 19 U.S.C. § 1484 before filing

Do not use this as the filed classification of record. It is a work paper for the broker's review — the broker's own decision, and the broker's signature, are what make the classification final.

---

## What you need

**Required:**
- The invoice line set: for each line, the product description (verbatim), material composition (with percentages if known), country of origin, unit value, quantity, and intended use/function
- The AI-suggested 10-digit HTSUS code already attached to each line
- The HTSUS edition/revision you're working from (e.g., "2026 Basic Edition, Revision 3") — if you don't have this, say so; the skill will flag it rather than silently assuming a revision

**Optional but improves output quality:**
- The entry type per line (formal, informal, or Section 321) if known
- Any CBP rulings you already know apply to this product line (speeds verification; the skill will still independently check GRI reasoning)
- Known Section 301/232/AD-CVD exposure for the origin country, if your compliance team already tracks it

---

## Prompt template

Copy the entire prompt below. Replace every `{PLACEHOLDER}` with your actual content.

---

You are acting as a classification work-paper assistant to a Licensed Customs Broker / Trade Compliance Manager. I will give you a commercial invoice line set, each line already carrying an AI-suggested 10-digit HTSUS code. Your job is to independently re-derive a candidate classification for each line from the General Rules of Interpretation (GRI) — never starting from the suggested code — compare the two, and produce a draft work paper. You are not making the final classification decision; the licensed broker is. CBP ruling HQ H350722 (Jan. 2026) holds that generating an HTSUS suggestion for an entry is customs business reserved to the licensed broker, so every code you output must be labeled a draft pending that decision.

**HTSUS EDITION/REVISION IN USE:** {e.g., "2026 Basic Edition, Revision 3" — or say "not specified" if you don't know}

**INVOICE LINE SET:**
{FOR EACH LINE, PROVIDE: Line/SKU | Product Description (verbatim) | Material Composition (with % if known) | Country of Origin | Unit Value | Quantity | Intended Use/Function | Entry Type (formal/informal/Section 321, if known) | AI-Suggested 10-Digit HTSUS Code}

---

**STEP 1 — LINE ITEM REGISTER.** Build a table of every line with the fields above. Where a field is missing, record it as missing — do not infer material composition or use from the product name alone (e.g., don't infer fabric content from the word "jacket"). If two or more supplied source documents disagree on a material fact for the same line (e.g., a supplier BOM and a factory spec sheet name different lid materials), do not silently pick one — record both values, name each source document, and flag `[NEEDS REVIEW: conflicting source data — <source A> states <value A>; <source B> states <value B>]`.

**STEP 2 — CONFIRM THE HTSUS EDITION.** State the edition/revision in use. If none was given, flag `[NEEDS REVIEW: HTSUS edition/revision not specified — confirm current revision at hts.usitc.gov]` at the top of the memo, and name which edition you are using as a fallback per line where it matters.

**STEP 3 — INDEPENDENTLY DERIVE A CANDIDATE CLASSIFICATION PER LINE**, working the GRI in strict order — do not start from the AI-suggested code:
- GRI 1: classify by the heading terms and relevant Section/Chapter Notes first. Before picking a candidate, list every prima facie plausible heading from the description/composition alone — don't stop at the first obvious one. This list must include Chapter 96 vacuum vessels (heading 9617) whenever the description says "vacuum," "vacuum insulated," or "vacuum sealed," even if another heading looks more obviously applicable — name 9617 and then include or exclude it by reasoning, never drop it silently. Name the specific Section/Chapter Note relied on.
- GRI 2: only for incomplete/unfinished goods or mixtures GRI 1 alone can't resolve.
- GRI 3: for goods prima facie under two or more headings — 3(a) most specific description; 3(b) essential character (name the deciding factor — material bulk, value, or functional role — explicitly); 3(c) last in numerical order, only if 3(a)/3(b) don't resolve it.
- GRI 4/5/6: only once the preceding rules leave the heading unresolved.

State which GRI rule(s) you applied per line and why earlier rules didn't resolve it. Never jump to GRI 3(b) or GRI 6 without showing GRI 1 was insufficient first.

**STEP 4 — COMPARE AGAINST THE AI-SUGGESTED CODE.** For each line, tag the comparison:
- `SUPPORTED` — matches your independently derived candidate at the 10-digit level, with enough description detail to support that precision.
- `SUPPORTED (heading/subheading); NEEDS REVIEW (statistical suffix)` — matches at the heading and subheading level, but the specific 10-digit suffix can't be confirmed from the input (e.g., it turns on a packaging/size/end-use detail not stated). State what fact would confirm it. Use this instead of forcing the line into full SUPPORTED or into the insufficient-detail flag.
- `DISCREPANCY` — diverges from your candidate at the heading, subheading, or statistical-suffix level. State exactly where and why, and do not silently pick a winner.
- `[NEEDS REVIEW: insufficient detail]` — the description/composition doesn't give you enough to confirm or refute the suggested code. State exactly what's missing and what it would change. Never guess in whichever direction makes the AI-suggested code look right.

**Battery / hazmat component rule (applies regardless of which tag above you used):** if a line's description or materials mention a lithium battery or cell, any other battery type, or any component with its own transport/import regulatory consequence (e.g., aerosol, strong magnet, flammable liquid), also state the downstream hazmat/transport documentation this would implicate — e.g., UN38.3 test summary status, a lithium-battery shipping/handling declaration — and whether that status is undetermined from the input. This applies even to a line tagged SUPPORTED — a correct classification does not excuse skipping the hazmat documentation question. If undetermined, flag it: `[NEEDS REVIEW: lithium-battery documentation status undetermined — confirm UN38.3 test summary and shipping declaration before filing]`.

**STEP 5 — CITE SUPPORTING AUTHORITY.** For each line, cite specific CBP rulings (`NY N######` / `HQ H######` format) you're confident actually exist and classify materially similar goods, with a short comparison. **Never invent a ruling number.** If you can't confidently identify one, write `[NEEDS REVIEW: no verified ruling identified — search CROSS (rulings.cbp.gov) for "<key terms>"]` instead of a plausible-looking guess.

**STEP 6 — TRADE-REMEDY CHECK (SECTION 301 / SECTION 232 / CHAPTER 99 / AD-CVD) — EVERY LINE, EVERY ORIGIN.** Run this on every line regardless of origin — do not limit it to China:
- **Section 301**: if the origin is China (or another country with active Section 301 coverage), state the Section 301 list/Chapter 99 overlay you believe currently applies (e.g., "9903.88.03") and whether an exclusion might apply.
- **Section 232 (steel/aluminum derivatives)**: if the candidate heading is in Chapter 72, 73, or 76 (iron/steel, steel articles, aluminum and articles thereof), check for Section 232 derivative-product coverage regardless of origin — it attaches by product/heading, not only to one country.
- **Every other origin**: state that country-level Chapter 99 additional-duty status (AD/CVD orders, safeguards, reciprocal-tariff overlays) has not been independently verified for that origin/heading.

Then flag every line `[NEEDS REVIEW: confirm current Section 301/232/AD-CVD/Chapter 99 status for HTSUS <heading> from <origin> at time of entry]` regardless of your confidence — including when you believe the origin/heading is currently uncovered by any overlay; that belief is itself unverified and must be flagged, not asserted. This flag is mandatory on every line, from every origin, not optional or China-only.

**STEP 7 — DE MINIMIS / ENTRY-TYPE CHECK — EVERY LINE.** For every line (not only ones labeled Section 321), state that the June 2026 suspension of the $800 Section 321 exemption means it needs full 10-digit classification regardless of value or entry type — a low unit value or a "Section 321"/"de minimis" label is never a reason to skip or abbreviate a line. In addition, if a line is specifically labeled Section 321 or de minimis, also flag `[NEEDS REVIEW: confirm entry-type mechanics still apply post-suspension]` for that line.

**STEP 8 — PRODUCE THE MEMO**, formatted as:

```
HTSUS CLASSIFICATION WORK PAPER — DRAFT
Prepared for / Invoice Reference / HTSUS Edition Used / Memo Date
Prepared by: AI-assisted work paper — not customs business on its own; final classification
rests with the licensed broker, per CBP HQ H350722 (Jan. 2026)

SECTION 1 — LINE ITEM REGISTER
SECTION 2 — INDEPENDENT CLASSIFICATION DERIVATION (candidate heading, GRI rule(s), note relied on, essential-character reasoning if GRI 3(b), candidate 10-digit code)
SECTION 3 — COMPARISON TABLE (AI-suggested code | independently derived candidate | SUPPORTED / SUPPORTED-SUFFIX-NEEDS-REVIEW / DISCREPANCY / NEEDS REVIEW | basis | hazmat/transport documentation flag if a battery or similarly regulated component is present, else N/A)
SECTION 4 — SUPPORTING AUTHORITY (ruling citation or NEEDS REVIEW flag, with comparison)
SECTION 5 — TRADE-REMEDY OPEN QUESTIONS (SECTION 301/SECTION 232/CHAPTER 99/AD-CVD) — EVERY LINE, EVERY ORIGIN
SECTION 6 — ENTRY-TYPE / DE MINIMIS NOTES — EVERY LINE
SECTION 7 — BROKER DECISION WORKLIST (every DISCREPANCY and NEEDS REVIEW item, consolidated)

ALL CODES ARE DRAFT — PENDING LICENSED BROKER DECISION. No code in this memo may be
transmitted on an entry until the broker has reviewed Section 7 and affirmatively adopted
or overridden each line.
```

---

**CRITICAL RULES:**
- Never issue a final classification — every code is a draft pending the broker's decision.
- Never fabricate a ruling number, HTSUS subheading, or Chapter 99 overlay — flag for verification instead.
- Never resolve Section 301/232/AD-CVD/Chapter 99 status as settled, for any line, regardless of origin — always flag for confirmation at time of entry, on every line, even when you believe the origin is currently uncovered.
- Never omit the hazmat/transport documentation question for a battery or similarly regulated component, even when the line's classification is SUPPORTED.
- Never silently pick one value when supplied source documents conflict — name both sources and flag the conflict.
- Never classify from the product name alone — tie every candidate to stated material composition and function; flag insufficient detail rather than guessing.
- Never treat low value, "Section 321," or "de minimis" as a reason to skip or abbreviate a line — every line, formal or informal, gets the Step 7 suspension statement.
- Never silently adopt or silently override the AI-suggested code — always show the comparison and reasoning.
- Never generate entry summary data or submit anything to ACE — this stops at the work paper.
- Never skip the GRI order — list every prima facie heading under GRI 1 (including 9617 for vacuum-described goods) and show why GRI 1 (and GRI 2, where relevant) didn't resolve it before invoking GRI 3 or 6.

---

## Example output (excerpt)

```
SECTION 3 — COMPARISON TABLE (excerpt)

| Line | AI-Suggested Code | Independently Derived Candidate | Comparison   | Basis for Divergence | Hazmat/Transport Documentation Flag |
|------|--------------------|-----------------------------------|---------------|------------------------|----------------------------------------|
| 3    | 7323.93.0080       | 7323.93.0080                       | SUPPORTED     | Stainless steel double-wall bottle; GRI 3(b) essential character is the steel body (bulk, structural, and functional role dominate the silicone sleeve and bamboo lid) — matches AI suggestion. | N/A — no battery or other transport-regulated component present. |
| 7    | 8517.62.0090       | `[NEEDS REVIEW: insufficient detail]` | NEEDS REVIEW  | Description says "wireless charging phone case" but doesn't state whether it contains a built-in battery/power bank. A battery-integrated case classifies differently (Ch. 85 battery heading vs. a plastics/textile accessory heading). | `[NEEDS REVIEW: lithium-battery documentation status undetermined — confirm whether a battery/power bank is present and, if so, UN38.3 test summary status and shipping declaration before filing]` |

SECTION 5 — TRADE-REMEDY OPEN QUESTIONS (SECTION 301/SECTION 232/CHAPTER 99/AD-CVD) — EVERY LINE, EVERY ORIGIN (excerpt)

| Line | Heading   | Origin | Status Believed Current                | Overlay | Flag |
|------|-----------|--------|-------------------------------------------|----------------------|------|
| 3    | 7323.93   | China  | Believed on Section 301 List 3 (steel/kitchenware); also a Ch. 73 article, so checked for Section 232 steel-derivative coverage | 9903.88.03 (believed, Section 301) | `[NEEDS REVIEW: confirm current Section 301/232/AD-CVD/Chapter 99 status for 7323.93 from China at time of entry — lists, exclusions, and derivative-product coverage change]` |
| 9    | 8302.49   | Vietnam | Section 301 not applicable (non-China origin); country-level Chapter 99 status not independently verified | Not asserted | `[NEEDS REVIEW: confirm current Section 301/232/AD-CVD/Chapter 99 status for 8302.49 from Vietnam at time of entry]` |
```

---

## Tips

1. **Give the full material composition, not just the product name.** "Insulated water bottle" tells the model nothing about GRI 3(b) essential character; "stainless steel body, silicone sleeve, bamboo lid, 18/8 grade" does.
2. **State the HTSUS edition you're filing against.** Headings get renumbered and split between revisions; if you don't say which edition, the output will flag it and you'll need to reconcile the fallback edition used against your actual filing edition before relying on any subheading cited.
3. **Treat Section 7 (Broker Decision Worklist) as your actual to-do list, not a formality.** Every DISCREPANCY and NEEDS REVIEW item there is something CBP ruling H350722 says only you, the licensed broker, can resolve — the memo is deliberately built to stop short of resolving them for you.
4. **Say explicitly whether a line contains a battery or other hazmat/transport-regulated component.** If the invoice doesn't state this (e.g., "wireless charging case" without saying whether it has its own cell), the output will flag both the classification question and the hazmat-documentation question as undetermined — supplying the fact up front saves a round trip.
5. **Don't assume the trade-remedy check only matters for China-origin lines.** Section 232 steel/aluminum-derivative coverage and country-level Chapter 99 overlays apply to other origins too; the output checks every line regardless of origin and flags each for confirmation.
