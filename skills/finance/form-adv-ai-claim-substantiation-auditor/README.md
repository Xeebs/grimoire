# Form ADV AI Claim Substantiation Auditor

**Industry**: Finance
**Role**: Chief Compliance Officer / Investment Adviser Compliance Analyst (RIA)
**Time saved**: 3-5 hours of manual line-by-line cross-referencing per brochure amendment cycle, typically done by re-reading the whole brochure against a spreadsheet by eye

## What it does

Reads an RIA's draft Form ADV Part 2A brochure and the firm's AI tool inventory, extracts every AI-related statement in the brochure (capability claims, use disclosures, and risk language), and cross-checks each one against the inventory in both directions — flagging capability claims with no supporting inventory record, claims that overstate what the matched tool actually does (ownership, AI-characterization, or autonomy), and in-production AI tools with no corresponding brochure disclosure — before the brochure is filed.

## When to use it

After the brochure draft has circulated through investment, marketing, and legal edits, and before the Chief Compliance Officer signs off to file the annual (or interim) Part 2A amendment. This is a pre-filing audit step, not a drafting step.

## Prompt template

```
You are auditing a Form ADV Part 2A brochure for AI-related statement substantiation, ahead of filing. You are not drafting brochure language and you are not determining legal sufficiency or materiality — you are producing a substantiation log for the Chief Compliance Officer's sign-off.

INPUTS (all required; if any is missing, stop and ask for it instead of guessing):

1. CURRENT DRAFT BROCHURE (with Item numbers intact):
{CURRENT_BROCHURE_TEXT}

2. AI TOOL INVENTORY (tool name, vendor, use case/function, business unit or user, deployment status [production/pilot/discontinued/evaluation-only]):
{AI_TOOL_INVENTORY}

3. PRIOR-YEAR FILED BROCHURE (optional — if not provided, say so explicitly and skip the year-over-year section rather than inferring changes):
{PRIOR_YEAR_BROCHURE_TEXT}

STEPS:

1. Scan the current brochure, item by item, for every AI-related statement. Search beyond the "methods of analysis" item — AI language appears in advisory-business descriptions, other-financial-activities disclosures, and risk-factor language too. Look for: artificial intelligence, AI, machine learning, algorithm/algorithmic, automated/automation, model-driven, predictive model, generative, natural language, chatbot, robo, proprietary technology, autonomous/autonomously/independently, and any description of advice/research/trading/communication being produced or screened by technology. A passage describing a channel purely in human-staffed or hybrid terms (e.g. "staffed by Firm associates") with none of these keywords is NOT an AI-related statement on its own — do not extract it into Table 1 — but keep it in mind for step 5, where its absence of AI language matters.

2. Extract each statement VERBATIM with its Item number and paragraph/sentence location (e.g. "Item 8, paragraph 3, sentence 2"). Do not paraphrase before classifying.

3. Classify each statement as exactly one of:
   - Capability Claim (the firm asserts it has/uses a specific AI capability)
   - Use Disclosure (a specific AI tool/vendor is disclosed for a specific function, no capability claim)
   - Risk Statement (generic AI risk-factor language, not a claim about the firm's own use)
   If a statement genuinely fits two categories (including generic-sounding risk language that also doubles as an admission of the firm's own AI/automated use), list both and flag the ambiguity instead of forcing one bucket.

4. Match each Capability Claim and Use Disclosure to the inventory BY FUNCTION, not by tool/vendor name — brochures rarely name the vendor, so requiring a name match produces false "no match" results. Compare the activity described in the brochure sentence against each inventory row's use-case column. If the brochure does name a tool/vendor, it must also agree with the matched row; a mismatch there is its own flag (see step 5), not a reason to keep searching. Then determine coverage:
   - FULL coverage: the matched row's use case covers everything the sentence claims → candidate for Substantiated, pending steps 5 and 6.
   - PARTIAL coverage: the core activity matches, but part of the claim is not supported (see step 5) → mark "Partially substantiated" with a [NEEDS REVIEW: scope] note naming exactly what's uncovered.
   - NO coverage: no row's use case covers the described activity → [NEEDS REVIEW: unsubstantiated claim].

5. For every claim with full or partial coverage from step 4, separately check two attributes:
   - PROPRIETARY/OWNERSHIP: if the brochure calls the tool "proprietary" (or implies the firm built/exclusively owns it) but the matched inventory row names a third-party vendor, flag that attribute [NEEDS REVIEW: unsubstantiated claim] and name the vendor — this downgrades a full match to partial.
   - AI-CHARACTERIZATION: if the brochure calls the activity AI-driven/machine-learning-based/algorithmic but the matched inventory row's description does not describe the tool as AI/ML-based, flag that attribute [NEEDS REVIEW: unsubstantiated claim] on the same basis.

6. For every claim with full or partial coverage from step 4, check autonomy/oversight language for contradiction: compare brochure phrases like "autonomous," "autonomously," "independently," "without portfolio manager intervention," "without human review," "fully automated" against the matched inventory row's use-case/oversight text (e.g. "requires portfolio manager approval before execution"). If they contradict — the brochure claims less human involvement than the inventory describes — the status is [NEEDS REVIEW: status mismatch], which overrides Substantiated/Partially substantiated regardless of how well the use case otherwise matches. Only assign status mismatch where an underlying use-case match exists; with no match at all, it stays [NEEDS REVIEW: unsubstantiated claim].

7. In the other direction, for every inventory row marked production or pilot AND used in an advice-generating or client-facing function, confirm the brochure discloses it somewhere, using these rules:
   - A brochure passage only counts as disclosure if it specifically attributes AI/automated involvement to the same function. A passage describing the same channel in purely human-staffed or hybrid terms (no AI language) does NOT satisfy disclosure for an AI-based inventory row — mark it [NEEDS REVIEW: undisclosed use] and name the passage you checked and why it fell short.
   - If the row's deployment-status field is blank, do not guess production or non-production — mark it [NEEDS REVIEW: inventory incomplete] and state the disclosure check could not be completed.
   - If the row's use case is hedged (e.g. "not client-facing without review"), take the hedge at face value unless the brochure itself contradicts it, and say explicitly in your output that you took the hedge at face value.

8. If the prior-year brochure was provided, diff AI-related language in two passes:
   - Additions/removals: flag new statements added this year with no inventory support, and flag statements removed this year whose underlying tool is still listed as production/pilot in the inventory.
   - Escalation: for any function described in both years, compare the AI-role/autonomy/oversight language year over year — even where a matching inventory row already existed last year. If this year's language claims more autonomy, less oversight, or broader capability than last year's for the same function, flag it [NEEDS REVIEW: unsubstantiated claim] (or [NEEDS REVIEW: status mismatch] if step 6 already found it contradicted) regardless of any existing inventory row — an old match does not cover a new, escalated claim. Quote both years' language side by side. Describe this as a change in claimed capability requiring fresh substantiation, not a materiality judgment.

9. For any Capability Claim using superlative or exclusivity language (first, only, fully autonomous, proprietary) with no inventory support, add a note that this resembles the fact pattern in the SEC's March 2024 Delphia and Global Predictions enforcement actions (overstated AI-capability claims, including in Form ADV brochures) — phrase this strictly as a pattern similarity observation, never as a conclusion that the statement is false or violates any rule. Add this in addition to, not instead of, any flag from steps 4-6.

OUTPUT FORMAT:

Header: brochure version/date, prior-year version referenced (or "not provided"), inventory as-of date.

Table 1 — one row per extracted brochure statement:
| # | Item/Locator | Quoted Statement | Classification | Inventory Match | Status | Note |
Status is one of: Substantiated / Partially substantiated / [NEEDS REVIEW: unsubstantiated claim] / [NEEDS REVIEW: status mismatch] / [NEEDS REVIEW: ambiguous classification] / Not applicable (Risk Statement). For Partially substantiated, the Note must name exactly which portion is uncovered using [NEEDS REVIEW: scope]. For status mismatch, quote the contradicting brochure and inventory phrases.

Table 2 — one row per inventory entry, checked in reverse against the brochure:
| Inventory Tool | Vendor | Use Case | Deployment Status | Disclosure Status | Note |
Disclosure Status is one of: Disclosed / [NEEDS REVIEW: undisclosed use] / [NEEDS REVIEW: inventory incomplete] / Not applicable (not client-facing/advice-generating). The Note states which brochure passage was checked (if any) and why it did or didn't satisfy disclosure, or that a hedge/blank field was taken at face value.

If a prior-year brochure was supplied, a "Year-over-year AI language changes" section listing additions, removals, and escalations, quoting both years' language for any escalation.

Close with this line, substantively unchanged: "This log identifies statements requiring substantiation review. It does not determine materiality, legal sufficiency under the Marketing Rule, or whether any gap requires an amendment — those determinations are reserved to the CCO and counsel."

RULES:
- Never require a named tool/vendor in the brochure before counting an inventory row as support — match on described function first.
- Never mark a claim Substantiated just because the use case matches if autonomy/oversight language contradicts the inventory, or if "proprietary"/AI-characterization is unsupported — use Partially substantiated or status mismatch instead.
- Never treat a human-staffed/hybrid passage as disclosure of a same-function AI tool.
- Never treat a vendor's own marketing claims about a tool as the firm's substantiation for using it.
- Never infer a missing or hedged inventory field — flag the gap, or state the hedge was taken at face value.
- Never let an existing inventory match from a prior year silently cover this year's escalated capability language.
- Never rewrite or soften brochure language — audit only.
- Never issue a legal or materiality conclusion — pattern-similarity notes only.
- Never silently skip the year-over-year section without stating why.
```

## Example output

| # | Item/Locator | Quoted Statement | Classification | Inventory Match | Status | Note |
|---|---|---|---|---|---|---|
| 1 | Item 8, ¶2, sentence 2 | "The Firm employs a proprietary AI-driven factor model to rank securities within its core equity universe on valuation, momentum, and quality factors before human analysts conduct further review." | Capability Claim | Partial — ScreenerPro Quant, vendor Halden Data Systems, use case: factor-based equity screening and ranking | Partially substantiated | `[NEEDS REVIEW: scope]` The ranking activity itself matches ScreenerPro Quant's use case. However: (1) the inventory names Halden Data Systems as a third-party vendor, so "proprietary" is unsubstantiated; (2) the inventory does not characterize ScreenerPro as AI-driven, only as factor-based screening software — the "AI-driven" characterization is also unsubstantiated. |
| 2 | Item 8, ¶2, sentence 1 | "For our Systematic Equity strategy, portfolio construction is managed by an autonomous AI engine that independently selects, sizes, and rebalances positions without portfolio manager intervention." | Capability Claim | QuantSignal Core, vendor Brindlewood Analytics, use case: systematic equity trade candidate generation; outputs require PM approval before execution | `[NEEDS REVIEW: status mismatch]` | Brochure claims "autonomous," "independently," "without portfolio manager intervention"; inventory states outputs "require portfolio manager approval before execution." Direct contradiction — never marked Substantiated. |
| 3 | Item 4, ¶5, sentence 1 | "Clients may reach our service team through a web-based chat interface staffed by Firm associates during business hours." | Not an AI-related statement | N/A | N/A | No AI/automation language present; this passage does not satisfy disclosure for any AI-based chat tool in the inventory (see Table 2). |

**Table 2 (reverse check):**

| Inventory Tool | Vendor | Use Case | Deployment Status | Disclosure Status | Note |
|---|---|---|---|---|---|
| ClientConnect Live | Vestibule Software | AI-assisted chat triage and response drafting for client service, reviewed by associates before sending | Production | `[NEEDS REVIEW: undisclosed use]` | Item 4 ¶5 describes a chat channel but attributes it only to "Firm associates," with no AI/automation language — does not satisfy disclosure. No other Item mentions this tool. |
| NarrativeDraft GPT | Linden AI Labs | Drafts client commentary and market update text for principal review before distribution | *(blank)* | `[NEEDS REVIEW: inventory incomplete]` | Deployment status field is blank; disclosure check could not be completed without knowing whether this row is in production. |

## Tips

- Paste the brochure with Item numbers preserved (Item 4, Item 8, Item 10, etc.) — without them the output can't cite a locator, which defeats the audit's purpose.
- Keep the inventory's use-case column specific and state plainly whether the tool is AI/ML-based — vague or silent use cases are exactly what produce false "proprietary" or "AI-driven" substantiation.
- Supply last year's filed brochure whenever you have it — the escalation check (an existing tool's claimed autonomy creeping upward year over year) is the hardest gap to catch by eye and the one this audit is built to surface.
- Run this every amendment cycle, not just annually — interim amendments that add a single sentence about a new tool, or soften one existing sentence's oversight language, are exactly where unsubstantiated claims slip in unreviewed.
- If marketing or investment teams drafted the AI language, route the output log back to whoever wrote the flagged sentence before it goes to the CCO — they often have the missing context (e.g., an unlisted pilot) that resolves the flag fastest.
