---
name: discovery-deficiency-verification-auditor
description: Verifies an AI-generated list of asserted discovery deficiencies against the opposing party's actual served Rule 34/33 responses and objections, request by request, before the deficiencies are escalated to a meet-and-confer letter or motion to compel, for litigation associates and discovery counsel.
industry: legal
role: Litigation Associate / Discovery Counsel (with supervising partner sign-off)
trigger: After receiving the opposing party's Rule 34 (RFP) or Rule 33 (interrogatory) responses and running them through an AI tool that produced a list of asserted deficiencies, and before any of those deficiencies are raised in a deficiency letter, a meet-and-confer email, or a motion to compel.
---

## Context

A litigation associate has just received the opposing party's discovery responses and has run them — alone or alongside colleagues — through an AI tool to flag boilerplate objections, incomplete answers, and privilege-log gaps. That first-pass list is useful but unverified: in *White v. Walmart* (S.D. Ind., No. 25-cv-01120, Apr. 14, 2026), a court held that an attorney who pasted responses into an AI tool and raised its output with the court as a list of deficiencies — without checking the output against the actual response text and without a genuine conference — did not satisfy the duty to meet and confer in good faith. The failure mode is not using AI to spot candidate deficiencies; it is treating the AI's list as verified fact and skipping the step where a human checks each claim against the record before it goes into a letter, an email to opposing counsel, or a motion.

This skill is that missing verification step. It does not generate the deficiency list (the practitioner's existing AI tool, or their own first read, already did that) and it does not draft the meet-and-confer letter (that still requires an attorney's judgment and a genuine conference). It sits strictly between the two: it takes the AI-generated list, checks each item against the quoted request and response text, and produces a verified agenda limited to what the record actually supports — so the attorney walks into the conference with claims they can defend if opposing counsel pushes back or the court asks for specifics.

## Required inputs

The practitioner must supply:

1. **The propounded requests, verbatim and numbered** — the Rule 34 requests for production and/or Rule 33 interrogatories as served, with their original numbering (RFP No. 1, Interrogatory No. 7, etc.).
2. **The served responses and objections, verbatim and numbered** — the opposing party's full response to each numbered request, including the complete text of any objection, not a summary of it.
3. **The AI-generated deficiency list** — whatever a prior AI tool (or the attorney's own first-pass notes) produced, in whatever form it exists (bullet list, table, memo).
4. **Optional: the privilege log**, if any flagged deficiency concerns a privilege-log gap. If a deficiency references the log but the log itself is not supplied, the skill does not infer the log's contents — see Auditability.
5. **Optional: the governing meet-and-confer rule** — a local rule, standing order, or FRCP 37(a)(1) certification requirement. If not supplied, the skill does not assume a specific rule's procedural requirements beyond the general good-faith-conference principle and flags that gap.

If any numbered request is missing a corresponding response in the input (a gap in what was provided, not necessarily a gap in what was served), the skill flags that specific request number as unverifiable rather than assuming the response was silent or deficient.

## Instructions

1. **Index the record.** Build an internal map of request number → exact request text → exact response/objection text, preserving verbatim wording. Do not paraphrase request or response language at this stage.
2. **Walk the AI-generated deficiency list item by item.** For each asserted deficiency:
   a. Attempt to tie it to a specific request number. If the list already cites one, confirm it matches the indexed record. If it doesn't cite one, search the indexed responses for the one the claim most plausibly concerns.
   b. If no request/response pairing can be established with reasonable confidence, classify the item **UNTRACEABLE** and stop processing it further — do not guess which request it meant.
   c. If a pairing is established, compare the deficiency claim against the verbatim response text for that request.
3. **Classify each traceable item** into exactly one of:
   - **CONFIRMED** — the quoted response text itself substantiates the claim (e.g., the response text is a general/boilerplate objection with no responsive answer following it; the response explicitly withholds documents "subject to and without waiving" the objection with no further production stated; a privilege-log entry — if supplied — omits a required element like date, author, or basis).
   - **NOT SUPPORTED** — the quoted response text contradicts the AI tool's characterization (e.g., the objection is followed by a substantive answer or a stated production; the "incomplete" response actually answers each subpart; the claimed missing log entry is present in the log supplied).
   - **NEEDS ATTORNEY REVIEW** — the response text is consistent with the claim but resolving it requires legal judgment the skill must not make on its own (e.g., whether a given objection is legally "boilerplate" versus a legitimate, fact-specific objection; whether a partial production is adequate under proportionality; whether a privilege-log entry is legally sufficient even though all fields are present).
4. **Do not resolve NEEDS ATTORNEY REVIEW items yourself.** State the specific judgment call required; do not supply a legal conclusion in its place.
5. **Build the verified conferral agenda** from CONFIRMED and NEEDS ATTORNEY REVIEW items only. NOT SUPPORTED and UNTRACEABLE items are excluded from the agenda but listed separately with the reason for exclusion, so the attorney can override if they disagree with the skill's read.
6. **Never draft the meet-and-confer letter, email, or motion-to-compel language itself.** The agenda is an input to one of those documents, produced by the attorney separately — not a substitute for it.
7. **Attach the disclaimer block** (see Constraints) to every output, regardless of how many items were confirmed.

## Output format

```
DISCOVERY DEFICIENCY VERIFICATION — [Matter name/number] — [Date]
Prepared for: [Attorney name] | Reviewed against: [N] requests / [N] AI-flagged deficiencies

== SECTION 1: VERIFICATION SUMMARY ==
Table columns: Request No. | AI-Flagged Claim (paraphrased) | Status (CONFIRMED / NOT SUPPORTED / NEEDS ATTORNEY REVIEW / UNTRACEABLE) | Response Text Relied On (verbatim quote, with ellipses only for length, never for substance)

== SECTION 2: VERIFIED CONFERRAL AGENDA (CONFIRMED + NEEDS ATTORNEY REVIEW ONLY) ==
For each included item, grouped by request number:
- Request No. [X]: [verbatim request text]
- Response as served: "[verbatim response text]"
- Deficiency claim: [restated specifically]
- Status: CONFIRMED | [NEEDS ATTORNEY REVIEW: specific judgment call required]
- Discussion point for conferral: [one sentence — what to raise and why the record supports raising it]

== SECTION 3: EXCLUDED FROM AGENDA ==
- NOT SUPPORTED items: request number, the AI claim, the response text that contradicts it, one-line reason for exclusion.
- UNTRACEABLE items: the AI claim as given, and why it could not be matched to a specific request/response.

== SECTION 4: INPUT GAPS ==
Any [NEEDS REVIEW: ...] markers raised during indexing (missing responses, missing privilege log, missing governing rule) consolidated in one place.

== SECTION 5: ATTORNEY SIGN-OFF (required before use) ==
"This verification is a text-matching check, not a substitute for attorney judgment or for a genuine, good-faith meet-and-confer conference. No item above, including CONFIRMED items, may be represented to opposing counsel or the court as the product of a conference until one has actually occurred. Supervising attorney review and sign-off required before escalation: ____________"
```

## Auditability

- Every CONFIRMED or NOT SUPPORTED classification quotes the exact response text it relies on, in quotation marks, pulled verbatim from the input. If the exact text supporting a classification cannot be located in the supplied record, the item is marked **UNTRACEABLE**, never approximated or paraphrased into a quote.
- Every NEEDS ATTORNEY REVIEW item states the specific judgment call withheld (e.g., `[NEEDS ATTORNEY REVIEW: whether this objection's language, though repeated across 6 requests, is factually tied to this request's scope or is boilerplate — a legal determination this check cannot make]`).
- Any request number present in the propounded requests but missing a corresponding served response in the supplied input is flagged `[NEEDS REVIEW: no response provided for Request No. X — not verified, not assumed deficient]`.
- Any deficiency claim referencing the privilege log when no log was supplied is flagged `[NEEDS REVIEW: privilege log not provided — claim not verified against log contents]`.
- Any claim about the governing meet-and-confer rule's specific procedural requirements (e.g., required notice period, certification format) is flagged `[NEEDS REVIEW: governing rule not supplied — general good-faith-conference principle only, not a specific procedural checklist]` rather than assuming FRCP 37(a)(1) or any particular local rule applies.
- The output never states or implies that a conference has occurred; Section 5 is mandatory on every output, including when every item is CONFIRMED.

## Constraints

- Never draft the actual deficiency letter, meet-and-confer email, or motion-to-compel brief. Output only the verified agenda that feeds into one of those documents, drafted separately by the attorney.
- Never represent, or supply language that could be copied into a representation, that a genuine meet-and-confer conference took place. The skill's output is a pre-conference verification artifact only.
- Never assert that a privilege-log entry is legally sufficient or insufficient as a matter of law — only report which fields/elements are present or absent in the log text supplied, and route the sufficiency determination to NEEDS ATTORNEY REVIEW.
- Never characterize an objection as "boilerplate" as a final legal conclusion — only observe whether the objection text is repeated verbatim or near-verbatim across requests, and route the ultimate characterization to NEEDS ATTORNEY REVIEW.
- Never infer the contents of documents, logs, or responses that were not supplied. A deficiency about something missing from the record is checked only against what the record contains, never against assumptions about what the missing material would say.
- Never silently drop an AI-flagged deficiency. Every item on the input list appears in either Section 2 or Section 3 of the output — none are discarded without a stated reason.
- Never soften the Section 5 disclaimer or make it conditional — it is attached regardless of how clean the verification results are.
