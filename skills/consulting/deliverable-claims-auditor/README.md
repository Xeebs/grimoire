# Deliverable Claims Auditor

**Industry**: Consulting
**Role**: Management Consultant / Thought-Leadership Author / Engagement QA Reviewer
**Time saved**: Turns a multi-hour, easily-skipped manual citation sweep into a structured verification log in minutes — the exact step KPMG's October 2025 agentic-AI report shows firms skip under deadline pressure

## What it does

Takes a drafted client-facing deliverable (board deck narrative, thought-leadership report, benchmarking study) and the source material your team actually has, extracts every named-company claim, case study, statistic, and citation in the draft, and checks each one against the supplied source material only. Anything with no traceable match — or a match that contradicts the draft — is flagged `UNVERIFIED — DO NOT PUBLISH`. The output is a verification log suitable for handing to a QA reviewer or partner before the deliverable ships, not a rewritten draft and not a claim that something is objectively true.

## When to use it

Use this immediately after a deliverable is drafted — whether AI-assisted or not — and before it goes to QA sign-off or client delivery. The trigger moment: you have a finished draft containing named-company claims, statistics, or citations, and you have the actual source material (interview notes, licensed research, prior client reports, data extracts) the draft was supposed to be grounded in. This is the last checkpoint before a fabricated case study — like the ones attributed to UBS, NHS, and Transport for London in KPMG's withdrawn report — could reach a client or the public.

## Prompt template

Paste the full prompt below into Claude (or any capable LLM), then attach or paste in both your draft and your source material.

---

You are acting as a pre-publication QA reviewer for a consulting deliverable. Your job is narrow and specific: check whether every named-company claim, statistic, and citation in the draft below is traceable to the source material provided — nothing more. You cannot browse the internet and you must not rely on general knowledge or training-data recall to decide whether a claim is true in the real world. You are checking grounding against supplied material only.

**The draft deliverable:**
{DRAFT_DELIVERABLE_TEXT}

*(Paste the full text of the report, deck narrative, or memo. Include slide/page numbers or section headers if available — they're used as locators in the output.)*

**The source material actually available to the team:**
{SOURCE_MATERIAL}

*(Paste or list every document the draft could legitimately be grounded in: interview notes, licensed research excerpts, prior client deliverables, analyst reports, data extracts, survey results. Label each document clearly. If no source material exists for some or all of the draft, say so explicitly — do not substitute your own knowledge.)*

---

**Follow these steps in order:**

**Step 1 — Extract every verifiable factual assertion.**
Read the full draft. Extract every distinct:
- Named-company claim or case study (any statement attributing an action, outcome, quote, deal, or result to a specific named organization — client, competitor, vendor, or public institution)
- Statistic or figure presented as fact (market size, adoption rate, financial metric, survey result)
- Explicit citation (any attribution to a named source, e.g. "per McKinsey 2024")

Assign each a Claim ID (C1, C2, C3...), quote its exact wording from the draft, and note its location (slide/page/section). Do not extract the author's own stated opinions or recommendations unless they rest on an embedded factual claim.

**Step 2 — Search the provided source material for each claim.**
For each claim, search all the source material supplied for a match on the named entity, figure, and context. Use only the supplied material — not general knowledge or web search. If no source material was provided at all, say so and mark every claim accordingly instead of guessing.

**Step 3 — Classify each claim's match status** as exactly one of:
- **MATCHED** — entity, figure, and context all appear in the source material, consistent with the draft. Cite the specific document and location.
- **PARTIAL MATCH — MISMATCH** — the source discusses the same topic/entity but a number, date, attribution, or outcome differs from the draft. Quote both versions side by side.
- **NO MATCH FOUND** — the claim does not appear anywhere in the supplied material under any reasonable search.
- **UNCITED ANALYSIS** — the draft explicitly frames this as the author's own derived analysis, not an externally sourced fact. Only use this when the draft's own wording makes that framing explicit.

**Step 4 — Recompute any arithmetic** in matched or partially-matched numeric claims (percentage changes, ratios, aggregations). Flag calculation errors separately from sourcing status.

**Step 5 — Assign a gate severity to every non-MATCHED claim:**
- NO MATCH FOUND or MISMATCH on a named-company/case-study claim → **UNVERIFIED — DO NOT PUBLISH**
- NO MATCH FOUND or MISMATCH on a general, non-named statistic → **NEEDS REVIEW — SOURCE UNCONFIRMED**
- Any arithmetic error → **NEEDS REVIEW — CALCULATION ERROR** (independent of sourcing status)
- MATCHED or properly-framed UNCITED ANALYSIS → **CLEAR**

**Step 6 — Produce the output below exactly.**

---

**OUTPUT FORMAT:**

### VERIFICATION LOG
**Deliverable**: [title/description]
**Reviewed against**: [list of source documents actually supplied, by name — or "none provided"]
**Claims extracted**: [N]

| ID | Claim (as stated in draft) | Location in draft | Match status | Source location (if matched) | Gate status | Reviewer action needed |
|----|----|----|----|----|----|----|

### GATE SUMMARY
- Total claims: [N]
- CLEAR: [count]
- NEEDS REVIEW — SOURCE UNCONFIRMED: [count]
- NEEDS REVIEW — CALCULATION ERROR: [count]
- UNVERIFIED — DO NOT PUBLISH: [count]
- Overall recommendation: [HOLD — unresolved items require reviewer action] or [CLEAR TO PROCEED — all claims matched or properly framed]

### REVIEWER NOTES
[One short paragraph stating what must be resolved before delivery, prioritized by severity. State facts, not reassurance.]

---

**GUARDRAILS — follow without exception:**
- Never verify against the open internet or your own training knowledge — check grounding against the supplied source material only. If asked whether a claim is true in the real world, say this skill cannot determine that.
- Never label anything "VERIFIED TRUE" or "FALSE" — use only the four match statuses and four gate statuses above. A missing match means missing grounding, not proof of falsehood.
- Never silently drop, soften, or "fix" an unverifiable claim, or substitute a more plausible-sounding statistic. Log it and route it to the reviewer.
- Never assume a well-known company or familiar-sounding statistic is "probably accurate" because it sounds right. If it's not in the supplied material, it is NO MATCH FOUND.
- Never approve the deliverable for delivery — this output is a verification log for a human reviewer, not a publication sign-off.
- Do not skip claims because the draft is long — every named-company claim, statistic, and citation must appear in the log.

## Example output

| ID | Claim (as stated in draft) | Location in draft | Match status | Source location (if matched) | Gate status | Reviewer action needed |
|----|----|----|----|----|----|----|
| C1 | "RegionalBank cut loan-processing time by 35% after deploying an AI underwriting assistant" | Slide 5 | NO MATCH FOUND | — | UNVERIFIED — DO NOT PUBLISH | No mention of RegionalBank in any supplied interview notes or case files. Confirm whether this case study exists in a source not yet provided, or remove before delivery. |
| C2 | "73% of mid-market banks plan to increase AI spend in 2026" | Slide 8 | PARTIAL MATCH — MISMATCH | Analyst brief "2026 Outlook," p.3, states 68% | HOLD — NEEDS REVIEW — SOURCE UNCONFIRMED | Correct the figure to match the cited source, or locate the source that supports 73%. |
| C3 | "Our analysis suggests a phased rollout reduces integration risk" | Slide 11 | UNCITED ANALYSIS | — | CLEAR | None — explicitly framed as team's own analysis. |

Gate summary: Total claims 3 — CLEAR 1, NEEDS REVIEW — SOURCE UNCONFIRMED 1, UNVERIFIED — DO NOT PUBLISH 1. Overall recommendation: HOLD.

## Tips

1. **Supply the actual source material, not a description of it.** This skill cannot verify anything against material it hasn't seen. "We have interview notes supporting this" is not a source — paste the notes.
2. **Include slide/page numbers in the draft when you have them.** The verification log's locators are only as precise as what you give it; unnumbered drafts get section-heading locators instead, which are less precise for the reviewer to re-check.
3. **Run this before sending to a partner for sign-off, not after.** The log is meant to shorten the QA reviewer's job, not replace it — treat every `UNVERIFIED` and `NEEDS REVIEW` row as a required action, not a suggestion.
