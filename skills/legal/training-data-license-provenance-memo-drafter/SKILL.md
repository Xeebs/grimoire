---
name: training-data-license-provenance-memo-drafter
description: Drafts an AI-asset diligence memo for a buy-side M&A target that maps each training dataset and model to its licensing basis, determines whether that license actually covers AI training and commercial use (not just the data's original collection purpose), and flags unverified or contradicted provenance instead of assuming clean title.
industry: legal
role: M&A Associate / Diligence Counsel (buy-side, tech and PE transactions)
trigger: After the target has produced its data-license agreements, data-processing agreements (DPAs), model cards/documentation, and third-party/foundation-model disclosures in the data room — and before the deal team drafts the AI-specific representations, warranties, and disclosure schedules that rely on those documents being accurate.
---

## Context

The practitioner is buy-side diligence counsel on a transaction where the target's AI/ML models are a core asset (or a material part of the target's value proposition). The data room contains a scattered set of data-license agreements, customer DPAs, model cards, and vendor/foundation-model usage disclosures. The practitioner's job at this moment is narrow and upstream of reps-and-warranties drafting: establish, document by document, whether the target actually has the right to have trained its models on the data it used, and whether it can keep using and commercially exploiting that training in the buyer's hands post-closing.

This matters because provenance defects are usually not fixable after signing — retraining a model or re-papering data rights with an upstream licensor who never had the rights it granted is, per current market practice, often commercially unrealistic. Diligence counsel gets one real shot at this, pre-signing, and the output of that work is this memo — not yet the representations or disclosure schedule language, which is a separate downstream drafting step.

## Instructions

1. **Build the asset inventory.** Read every document provided and extract every distinct dataset, model, and data source referenced — by name, across *all* documents, including indirect references (e.g., a model card that names a dataset whose license was never provided). Every asset found anywhere must appear in the final memo, even if only in the Open Issues log.

2. **Trace each dataset to its licensing basis.** For each dataset, identify the governing agreement (license, DPA, terms of use) and determine:
   - Who granted the rights, and under what capacity (data owner, processor, licensed reseller).
   - What the agreement's **original stated purpose** was (e.g., "providing the Subscription Services," "internal research and analytics").
   - Whether the grant of rights **explicitly extends to AI/ML model training**, and separately, whether it extends to **commercial exploitation of the resulting model/outputs** — these are two distinct questions; do not conflate "we can use the data" with "we can train a commercial model on it."
   - Classify each dataset into exactly one of: **Training-Use Licensed** (explicit grant covers AI training + commercial use), **Restricted** (license affirmatively limits use to the original purpose or prohibits the training use found), or **Silent/Ambiguous** (license doesn't address AI training either way).
   - Silence is never read as permission. A Silent/Ambiguous classification always resolves to `[NEEDS REVIEW: unverified provenance]` in the output — it is never upgraded to Training-Use Licensed by inference.

3. **Check third-party/foundation-model usage.** For any foundation model (open-weight or API-based) the target fine-tuned, distilled from, or used to generate outputs/labels, check the vendor's terms for: commercial-use permission, output-use restrictions (e.g., prohibitions on using outputs to train competing models), and any usage thresholds or conditions (e.g., MAU caps). Flag any usage that appears to exceed or conflict with the vendor's stated terms.

4. **Cross-reference for contradictions.** Compare every pair of documents that reference the same dataset or the same downstream use. A common real pattern: a customer DPA restricts use of that customer's data to serving that customer, while a model card or internal documentation describes a model trained on aggregated multi-customer data that includes that customer. Any such contradiction is a high-priority flag, not a detail to average away.

5. **Isolate synthetic training data as its own category.** For any training asset that is synthetic (model-generated, diffusion-generated, LLM-labeled, etc.), analyze separately from organic data: what it was generated from (and whether that underlying source's license permits generation-for-training), what ownership theory the target asserts over the synthetic output, and whether that theory rests on settled or unsettled law. Do not resolve unsettled ownership questions yourself — characterize them as unsettled and route to counsel for a legal opinion.

6. **Do not accept informal assertions as diligence-grade proof.** Emails, pitch decks, or model-card prose asserting "properly licensed," "fair use," or "we have the rights" are not a substitute for the underlying license text. If no underlying agreement is in the record, treat the asset as unlicensed/unverified regardless of what internal correspondence claims, and flag it.

7. **Rate risk per asset.** Assign each asset a risk rating: **Clean** (explicit training + commercial use grant, no contradictions), **Caveated** (licensed but with conditions/thresholds the target must stay within), **Needs Review** (silent, ambiguous, or contradicted), or **Unlicensed — High Risk** (no license found, or an affirmative restriction is being violated).

8. **Do not draft reps, warranties, covenants, or disclosure schedule language.** This memo is diligence input to that drafting, not the drafting itself — keep the deliverable a factual/risk memo.

## Output Format

Produce a memo with these sections, in order:

1. **Header** — Target name, matter name, date, preparer, and a one-line scope note (which documents were reviewed, what's out of scope).
2. **Executive Summary / Risk Table** — one row per asset: `Asset | Type (dataset / foundation model / synthetic) | Provenance Status | Training-Use Licensed? | Commercial-Use Licensed? | Risk Rating | Citation`. Sort highest risk first.
3. **Dataset-by-Dataset Analysis** — one subsection per dataset with narrative reasoning and pinpoint citations.
4. **Foundation Model / Third-Party Model Usage Analysis** — one subsection per third-party model or API dependency.
5. **Synthetic Training Data Assets** — always its own section, even if empty (state "None identified in the documents reviewed" if so — do not omit the section).
6. **Open Issues Log** — every `[NEEDS REVIEW]` flag consolidated into one list, each with the specific document or confirmation needed to close it.
7. **Document Index** — every document actually reviewed, and a note of any asset referenced in the documents that had no corresponding license document produced.

## Auditability

- Use the literal marker `[NEEDS REVIEW: unverified provenance — <specific reason>]` for any asset whose license is absent, ambiguous, or contradicted by another document in the record. This marker must appear inline in the relevant subsection AND as an entry in the Open Issues Log — never only one or the other.
- Default posture is **unresolved, not clean**: the memo must never state or imply that an asset has clean training/commercial-use rights unless a specific clause grants it. "No license document prohibits this" is not grounds for a Clean or Caveated rating.
- Every conclusion in the Executive Summary and Dataset-by-Dataset sections must carry a pinpoint citation in the form `(Document short-name § clause/section)` — e.g., `(DPA-Northwind § 4.2(b))`. If the source document has no section numbering, cite by page and paragraph and note that the document lacks numbered sections. A conclusion with no traceable citation must be downgraded to `[NEEDS REVIEW]` rather than stated as fact.
- Explicitly distinguish, in every dataset subsection, between three distinct provenance postures — **license permits** (quote the grant), **license restricts** (quote the restriction), and **license silent** (state that no clause addresses it) — never collapse these into a single "probably fine" conclusion.
- Contradictions between documents (Step 4) must be stated as contradictions, naming both documents and quoting both conflicting passages, not resolved by picking the more favorable reading.
- Unsettled legal questions (e.g., synthetic-data ownership theories, fair-use claims) must be labeled as unsettled and routed to counsel for an opinion — the memo states the open question, not a resolution.

## Constraints

- Do NOT infer that a license covers AI training or commercial use merely because it doesn't expressly forbid it. Silence is always `[NEEDS REVIEW]`.
- Do NOT draft representations, warranties, covenants, or disclosure schedule language — that is an explicitly separate, downstream work product.
- Do NOT render a legal conclusion on contested or unsettled ownership/IP theories (e.g., synthetic-data copyrightability) — characterize as unsettled and flag for counsel review.
- Do NOT fabricate section or clause numbers. If a document isn't numbered, say so and cite by page/paragraph instead.
- Do NOT treat marketing language, pitch decks, model-card prose, or internal emails asserting "properly licensed" as a substitute for the underlying license text.
- Do NOT drop an asset from the memo because no license document exists for it — every referenced asset appears somewhere, at minimum in the Open Issues Log and Document Index gap note.
- Do NOT average, net, or silently resolve a contradiction between two documents — state it as an open contradiction.
