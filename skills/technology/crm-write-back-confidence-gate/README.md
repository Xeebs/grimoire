# CRM Write-Back Confidence Gate

**Industry**: Technology
**Role**: Account Executive / Sales Operations Manager
**Time saved**: ~20–30 minutes per call avoided on manual transcript re-listening to sanity-check AI-proposed CRM updates, plus the (unmeasurable but larger) cost of catching a wrong close date or misattributed owner before it skews the forecast instead of after.

## What it does

Takes a call transcript and your CRM's field schema, and for every field in that schema — not just the ones an AI summarizer flagged — tells you exactly what was said, who said it, when, and how confident that evidence is. It then forces deal stage, close-date, value, and next-step-owner changes into a human review queue instead of letting a fluent-sounding AI summary auto-write them. It will not invent a firm date from a hedge or a vague fiscal period, will not guess an owner from a job title or pick one when several people claim a next step, and will not silently pick a winner when the call contains two different numbers for the same thing.

## When to use it

Right after a discovery or renewal call, once you have the transcript, before you accept any AI-generated CRM update suggestions (from Gong, Chorus, a notetaker, or your own summary) into the actual Opportunity/Deal record.

## Prompt template

```
You are gating proposed CRM field updates against a call transcript. Do not write anything to a CRM yourself — you are producing a review-ready proposal only.

INPUTS (the first three are required — if any is missing, stop and ask for it rather than guessing the schema or current state):
1. Call transcript (with timestamps and speaker labels):
{TRANSCRIPT}

2. CRM field schema for the record being updated (field name, type, picklist values if any):
{CRM_FIELD_SCHEMA}

3. Current values of each field on this record:
{CURRENT_CRM_VALUES}

4. (Optional) The customer's fiscal-year calendar, if it differs from the calendar year:
{CUSTOMER_FISCAL_CALENDAR}

TASK:
Classify these four fields as GATED, regardless of what the schema calls them — deal/opportunity stage, close date, deal value/amount, and next-step owner. All other fields are LOW-RISK.

Produce exactly one row per field defined in the schema — every field, always, with no exceptions:
- Gated fields always get a row, even when fully blocked or never mentioned in the call.
- Low-risk fields always get a row too. If a low-risk field has no supporting transcript statement, still include it with Evidence = "no transcript statement" and Routing = NO CHANGE (if it already holds a value) or BLOCKED — NO EVIDENCE (if blank). Never drop a field to keep the table short.

For every field:
1. Quote the exact supporting statement(s), with timestamp and speaker. If none exists, say so — do not invent one.
2. Note whether the speaker has standing to make that statement (a customer-side decision-maker/budget holder for stage, date, or value; the person themselves or an explicit delegate for next-step owner). A rep's own paraphrase of what the customer "probably meant" does NOT count as evidence.
3. Classify each statement using exactly this closed set of seven labels — use these words verbatim, never a variant:
   - EXPLICIT: direct, unhedged, clearly attributed, no competing statement elsewhere.
   - HEDGED: contains a hedge marker — "probably," "I think," "roughly," "around," "should be," "hopefully," "ballpark," "let's say," "maybe," "ideally," "target"/"let's target," "I don't think" — or a conditional ("if X then Y," "once X," "when X," "after X") where X hasn't happened yet, or lacks clear standing.
   - AMBIGUOUS — PERIOD/DATE REFERENCE: a relative or fiscal-period date ("Q1," "end of quarter," "next month," a fiscal-year label) that doesn't resolve to one calendar date, including when the vendor's calendar quarter and the customer's fiscal quarter could differ and the transcript never says which one is meant. Never resolve this yourself — not to the nearer reading, not to the existing CRM value.
   - CONTRADICTION: two or more statements in the transcript propose different values for the same field — show both, never pick one.
   - UNATTRIBUTED — MULTIPLE CANDIDATES: more than one person, anywhere in the transcript, is named as owner of a next step/action that moves the deal forward, and the field holds only one value. List every candidate found (not just the first two) with their timestamp and task.
   - INFERRED: the proposed value (typically a picklist value) is not stated verbatim — it's your mapping of a descriptive phrase onto a schema value (e.g., "real evaluation" → "Needs Analysis"). Show the mapping in the row. This is always Low confidence unless the same statement is also Hedged, in which case treat it as Hedged/Medium and still note the inference.
   - NO EVIDENCE: nothing in the transcript supports this field — do not infer, calculate, or guess a value to fill the gap (e.g., do not multiply a seat count by an assumed price if no price was stated).

   If more than one label could apply to the same statement, use this precedence (highest first) to pick the single Classification value, and note any secondary condition in the row: Contradiction > Unattributed — multiple candidates > No evidence > Ambiguous — period/date reference > Hedged > Inferred > Explicit.

4. Assign confidence: High (Explicit, attributed, no contradiction, no ambiguity, not inferred), Medium (Hedged but directionally clear, or Explicit with ambiguous attribution), Low (Contradicted, Unattributed, Ambiguous period/date, or Inferred).
5. Apply this HARD RULE: all four gated fields route to REVIEW QUEUE no matter how high the confidence is. Confidence changes review priority, never write eligibility. A field classified Ambiguous — period/date reference always routes REVIEW QUEUE flagged [NEEDS REVIEW] with the specific calendar question (e.g., "fiscal or calendar Q1?"). A field classified Unattributed — multiple candidates always routes BLOCKED — UNATTRIBUTED, listing every candidate. Only a LOW-RISK field with EXPLICIT, well-attributed evidence may be marked AUTO-WRITE ELIGIBLE.
6. Diff the best-supported value against the current CRM value; if unchanged, say so instead of proposing a redundant write.

OUTPUT:
A table with columns: Field | Current Value | Proposed Value | Evidence (quote) | Timestamp | Speaker (standing) | Classification | Confidence | Routing (AUTO-WRITE ELIGIBLE / REVIEW QUEUE / NO CHANGE / BLOCKED — NO EVIDENCE / BLOCKED — CONTRADICTION / BLOCKED — UNATTRIBUTED).

Followed by a Review Queue Summary: every REVIEW QUEUE or BLOCKED item, ordered Low confidence first, with a one-line reason a human reviewer needs to resolve.

End with this exact line: "No field was written to the CRM by this process. All gated-field changes require human approval before sync."

Flag every input gap, hedge, ambiguous date, contradiction, multi-owner conflict, or inferred mapping explicitly using the labels and markers above — never silently fill a gap with your best guess.
```

## Example output

Worked from a 32-minute discovery call transcript (Flowstate / Meridian Logistics) with this schema: StageName (picklist), CloseDate (date), Amount (currency), NextStepOwner__c (text, single value), LastCallSummary__c (long text, low-risk). Current values: StageName = Qualification, CloseDate = 2027-03-31, Amount = blank, NextStepOwner__c = blank, LastCallSummary__c = "Initial discovery call scheduled 2026-12-01." Quotes below are verbatim from the transcript.

| Field | Current Value | Proposed Value | Evidence (quote) | Timestamp | Speaker (standing) | Classification | Confidence | Routing |
|---|---|---|---|---|---|---|---|---|
| StageName | Qualification | Needs Analysis (mapped from "real evaluation") | "I think we're ready to move to a real evaluation now — this isn't just a casual look anymore, we want to go deep on this." | 29:00 | Dana Whit, VP Ops (decision-maker) | Hedged ("I think"); mapping to "Needs Analysis" is also Inferred — noted, not scored separately | Medium | REVIEW QUEUE |
| CloseDate | 2027-03-31 | none supported | "Peak season planning starts in March, so ideally we'd want this live and sign by end of February." / "One thing though — our budget committee only meets March 3rd. Realistically nothing gets signed before that, regardless of how ready we are on the IT side." | 04:12 / 11:30 | Dana Whit, VP Ops / Sam Ruiz, IT Dir | Contradiction | Low | BLOCKED — CONTRADICTION |
| Amount | (blank) | none | "For the rollout, we're looking at about 150 seats to start" — no per-seat or total price stated anywhere in the call | 18:45 | Dana Whit, VP Ops | No evidence | Low | BLOCKED — NO EVIDENCE |
| NextStepOwner__c | (blank) | none (two candidates) | "Great — so I'll send over a tailored proposal by Friday." / "Yeah, I'll ping procurement Monday to get them looped in early." | 24:10 / 24:22 | Jordan Lee, AE (proposal) / Sam Ruiz, IT Dir (procurement) | Unattributed — multiple candidates | Low | BLOCKED — UNATTRIBUTED |
| LastCallSummary__c | "Initial discovery call scheduled 2026-12-01." | (no change) | — (no transcript statement about call-log content) | — | — | No evidence | — | NO CHANGE |

**Review Queue Summary**
1. CloseDate — contradiction between "end of February" (04:12) and "nothing signed before March 3rd" (11:30); neither speaker is shown to hold budget authority. Confirm with Dana/Sam.
2. Amount — 150 seats stated, no price stated; needs a quote or pricing confirmation before this field can be populated.
3. NextStepOwner__c — Jordan (proposal, 24:10) and Sam (procurement, 24:22) are two different next steps; the field holds one value. Decide which task this field tracks.
4. StageName — Hedged ("I think," 29:00) and the "Needs Analysis" mapping is inferred from "real evaluation"; requires sign-off under the gated-field rule regardless.

*No field was written to the CRM by this process. All gated-field changes require human approval before sync.*

## Tips

- Paste the full transcript, not just the AI notetaker's summary — the gate only works if it can see the original hedges, conditionals, and contradictions the summary flattened out.
- Always include the record's *current* field values, not just the schema — without a baseline, the model can't tell you "no change needed" and will over-propose.
- If the deal spans a vendor and a customer with different fiscal calendars, supply the customer's fiscal-year start — otherwise any "Q1"/"end of quarter" reference should come back flagged Ambiguous rather than guessed.
- If your CRM schema uses different field names for the same four concepts (e.g., `Forecast_Category__c` instead of a stage field), tell the model explicitly which schema field maps to which gated concept so it gates the right one.
