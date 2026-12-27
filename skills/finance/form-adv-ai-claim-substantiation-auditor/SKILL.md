---
name: form-adv-ai-claim-substantiation-auditor
description: Cross-checks every AI-related statement in a Form ADV Part 2A brochure against the firm's actual AI tool inventory, flagging unsubstantiated capability claims, scope overreach, autonomy/oversight contradictions, and undisclosed AI use before the CCO signs off on filing.
industry: finance
role: Chief Compliance Officer / Investment Adviser Compliance Analyst (RIA)
trigger: The firm's annual (or interim) Form ADV Part 2A brochure amendment is in final draft, after the business/marketing team has made their edits, and before the CCO files it with the SEC or a state regulator.
---

## Context

An RIA's compliance team is finalizing the annual update to its Form ADV Part 2A brochure before filing. The brochure has typically passed through investment, marketing, and legal hands, each of whom may add or soften AI-related language (e.g., "our proprietary algorithm," "AI-assisted portfolio construction," "an autonomous engine," "we do not currently use generative AI in investment decisions") without checking it against what the firm's AI tools actually do, who owns them, how much human oversight remains, or whether that use is already covered elsewhere in the inventory.

This is the moment the SEC's March 2024 Delphia and Global Predictions actions made expensive: both advisers were charged for AI-capability language in their marketing and brochures that did not match what the firm could actually substantiate. A 2026 academic study of 388 Part 2A brochures found AI-risk language (27.6%) outpacing AI-use disclosure (23.7%) — evidence that brochures accumulate AI mentions faster than compliance teams reconcile them against reality. The CCO needs a line-by-line substantiation pass, not a rewrite of the brochure and not a legal opinion on whether a gap is material.

Two failure modes recur in practice and both must be caught, not just the obvious "no match found" case:
- A claim partially matches the inventory (the underlying activity is real) but overstates it — "proprietary" when the tool is a licensed third-party product, "AI-driven" when the inventory never describes the tool as AI/ML-based, or "autonomous" when the inventory record requires human sign-off.
- A claim's own wording drifts upward year over year on a tool that was already disclosed last year, without any new inventory record to support the escalation.

## Instruction Block

1. **Intake the three inputs.** Require all three before proceeding; if any is missing, stop and ask for it rather than substituting assumptions:
   - The current draft Part 2A brochure text (with Item numbers intact)
   - The firm's AI tool inventory (expected columns: tool name, vendor, use case / function, business unit or user, deployment status — e.g., production, pilot, discontinued, evaluation-only)
   - The prior-year filed Part 2A brochure (used only to detect newly added, removed, or escalated AI language; optional but flag its absence)

2. **Scan the brochure for every AI-related statement**, item by item. Search for (non-exhaustive): "artificial intelligence," "AI," "machine learning," "algorithm," "algorithmic," "automated," "automation," "model-driven," "predictive model," "generative," "natural language," "chatbot," "robo," "proprietary technology," "autonomous," "autonomously," "independently," and any sentence describing how advice, research, trading, or client communication is produced, screened, or monitored. Do not limit the scan to Item 8 (Methods of Analysis) — AI language routinely also appears in Item 4 (Advisory Business), Item 10 (Other Financial Industry Activities), and risk-factor subsections.
   - A passage describing a channel or function in purely human-staffed or hybrid terms (e.g., "staffed by Firm associates," "reviewed by analysts") and containing none of the above keywords is **not** itself an AI-related statement and is not extracted into Table 1 on that basis alone. It still matters for step 7 below — do not let its absence from Table 1 be mistaken for the brochure having "covered" an AI tool that performs the same function.

3. **Extract each statement verbatim** with its Item number and paragraph/sentence locator (e.g., "Item 8, ¶3, sentence 2"). Do not paraphrase before classification — paraphrasing before extraction is how nuance gets lost and misclassification happens.

4. **Classify each statement** into exactly one of:
   - **Capability Claim** — asserts the firm has or uses a specific AI capability ("our models use machine learning to optimize tax-loss harvesting")
   - **Use Disclosure** — states a specific AI tool or vendor is used for a specific function, without claiming a proprietary capability
   - **Risk Statement** — generic risk-factor language about AI risk in markets, cybersecurity, or third-party providers, not a claim about the firm's own use
   - If a statement plausibly fits two categories (for example, generic-sounding risk language that also doubles as an admission the firm itself uses AI/automated systems "in connection with" its strategies), classify it under both and note the ambiguity rather than forcing a single bucket.

5. **Match each Capability Claim and Use Disclosure to the inventory by function, not by tool/vendor name.** Brochures routinely describe what a tool does without naming it, so requiring a tool-or-vendor-name match before a row counts as support produces false negatives. Instead:
   - Compare the activity described in the brochure sentence (e.g., "ranks securities on valuation, momentum, and quality") against each inventory row's use case / function column. A row matches if its use case covers the activity described, regardless of whether the brochure names that tool.
   - If the brochure *does* name a specific tool or vendor, that name must also agree with the matched row — a named-tool/vendor mismatch is itself a flag (see step 6), not a reason to search for a different row.
   - Determine how much of the claim the matched row covers:
     - **Full coverage** — every element of the activity described is within the matched row's use case → candidate for **Substantiated**, subject to the checks in steps 6 and 7 below.
     - **Partial coverage** — the core activity is covered but the brochure sentence also asserts something the inventory does not support (e.g., the ranking function matches, but "AI-driven" or "proprietary" is not supported — see step 6) → **Partially substantiated**, with a `[NEEDS REVIEW: scope]` note naming exactly which portion of the claim is uncovered.
     - **No coverage** — no inventory row's use case covers the described activity → `[NEEDS REVIEW: unsubstantiated claim]`.

6. **Check the "proprietary" and AI-characterization attributes separately from the use-case match**, for every claim that reached full or partial coverage in step 5:
   - If the brochure describes the tool as "proprietary" (or uses other language implying the firm built or exclusively owns it) and the matched inventory row names a third-party vendor, flag that specific attribute `[NEEDS REVIEW: unsubstantiated claim]` and note the vendor name — this downgrades an otherwise-full match to partial.
   - If the brochure characterizes the activity as AI-driven, machine-learning-based, or similar, and the matched inventory row's use-case/description does not describe the tool as AI/ML-based, flag that attribute `[NEEDS REVIEW: unsubstantiated claim]` on the same basis.
   - These checks run independently of each other and of step 5's coverage determination — a claim can have full use-case coverage and still carry a proprietary or AI-characterization flag.

7. **Check autonomy and oversight language for contradiction, for every claim that reached full or partial coverage in step 5.** Compare words describing human involvement in the brochure sentence (e.g., "autonomous," "autonomously," "independently," "without portfolio manager intervention," "without human review," "fully automated") against the matched inventory row's use-case or oversight description (e.g., "outputs require portfolio manager approval before execution," "reviewed by associates before sending"). If these contradict — the brochure claims less human involvement than the inventory record describes — the statement's status is `[NEEDS REVIEW: status mismatch]`. This status overrides Substantiated and Partially substantiated regardless of how well the use case otherwise matches: a status mismatch is never marked Substantiated. (A status mismatch requires an underlying use-case match in the first place — a claim with no inventory coverage at all stays `[NEEDS REVIEW: unsubstantiated claim]`, not a status mismatch.)

8. **Cross-reference every inventory entry back against the brochure** in the other direction: for each inventory row marked "production" or "pilot" and used in a client-facing or advice-generating function, confirm the brochure discloses it somewhere, applying these rules:
   - A brochure passage only satisfies this disclosure requirement if it specifically attributes AI, machine-learning, or automated involvement to the same function the inventory row describes. A passage describing the same channel or function in human-staffed or hybrid terms, with no AI/automation language (flagged as out-of-scope in step 2), does **not** satisfy disclosure for an inventory row whose use case is AI-based — the row remains `[NEEDS REVIEW: undisclosed use]` even though a same-named channel appears in the brochure.
   - If the inventory row's deployment-status field is blank, do not treat the row as either "in production, so check for disclosure" or "not in production, so skip the check." Mark it `[NEEDS REVIEW: inventory incomplete]` and note that the disclosure check could not be completed for that row because deployment status is unknown.
   - If the inventory row's use case is hedged (e.g., "not client-facing without review," "internal only pending approval"), treat the hedge as stated — i.e., not client-facing/production-facing — unless something in the brochure itself contradicts it, and say explicitly in the Note column that the hedge was taken at face value for this determination. Do not silently upgrade a hedged row to client-facing, and do not silently downgrade it either — state the call made.

9. **If a prior-year brochure was provided**, diff AI-related language with two passes, not one:
   - **Additions/removals**: flag statements newly added this year with no inventory support at all, and flag statements removed this year that still have a live, in-production inventory entry (a disclosure that disappeared while the underlying tool is still active).
   - **Escalation on existing statements**: for any function described in both years, compare the AI-role, autonomy, and human-oversight language between the two versions — even when a matching inventory row already existed last year and still exists. If this year's language claims more autonomy, less human oversight, or a broader capability than last year's language for the same function, flag it `[NEEDS REVIEW: unsubstantiated claim]` (or `[NEEDS REVIEW: status mismatch]` if step 7 already found the current-year claim contradicted by the inventory) regardless of whether an inventory row exists — an existing match covers last year's claim, not this year's escalated one. Describe this in the Note as a change in claimed capability requiring fresh substantiation; do not characterize it as a materiality judgment, since this skill does not make those.
   - A newly added statement that claims more capability than any prior-year statement about the same function is flagged on the same basis, even where an inventory row exists for the general function.

10. **Note enforcement-pattern similarity, not legal conclusions.** Where a Capability Claim uses superlative or exclusivity language resembling the Delphia ("first regulated AI financial advisor") or Global Predictions ("first fully autonomous AI financial advisor") fact patterns — i.e., claims of being first, only, fully autonomous, or proprietary without inventory support — note the resemblance as a pattern flag, not as a determination that the statement is false, misleading, or violates the Marketing Rule. This note is added in addition to, not instead of, any flag already assigned under steps 5–7.

11. **Compile the substantiation log** (see Output Format). Do not decide materiality, do not decide legal sufficiency, do not rewrite brochure language, and do not tell the CCO what to file — produce the log for their sign-off.

## Output Format

**Form ADV Part 2A — AI Statement Substantiation Log**

Header block: brochure date/version, prior-year version referenced (or "not provided"), inventory as-of date, date log generated.

Table 1, one row per extracted AI-related statement:

| # | Item / Locator | Quoted Statement | Classification | Inventory Match | Status | Note |
|---|---|---|---|---|---|---|

- **Item / Locator**: e.g., "Item 8, ¶3, sentence 2"
- **Quoted Statement**: verbatim text
- **Classification**: Capability Claim / Use Disclosure / Risk Statement (or both, with ambiguity noted)
- **Inventory Match**: the matching inventory row (tool/vendor/use case), "Partial — see Note," or "No match found"
- **Status**: one of — Substantiated / Partially substantiated / `[NEEDS REVIEW: unsubstantiated claim]` / `[NEEDS REVIEW: status mismatch]` / `[NEEDS REVIEW: ambiguous classification]` / Not applicable (Risk Statement)
- **Note**: why flagged — for Partially substantiated, state exactly which portion of the claim (scope, proprietary attribution, AI-characterization) is uncovered using `[NEEDS REVIEW: scope]`; for status mismatch, quote the contradicting phrases from both brochure and inventory; include the enforcement-pattern similarity note from step 10 where applicable

Table 2, one row per inventory entry, checked against the brochure in the reverse direction:

| Inventory Tool | Vendor | Use Case | Deployment Status | Disclosure Status | Note |
|---|---|---|---|---|---|

- **Disclosure Status**: Disclosed / `[NEEDS REVIEW: undisclosed use]` / `[NEEDS REVIEW: inventory incomplete]` (blank deployment status) / Not applicable (not client-facing or advice-generating, e.g. internal-only pilot)
- **Note**: for undisclosed use, name the closest brochure passage checked and why it did not satisfy disclosure (e.g., "Item 4 ¶5 describes this channel but attributes it to human staff only, with no AI/automation language"); for inventory-incomplete, state that deployment status is blank and the disclosure check could not be completed; for hedged use-case text, state explicitly that the hedge was taken at face value and what determination resulted

If a prior-year brochure was supplied, a third short section: "Year-over-year AI language changes," listing additions, removals, and escalations with the flagging logic from step 9. Each escalation entry must name the prior-year language and the current-year language side by side.

Closing line (always included, verbatim in substance): "This log identifies statements requiring substantiation review. It does not determine materiality, legal sufficiency under the Marketing Rule, or whether any gap requires an amendment — those determinations are reserved to the CCO and counsel."

## Auditability Block

- Every row traces to a specific Item number and paragraph/sentence locator — no statement is summarized without its source location.
- A claim is marked Substantiated only if it clears all three checks: use-case coverage is full (step 5), the proprietary/AI-characterization attributes are supported (step 6), and autonomy/oversight language is not contradicted (step 7). Clearing use-case coverage alone is never sufficient to mark Substantiated.
- Partial coverage, a proprietary/AI-characterization mismatch, or an unresolved ambiguity produces **Partially substantiated** with a `[NEEDS REVIEW: scope]` note naming the uncovered portion — never silently rounded up to Substantiated or down to fully unsubstantiated.
- Any autonomy/oversight contradiction between brochure language and the matched inventory row is marked `[NEEDS REVIEW: status mismatch]`, defined and applied per step 7 — this label is never left to appear only in the output table without the rule that produces it being followed.
- Any Capability Claim or Use Disclosure whose described activity matches no inventory use case at all is marked `[NEEDS REVIEW: unsubstantiated claim]` — never treated as supported because a loosely related inventory entry exists.
- Any inventory entry in production/pilot status, in an advice-generating or client-facing use case, with no brochure passage that specifically attributes AI/automated involvement to that function, is marked `[NEEDS REVIEW: undisclosed use]` in Table 2 — a brochure passage describing the same function in purely human-staffed terms does not clear this flag.
- Any statement whose category (Capability Claim vs. Use Disclosure vs. Risk Statement) is genuinely ambiguous from the text is marked `[NEEDS REVIEW: ambiguous classification]` with both plausible classifications listed — never forced into a single bucket to make the table tidier.
- A blank or missing inventory field (e.g., no deployment-status value) is marked `[NEEDS REVIEW: inventory incomplete]` rather than assumed to be production or non-production use. A hedged inventory field (e.g., "not client-facing without review") is taken at face value, with that choice stated explicitly in the Note rather than left implicit.
- Any statement whose AI-role, autonomy, or oversight language escalated relative to the prior-year brochure for the same function is flagged under step 9, with both years' language quoted side by side — an existing inventory match from a prior filing cycle is never treated as covering this year's escalated wording.
- If the prior-year brochure is not provided, the output states this explicitly at the top and omits the year-over-year section rather than inferring what changed.
- Enforcement-pattern notes (step 10) are always phrased as similarity observations ("resembles the superlative-claim pattern in Delphia/Global Predictions") — never as "this violates the Marketing Rule" or any other legal conclusion.

## Constraints

- Do NOT determine whether any flagged gap is material, requires a brochure amendment, or violates the Marketing Rule or any other rule — that is the CCO's and counsel's determination.
- Do NOT rewrite, soften, or propose replacement brochure language — this skill audits, it does not draft.
- Do NOT require a brochure sentence to name a specific tool or vendor before counting an inventory row as support — match on the described function first, and treat a named-tool/vendor disagreement as its own flag rather than as grounds to keep searching for a better row.
- Do NOT mark a claim Substantiated solely because its use case matches an inventory row if the brochure's autonomy/oversight language contradicts that row, or if its "proprietary"/AI-characterization language is unsupported — use Partially substantiated or `[NEEDS REVIEW: status mismatch]` instead.
- Do NOT treat a vendor's marketing claims about its own tool as the firm's substantiation record for using that tool — substantiation must come from the firm's inventory and use records, not the vendor's pitch.
- Do NOT search the web or rely on outside knowledge of what a named AI tool is "generally" capable of — classify and match only against the documents provided.
- Do NOT infer an inventory entry's deployment status, business unit, or use case when the inventory omits it — flag the gap instead. Do NOT silently resolve a hedged inventory field in whichever direction makes the table cleaner — state the call made.
- Do NOT treat a human-staffed or hybrid description of a channel as disclosure of a same-function AI tool's use, even when no AI-related statement was extracted there under step 2.
- Do NOT let an existing inventory match from a prior year silently cover this year's escalated capability language — re-check autonomy/oversight/scope language every cycle, even on tools already in the inventory.
- Do NOT treat the absence of the prior-year brochure as grounds to skip the year-over-year check silently — state that it was skipped and why.
- Do NOT collapse an ambiguous statement into whichever classification produces a cleaner-looking table.
