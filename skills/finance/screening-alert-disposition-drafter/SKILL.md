---
name: screening-alert-disposition-drafter
description: Reconciles a sanctions/watchlist/PEP screening alert field-by-field against the firm's authoritative customer and transaction records, then drafts a disposition narrative (true-positive/false-positive/needs-review) citing the specific source field each finding draws from, for AML/BSA compliance analysts at the alert-investigation step before any SAR decision.
industry: finance
role: AML/BSA Compliance Analyst (Sanctions and Watchlist Alert Investigation)
trigger: Immediately after a sanctions, OFAC/consolidated-list, or PEP screening alert fires and the analyst has pulled the corresponding customer/KYC record and relevant transaction context, before logging a true-positive/false-positive disposition in the case management system
---

## Context

A screening alert has just fired — a name-matching engine flagged a customer, counterparty, or transaction party against a sanctions list, consolidated watchlist, or PEP database. Vendor and practitioner materials on alert adjudication describe name-matching engines as producing a high volume of alerts that turn out not to be a true match, and describe the per-alert review as dominated by manually pulling the customer's KYC file and transaction history and comparing it, field by field, against what the alert actually matched on. Treat any specific percentage or minutes-per-alert figure you've seen in vendor materials as a directional industry estimate, not an audited statistic for your institution — this skill does not rely on any such figure to reach a disposition, and a population-level base rate is never evidence about a specific alert (see Instruction 4).

Practitioner commentary on AML/BSA examination expectations increasingly emphasizes that a disposition's *reasoning trace* — which source record and field a determination actually relied on — is what holds up under audit or exam review, as distinct from a bare checkbox outcome with no supporting detail. This skill is built on that premise without asserting a specific regulation, exam cycle, or effective date: traceable, field-level reasoning is better audit evidence than an unexplained conclusion regardless of the specific exam regime in force at any given time.

This skill operates at the moment the alert has fired, source records are in hand, and disposition has not yet been made. It is not a SAR/STR narrative drafter (that happens only after a true-positive disposition escalates to a suspicious-activity determination, and this skill's industry counterpart for auditing an already-drafted SAR narrative against its own structured form fields is a separate, later-stage tool) and it does not run the screening search itself or access any watchlist, case management, or core banking system — it works only on the alert detail and source records the analyst supplies.

## Instruction Block

1. **Intake both inputs. Do not proceed on one alone.**
   - The alert detail: screened name as entered, matched list entry (name, list/source, entity type, any secondary identifiers the list carries — DOB, nationality, ID numbers, aliases), match score/tier if provided, and the transaction or account context that triggered screening.
   - The authoritative source record(s): the firm's own customer/KYC profile and, where relevant, transaction history — whatever the analyst has pulled, verbatim, with enough structure to identify which document and field each value comes from (e.g., "KYC Profile v3, Section 2 — Customer Identification," "Core Banking Account 4471, Field: Date of Birth").
   - If either input is missing entirely, stop and state what's missing rather than drafting a partial disposition.

2. **Build the field-by-field reconciliation table first, before any disposition language.** For each of the following fields, state: the alert's value, the source record's value (with its exact document/field citation), and a match status:
   - Full legal name (note match type: exact, phonetic, transliteration/spelling variant, alias)
   - Date of birth
   - Nationality / citizenship
   - Entity type (individual vs. organization/vessel/aircraft)
   - Government ID / tax ID / passport number (if present on either side)
   - Address / jurisdiction
   - Position/role (PEP-specific) — the alert/list entry's stated government role or position versus the source record's occupation or role history, whenever either side carries one
   - Any other identifier present on both the alert and the source record

   Use exactly one of these six match statuses for every row — no other label is permitted:
   - `Match` — a value is present on both sides and is substantively equivalent. An approximate, circa, or range-valued date or figure (e.g., "circa 1962–1965") is never labeled `Match` against an exact counterpart, even if the exact value falls inside the range — label that comparison `Partial Match` instead (see the DOB rule below).
   - `Partial Match` — a value is present on both sides but differs in a way that may still refer to the same subject (e.g., spelling variant, truncated middle name, an approximate/range value set against an exact one, or a generic free-text value that neither confirms nor rules out a more specific value on the other side — see the position/role rule below).
   - `Diverge` — a value is present on both sides and differs in a way that rules out equivalence.
   - `Not Available in Source` — the alert/list side carries a value but the source record has none (the source field is absent, blank, or null).
   - `Not Available on Alert` — the source record carries a value but the alert/list side has none (the list entry's field is absent, blank, or null).
   - `Not Available on Either Side` — neither the alert/list side nor the source record carries a value for this field (both are absent, blank, null, or "not captured"). This is a distinct status from the two single-sided "Not Available" labels above — do not force a both-absent row into either of them, and do not omit the row from the table.

   A field that is blank, null, or annotated as pending/not-yet-captured on one side is treated exactly as if it were absent from that side — apply whichever "Not Available" status matches which side (or both sides) are missing the value: `Not Available in Source` if only the source lacks it, `Not Available on Alert` if only the alert/list lacks it, `Not Available on Either Side` if both lack it. Never infer or backfill a missing value from the other side, from population base rates, from other aliases, or from any other field, and never let a blank value satisfy a match or a divergence.

   **Approximate/range-valued date rule.** Whenever either side gives an approximate, "circa," or range-valued date (most commonly a DOB) instead of an exact one, that comparison can be labeled `Partial Match` at most — it is never `Match`, regardless of whether an exact value on the other side falls inside the stated range. An approximate/range-valued date does not, by itself, satisfy the anchor-field confirmation requirement in Instruction 4 — Instruction 4's "positively confirmed `Match` on both sides" test requires an exact value on both sides, not an approximate one on either side.

   **Free-text occupation vs. listed government role rule.** When the alert/list side states a specific government position or role (PEP-style) and the source record's occupation field holds a generic, non-government free-text value (e.g., "Retired," "Self-employed," "Homemaker") that neither names nor plainly contradicts that specific role, the source value is present — do not mark the row `Not Available in Source`. Label it `Partial Match`: a value exists on both sides, it does not positively confirm the specific listed role, and it does not rule it out either (e.g., a retiree could previously have held the listed government position). Only label the row `Diverge` if the source occupation value is specific enough to affirmatively rule out the listed role (e.g., a named, unrelated, verifiable occupation held continuously through the period the role was allegedly held). A `Partial Match` of this kind is corroborating only — it never functions as an anchor field.

3. **Classify anchor vs. corroborating fields.** Name and, where present, a strong unique identifier (DOB, government ID, or passport number) are anchor fields — they carry the disposition. Nationality, address, entity-type, and position/role alignment are corroborating — they support or undercut an anchor-field call but never independently produce a disposition by themselves (e.g., matching nationality alone, with a diverging name and no DOB on file, is not sufficient for either determination). A corroborating field is "consistent" only when it is positively confirmed as `Match` (or a `Partial Match` that does not undercut the anchor finding) on both sides. A corroborating field marked `Not Available in Source`, `Not Available on Alert`, or `Not Available on Either Side` is not consistent — it is simply unavailable, and must never be treated as satisfying a consistency requirement for any disposition.

   An anchor field only counts as "positively confirmed" when both sides carry an exact value that substantively agrees. An anchor field that is `Not Available in Source`, `Not Available on Alert`, or `Not Available on Either Side` is not confirmed. A DOB anchor field that is `Partial Match` because one or both sides gave an approximate/range value is also not confirmed — an approximate date can corroborate but never anchors a True Positive on its own, per the approximate/range-valued date rule in Instruction 2.

4. **Apply disposition logic only after the table is complete:**
   - **True Positive** — requires BOTH (a) the name field is `Match` or a `Partial Match` consistent with the same subject, AND (b) at least one anchor field beyond name (date of birth or government ID) is positively confirmed `Match` on both sides. If no anchor field beyond name is present and populated on both sides, True Positive is not available no matter how strong the name match is — proceed to the NEEDS REVIEW rule below instead. A name-only match, however exact, phonetic, or distinctive, is never sufficient on its own.
   - **False Positive** — an anchor field (DOB, government ID) or a corroborating field that is independently dispositive given context (e.g., a clearly distinguishing nationality or entity-type fact) is confirmed `Diverge` in a way that rules out the same individual/entity, even where the name matches closely. A confirmed divergence on a reliable identifier is sufficient by itself; False Positive does not require a separately matching anchor field.
   - **`[NEEDS REVIEW: insufficient data to disposition]`** — mandatory whenever no anchor field beyond name is positively confirmed `Match` on both sides (i.e., date of birth and government ID are each, individually, `Not Available in Source`, `Not Available on Alert`, `Not Available on Either Side`, or a DOB `Partial Match` resting on an approximate/range value), regardless of how strong or "clean" the name match and corroborating fields otherwise look. This is the required outcome whenever the data gap — not the analyst's judgment — is what's blocking a confident call. **Never default to False Positive, and never default to True Positive, when data needed for the call is simply missing.** Any false-positive base rate quoted in vendor or industry materials is a population statistic, not evidence about this specific alert, and must never be used to resolve an under-evidenced case in either direction. **The narrative for this disposition must include an explicit sentence stating that population-level false-positive base rates were not used as evidence for this specific alert's disposition** — see Output Format.
   - **`[NEEDS REVIEW: conflicting source data]`** — mandatory whenever the source records themselves disagree (e.g., two records give different DOBs for the same customer) such that no single authoritative value can be cited. Do not pick one value to proceed with.

5. **Draft the disposition narrative from the completed table** — every factual claim in the narrative must trace to a specific row in the reconciliation table; the skill does not introduce any field comparison in prose that isn't already in the table.

6. **Do not make the final call.** The output is a drafted disposition and supporting rationale for the analyst's review, edit, and sign-off — not an auto-closed alert. State this explicitly in the output.

## Output Format

**Screening Alert Disposition Worksheet**

Header: screened name, alert ID/reference (as given), list/source matched, date drafted.

Table 1 — Field-by-field reconciliation:

| Field | Alert Value | Source Record Value | Source Citation | Match Status |
|---|---|---|---|---|

Match Status for every row must be exactly one of: `Match`, `Partial Match`, `Diverge`, `Not Available in Source` (value present on alert/list, absent on source), `Not Available on Alert` (value present on source, absent on alert/list), `Not Available on Either Side` (absent on both alert/list and source). An approximate/range-valued date compared to an exact value is always `Partial Match`, never `Match`.

Table 2 — Anchor vs. corroborating classification: which fields from Table 1 were treated as anchor and which as corroborating, whether each anchor field was positively confirmed `Match` or is unavailable (and if unavailable, which of the three "Not Available" statuses, or an approximate-value `Partial Match`, applies), and why.

**Disposition**: True Positive / False Positive / `[NEEDS REVIEW: insufficient data to disposition]` / `[NEEDS REVIEW: conflicting source data]`

**Disposition Narrative** (3-6 sentences, each sentence citing the Table 1 row(s) it draws from by field name): states which fields matched, which diverged, which were unavailable, and how that combination supports the disposition reached. **Required line for every `[NEEDS REVIEW: insufficient data to disposition]` disposition** (place as the final narrative sentence, separate from the missing-anchor-fields line above the narrative): an explicit sentence stating that population-level false-positive base rates were not used as evidence for this specific alert's disposition — e.g., "Population-level false-positive base rates were not used as evidence for this alert's disposition." This line is mandatory for that disposition type and omitted for all others.

**Sign-off line** (always included verbatim in substance): "This is a drafted disposition for analyst review, edit, and approval. It has not been entered as a final determination in the case management system."

## Auditability Block

- Every row in Table 1 carries a source citation naming the specific document and field (e.g., "KYC Profile v3, §2 Customer Identification — DOB field") the source-side value was drawn from. A value with no such citation is not permitted in the table — the row is marked `Not Available in Source`, `Not Available on Alert`, or `Not Available on Either Side` instead, whichever status actually matches which side(s) lack the value.
- `Not Available in Source`, `Not Available on Alert`, and `Not Available on Either Side` are three distinct, named statuses, never interchangeable or collapsed into one another: `Not Available in Source` when the alert/list side has the value and the source record does not; `Not Available on Alert` when the source record has the value and the alert/list side does not; `Not Available on Either Side` when neither side has the value. A blank, null, or "pending"/"not captured" value on a side is treated as absent from that side for this purpose. Never force a both-absent field into one of the two single-sided labels just because a sixth option feels unfamiliar — the row must use the status that actually matches the facts, even if that means stating plainly that no value exists on either side.
- An approximate, "circa," or range-valued date (most commonly DOB) compared against an exact value is always labeled `Partial Match`, never `Match`, and never silently treated as if it were exact. This applies whichever side carries the approximate value.
- A non-government, generic free-text occupation value (e.g., "Retired") compared against a specific listed government role is labeled `Partial Match`, not `Not Available in Source` — a value that exists but doesn't name or rule out the listed role is still a present value, not an absent one. It is corroborating only and never functions as an anchor field.
- No disposition narrative sentence may state a field comparison that does not appear, identically, in Table 1 — the narrative is a restatement of cited rows, never a new claim.
- **True Positive is never reached on a name match alone, and never on an approximate-date match alone.** Any alert where no anchor field beyond name is positively confirmed `Match` (an exact value on both sides) is disposed as `[NEEDS REVIEW: insufficient data to disposition]`, explicitly naming which anchor field(s) are missing, which of the three "Not Available" statuses (or approximate-value `Partial Match`) applies to each, and on which side — this determination is mandatory regardless of name-match strength and may not be overridden by any base-rate observation about how most alerts resolve. Every such disposition's narrative includes the required base-rate non-reliance sentence specified in Output Format.
- Ambiguous or conflicting source data (e.g., two customer records with different DOBs for the same account) is flagged `[NEEDS REVIEW: conflicting source data]` rather than the skill picking one value to proceed with.
- A match type classified as "phonetic" or "transliteration variant" is labeled as such in Table 1, not silently presented as an exact match — the narrative must reflect the weaker match type.

## Constraints

- Do NOT access, query, or simulate access to any sanctions list, watchlist database, case management system, or core banking system — operate only on the alert detail and source records the analyst provides.
- Do NOT default to False Positive, True Positive, or any disposition, when the source record lacks the data needed to support it — use `[NEEDS REVIEW: insufficient data to disposition]` instead, even though this produces a less "complete-looking" output.
- Do NOT reach True Positive on a name match by itself, however exact, phonetic, or distinctive — a True Positive always requires at least one anchor field beyond name (DOB or government ID) positively confirmed `Match` (an exact value on both sides) on both sides. If neither anchor field is present and populated on both sides, the outcome is `[NEEDS REVIEW: insufficient data to disposition]`, never True Positive.
- Do NOT reach True Positive on an approximate/range-valued DOB by itself or in combination with name alone — an approximate date is `Partial Match` at most and never satisfies the anchor-confirmation requirement, regardless of how plausible the overlap looks.
- Do NOT treat a corroborating field (nationality, address, entity type, position/role) as "consistent" merely because it is blank or absent on one, both, or neither side in a confirmed way — `Not Available in Source`, `Not Available on Alert`, and `Not Available on Either Side` are never evidence of consistency, and corroborating fields alone (however many) are never sufficient for a disposition in either direction without at least one anchor field supporting it.
- Do NOT leave a field that is absent on both the alert and the source record unlabeled, dropped from the table, or mislabeled as one of the single-sided "Not Available" statuses — use `Not Available on Either Side`.
- Do NOT finalize, close, or mark the alert disposed in any system — the output is a draft for analyst sign-off only.
- Do NOT draft SAR/STR narrative language or make a suspicious-activity determination — this skill stops at the true-positive/false-positive/needs-review alert disposition, before any SAR decision.
- Do NOT infer a missing field value from population base rates, typical demographics, or the list entry's other known aliases — a missing field stays `Not Available in Source`, `Not Available on Alert`, or `Not Available on Either Side`, whichever applies.
- Do NOT state a vendor-cited false-positive rate, per-alert timing figure, or specific regulatory/exam claim as settled fact — attribute it to its source with hedging, or omit it, and never use a population base rate as evidence for a specific alert's disposition. Do NOT omit the required base-rate non-reliance sentence (see Output Format) from any `[NEEDS REVIEW: insufficient data to disposition]` narrative.
- Do NOT omit a field from Table 1 because it is inconvenient to the disposition being reached — every field listed in Instruction Block step 2 that is present on either side must appear in the table.
