# Training Data License Provenance Memo Drafter

**Industry**: Legal
**Role**: M&A Associate / Diligence Counsel (buy-side, tech and PE transactions)
**Time saved**: Turns 1-2 days of manually cross-referencing data-license agreements, DPAs, and model documentation against a running spreadsheet into a single structured pass — typically 2-4 hours saved per target, concentrated in the cross-referencing step most prone to missed contradictions.

## What it does

Given a buy-side acquisition target's data-license agreements, data-processing agreements, model cards/documentation, and third-party/foundation-model usage disclosures, this produces an AI-asset diligence memo that maps each training dataset and model to its licensing basis, states whether that license actually covers AI training and commercial use (versus just the data's original collection purpose), and flags any asset with absent, ambiguous, or contradicted provenance rather than assuming clean title.

## When to use it

Use this after the target has produced its data-room documents covering data licensing, customer DPAs, and AI/model documentation — and *before* the deal team drafts the AI-specific representations, warranties, and disclosure schedules that will rely on this analysis being right. This is diligence input, not the reps-and-warranties drafting itself, and it is not a substitute for reviewing the disclosure schedule against signed reps after the fact (that is a separate, later step).

## Prompt template

```
You are acting as buy-side M&A diligence counsel building an AI-asset diligence
memo for an acquisition target. Do not draft representations, warranties,
covenants, or disclosure schedule language — this is a diligence memo only,
upstream of that drafting.

TARGET: {TARGET_NAME}
MATTER: {MATTER_NAME / DEAL CODE NAME}
DOCUMENTS PROVIDED (paste full text or clearly labeled excerpts below, one per
document, each with a short-name you will use for citations, e.g. "DPA-Northwind"):

{PASTE: data license agreements}
{PASTE: data processing agreements (DPAs)}
{PASTE: model cards / model documentation}
{PASTE: third-party / foundation-model usage disclosures or vendor ToS excerpts}
{PASTE: any synthetic-data generation disclosures}

TASK:
1. Build a full inventory of every dataset, model, and data source referenced
   anywhere in the documents above — including assets mentioned in one
   document (e.g., a model card) with no corresponding license ever provided.
2. For each dataset: identify the governing agreement, the data's ORIGINAL
   stated purpose, and separately assess (a) whether AI/ML training is
   explicitly authorized and (b) whether commercial exploitation of the
   resulting model is explicitly authorized. Classify as Training-Use
   Licensed / Restricted / Silent-Ambiguous. Silence is NEVER read as
   permission — classify it Silent-Ambiguous and flag it, never upgrade it.
3. For each foundation model or third-party model dependency, check the
   vendor's usage terms for commercial-use permission and any output-use
   restrictions (e.g., bans on using outputs to train competing models),
   and flag anything that appears to exceed those terms.
4. Cross-reference every document pair that touches the same dataset or
   downstream use. State any contradiction explicitly — name both documents,
   quote both passages — never resolve it by picking the favorable reading.
5. Treat synthetic training data as its own category: identify what it was
   generated from, whether that source's license permits generation-for-
   training, and what ownership theory is asserted. Label unsettled
   ownership/IP questions as unsettled — do not resolve them yourself.
6. Do not accept emails, pitch decks, or model-card prose claiming "properly
   licensed" or "fair use" as proof. If no underlying license document
   exists for an asset, treat it as unlicensed/unverified and flag it
   regardless of what informal materials claim.
7. Rate each asset: Clean / Caveated / Needs Review / Unlicensed-High-Risk.

OUTPUT FORMAT — produce exactly these sections, in order:
1. Header (target, matter, date, scope note — what was and wasn't reviewed)
2. Executive Summary / Risk Table: Asset | Type | Provenance Status |
   Training-Use Licensed? | Commercial-Use Licensed? | Risk Rating | Citation
   — sorted highest risk first
3. Dataset-by-Dataset Analysis (one subsection per dataset, with reasoning
   and pinpoint citations)
4. Foundation Model / Third-Party Model Usage Analysis
5. Synthetic Training Data Assets (always include this section — state
   "None identified" if there are none; never omit it)
6. Open Issues Log — every flag below, consolidated, each with the specific
   document or confirmation needed to close it
7. Document Index — everything reviewed, plus a note of any asset referenced
   but never actually licensed in the record

MANDATORY — flag, do not guess:
For any asset whose license is absent, ambiguous, or contradicted by another
document, use the literal marker `[NEEDS REVIEW: unverified provenance —
<specific reason>]` both inline in its subsection AND in the Open Issues Log.
Never state or imply an asset has clean rights unless a specific clause
grants it — "nothing prohibits this" is not grounds for a Clean or Caveated
rating. Every conclusion must cite its source as
(Document short-name § clause/section); if the document has no numbered
sections, cite by page/paragraph and say so. A conclusion you cannot cite
must be downgraded to [NEEDS REVIEW] rather than stated as fact.
```

## Example output

```
## 2. Executive Summary / Risk Table

| Asset | Type | Provenance Status | Training-Use Licensed? | Commercial-Use Licensed? | Risk Rating | Citation |
|---|---|---|---|---|---|---|
| Northwind multi-customer training aggregate | Dataset (customer) | Contradicted | No — DPA restricts to single-customer use | No | Unlicensed — High Risk | DPA-Northwind § 4.2(b) vs. Model-Card-Churn § 2 |
| PanelMetrics Open Retail Consumer Panel v2 | Dataset (third-party) | Silent/Ambiguous | [NEEDS REVIEW: unverified provenance — license covers "internal research and analytics," silent on AI/ML training] | [NEEDS REVIEW] | Needs Review | License-PanelMetrics § 3.1 |
| Llama 3 base weights (fine-tuned) | Foundation model | Caveated | Yes, subject to MAU cap | Yes, subject to MAU cap and Acceptable Use Policy | Caveated | Vendor-ToS-Llama3 § 2, § 4 |
```

## Tips

- Give every document a short, stable citation name (e.g. `DPA-Northwind`, `License-PanelMetrics`) before pasting — this makes the pinpoint citations in the output actually checkable against the data room.
- Paste DPAs and model documentation together, even though they come from different data-room folders — the contradictions this skill is built to catch (customer-data-use restriction vs. aggregated-training-use description) only surface when both are read side by side.
- If a dataset is referenced in a model card but its license was never produced, paste the model-card excerpt anyway and say so in your prompt — the skill is designed to still list that asset and flag the missing license, rather than silently drop it because no license text exists to analyze.
