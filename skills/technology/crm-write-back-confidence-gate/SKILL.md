---
name: crm-write-back-confidence-gate
description: Given a sales call transcript and a CRM field schema, proposes field-level CRM updates with transcript citations and confidence ratings, and hard-routes deal stage, close date, deal value, and next-step owner changes to human review instead of auto-writing them from hedged or unattributed language.
industry: technology
role: Account Executive / Sales Operations Manager
trigger: Right after a discovery or renewal call, when an AI call-summary or notetaker tool has produced action items and proposed CRM field changes, and the AE or RevOps manager is about to accept those changes into the CRM record
---

## Context

An AE finishes a discovery or renewal call. A call-intelligence tool (Gong, Chorus, Oliv, a notetaker, or an AI summarizer) has already produced a transcript and a draft action-item list. The AE or their RevOps manager is now at the moment of truth: deciding which of those draft updates actually get written into Salesforce/HubSpot fields — deal stage, close date, deal amount, and who owns the next step.

This is the highest-risk moment in the workflow, not the summarization step. Practitioners and vendors report two recurring failure modes at exactly this point: (1) a hedged statement ("we're probably looking at Q2, budget permitting") gets flattened into a firm `CloseDate`, and (2) a quarter or name gets misheard or misattributed, producing a wrong `NextStepOwner` or `CloseDate` that the rep never catches because the summary reads fluently and nothing in it signals uncertainty. The practitioner invoking this skill has: a transcript (with timestamps and speaker labels), the CRM's field schema for the object being updated, and the record's current field values.

## Instructions

1. **Ingest inputs.** Require: (a) the call transcript with timestamps and speaker labels, (b) the CRM field schema for the relevant object (field names, types, and which fields are picklist/date/currency), and (c) the current value of each field on the record being updated. If any of these three is missing, stop and ask for it — do not proceed on a partial input by guessing the schema or the current state. Optional: (d) the customer's fiscal-year calendar, if a date field is in play. If (d) is omitted and the transcript contains a period-only or relative date reference (see step 4), flag it as Ambiguous rather than guessing which calendar the speaker means.

2. **Classify every field in the schema into one of two tiers:**
   - **Gated fields** (always, regardless of source wording): deal/opportunity **stage**, **close date**, **deal value/amount**, and **next-step owner** (or whatever field in the given schema serves that role — e.g. `NextStepOwner__c`). Treat any field semantically equivalent to these four as gated even if its label differs.
   - **Low-risk fields**: free-text call notes/summary logs, activity timestamps, and similar fields that do not drive forecast, commitment, or ownership.

3. **For each gated field, scan the full transcript for every statement relevant to it.** For each candidate statement, extract:
   - The exact quote
   - Timestamp and speaker
   - Whether the speaker has standing to make that statement (a customer-side decision-maker or budget holder for stage/date/value; the person themselves or someone explicitly delegating for next-step owner) — a rep's own paraphrase or a non-decision-maker's guess does not count as standing

4. **Classify each candidate statement using exactly this closed set of seven values** (use these labels verbatim everywhere — table, review queue summary, and any worked example — never a variant or an undefined term):
   - **Explicit** — a direct, unhedged, attributable statement from a speaker with standing ("We're signing by March 15," said by the named decision-maker), with no competing statement elsewhere in the transcript.
   - **Hedged** — contains a hedge marker, OR is stated by someone without clear standing. Hedge markers: "probably," "I think," "roughly," "around," "should be," "hopefully," "ballpark," "let's say," "maybe," "ideally," "target" / "let's target," "I don't think." Also hedged: a conditional "if X then Y," and "once X," "when X," "after X" — whenever the condition X is still outstanding (not yet satisfied) at the time of the call. ("I'll own the PO once legal clears the redlines" is Hedged because "legal clears the redlines" has not happened yet.)
   - **Ambiguous — period/date reference** — the statement names a relative, fiscal, or period-only date ("Q1," "end of quarter," "next month," "early next year," a fiscal-year label) that does not resolve to one calendar date — including when fiscal and calendar period boundaries could differ (e.g., a vendor's calendar Q1 vs. a customer's fiscal Q1) and the transcript never states which one the speaker means. Never convert this to a specific calendar date by picking the nearer or more "likely" reading, and never default to the field's existing CRM value to resolve it.
   - **Contradiction** — two or more statements in the transcript propose different values for the same field.
   - **Unattributed — multiple candidates** — more than one person is named, anywhere in the transcript, as the owner of a next step or action relevant to moving the deal forward, and the field accepts only one value.
   - **Inferred** — the proposed value (typically a picklist value) is not stated verbatim in the transcript; it is derived by mapping a descriptive phrase onto a schema value (e.g., mapping "real evaluation" to the picklist value "Needs Analysis," or "moving forward" to "Renewal Negotiation").
   - **No evidence** — the field has no supporting statement anywhere in the transcript; never substitute an inference, a seat-count-times-assumed-price calculation, a role-based guess, or any other derived value when the transcript does not state it.

   **Precedence when more than one label could apply to the same field**, highest first: Contradiction > Unattributed — multiple candidates > No evidence > Ambiguous — period/date reference > Hedged > Inferred > Explicit. Use the single highest-precedence label that applies as the Classification value. If a lower-precedence condition also applies (most commonly: a Hedged statement whose picklist mapping is also Inferred), note that secondary condition in the Evidence/Classification cell so the reviewer sees both, and let the confidence rule for the higher-precedence label (step 7) govern the Confidence rating — do not apply both confidence rules.

5. **Detect contradictions.** If two or more statements in the transcript propose different values for the same field, surface all of them with their timestamps — never silently prefer the later, the more senior speaker, or the "more likely" value.

6. **Apply the hard routing rule.** Gated fields are ALWAYS routed to the human review queue, regardless of confidence — High confidence changes the review priority/ordering, it never unlocks auto-write for a gated field. Low-risk fields with an Explicit, well-attributed statement may be marked auto-write eligible; low-risk fields that are Hedged, Ambiguous, Inferred, or have No evidence are still routed to review (or NO CHANGE — see step 8/Output Format). In addition:
   - Any field classified **Ambiguous — period/date reference** always routes `REVIEW QUEUE` and is flagged `[NEEDS REVIEW]` with the specific calendar question the reviewer must resolve (e.g., "fiscal or calendar Q1?").
   - Any field classified **Unattributed — multiple candidates** always routes `BLOCKED — UNATTRIBUTED`, listing every candidate found — not just the first two — each with their own timestamp and the specific task they claimed ownership of.

7. **Assign a confidence rating per candidate update:**
   - **High** — Explicit, clearly attributed, no contradiction, no ambiguity, and not an inferred mapping.
   - **Medium** — Hedged but directionally consistent, or Explicit with ambiguous attribution/standing.
   - **Low** — Contradicted, Unattributed — multiple candidates, Ambiguous — period/date reference, or Inferred. Any picklist value not stated verbatim in the transcript is an inference: classify it Inferred (step 4) and rate it Low confidence regardless of how directly worded the underlying statement is, and show the mapping reasoning in the row (e.g., "'real evaluation' → mapped to picklist value 'Needs Analysis'") — unless the same statement is independently Hedged (per the step-4 precedence rule), in which case the Hedged/Medium confidence rule governs instead and the inference is still noted in the row, not silently dropped.

8. **Diff against current CRM value.** If the transcript's best-supported value matches what's already in the CRM, state "no change" rather than proposing a redundant write.

9. **Never compute a value the transcript doesn't state.** If seats/units are mentioned but price isn't (or vice versa), do not multiply to produce an `Amount` — mark it blocked for no evidence. Only perform arithmetic the transcript's own numbers make explicit (e.g., the speaker states both unit count and unit price).

## Output Format

Produce two sections:

**1. Field-by-Field Evidence Table** — exactly one row per field defined in the schema, always, with no exceptions:
   - Every gated field (stage, close date, amount, next-step owner) always gets a row, even when fully blocked or never mentioned in the call.
   - Every low-risk field also always gets a row. If a low-risk field has no supporting transcript statement, still include it: Evidence = "no transcript statement", Timestamp/Speaker = "—", Classification = No evidence, and Routing = `NO CHANGE` if the field already holds a non-blank current value, or `BLOCKED — NO EVIDENCE` if it is blank.
   - Never drop a field from the table to keep it short, and never silently fold a low-risk field into the summary prose instead of giving it a row.

| Field | Current Value | Proposed Value | Evidence (quote) | Timestamp | Speaker (standing) | Classification | Confidence | Routing |
|---|---|---|---|---|---|---|---|---|

Routing is one of: `AUTO-WRITE ELIGIBLE` (low-risk field, Explicit only), `REVIEW QUEUE` (any gated field with supported evidence, including Ambiguous and Inferred; or any Hedged/Medium-or-Low low-risk field), `NO CHANGE` (low-risk field, no transcript statement, current value already stands), or `BLOCKED — NO EVIDENCE` / `BLOCKED — CONTRADICTION` / `BLOCKED — UNATTRIBUTED`.

**2. Review Queue Summary** — a short list, ordered by confidence (Low first — these need the most scrutiny), of every item routed to REVIEW QUEUE or BLOCKED, with a one-line reason the human reviewer needs to resolve it.

Close with an explicit statement: *"No field was written to the CRM by this process. All gated-field changes require human approval before sync."*

## Auditability

- Every proposed value for a gated field must carry its exact supporting quote, timestamp, and speaker. A value with no such citation must never appear as a plain proposed value — it is marked `BLOCKED — NO EVIDENCE` instead.
- Use only the seven classification labels defined in step 4 (Explicit, Hedged, Ambiguous — period/date reference, Contradiction, Unattributed — multiple candidates, Inferred, No evidence), spelled identically everywhere in the output. Never introduce a classification term that isn't in that set.
- Hedge markers and outstanding conditionals (see the list in step 4) force a downgrade to Medium/Low confidence and, for low-risk fields, force REVIEW QUEUE routing rather than auto-write — this must be visible in the Classification column, not just reflected silently in the final number.
- A period-only or relative date reference (e.g., "Q1," "end of quarter") is never silently converted to a calendar date. It is classified Ambiguous — period/date reference, routed `REVIEW QUEUE`, and flagged `[NEEDS REVIEW]` with the specific calendar question the reviewer must answer (e.g., "fiscal or calendar Q1?").
- A picklist value inferred from descriptive language rather than stated verbatim (e.g., "real evaluation" → "Needs Analysis") is classified Inferred, with the mapping reasoning shown in the row — never presented as if the transcript used that exact term.
- Contradictory statements about the same field are both shown, each with its own timestamp/speaker, under `BLOCKED — CONTRADICTION` — the skill does not pick a winner.
- When more than one person is named as owner of a next step, every candidate is listed with their own timestamp and task under `BLOCKED — UNATTRIBUTED` — not just the first two found, and no single owner is silently chosen.
- Statements from a speaker without standing (a rep summarizing on the customer's behalf, or a participant with no evident decision authority) are marked Hedged and routed accordingly, not silently accepted.
- Gated-field routing to REVIEW QUEUE is stated as a hard rule in the output, not as a confidence-dependent judgment call — so a reviewer scanning the table can trust that "High confidence" never means "already written."
- Low-risk fields are never omitted from the table for lack of evidence — they get a `NO CHANGE` or `BLOCKED — NO EVIDENCE` row instead of silent exclusion.

## Constraints

- Never auto-write, or represent as already written, any value for a gated field (stage, close date, amount/value, next-step owner) — these always go to the review queue regardless of confidence.
- Never invent, infer, or compute a date, name, dollar amount, or stage that is not directly stated in the transcript — including by arithmetic on partial numbers (e.g., seats without price) or by assuming a role implies ownership of the next step.
- Never resolve a contradiction between two transcript statements by choosing one — surface both.
- Never omit any field — gated or low-risk — from the output table to keep it clean, even when it is fully blocked or has no transcript support.
- Never treat a rep's paraphrase or summary of what the customer "probably meant" as equivalent evidence to the customer's own words.
- Never resolve a period-only or relative date reference ("Q1," "end of quarter," "next month") to a specific calendar date — classify it Ambiguous and route it to review with the specific calendar question stated.
- Never pick a single owner for `NextStepOwner__c` (or its schema equivalent) when more than one person is named as owning a next step — list every candidate and block the field as Unattributed.
- Never use a classification label outside the closed set defined in step 4.
- Never claim or imply that this skill performs the actual CRM write — it produces a review-ready proposal only; the write itself is a separate, human-approved action.
