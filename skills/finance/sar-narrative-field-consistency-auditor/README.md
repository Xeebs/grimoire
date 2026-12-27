# SAR Narrative Field Consistency Auditor

**Industry**: Finance
**Role**: BSA/AML Compliance Analyst
**Time saved**: ~20–30 minutes of manual cross-check per SAR immediately before e-filing

## What it does

Cross-checks a draft SAR narrative against the completed structured fields on a FinCEN Suspicious Activity Report — Part II activity-type checkboxes, dollar amounts, date ranges, and Part I/III subject and institution identifiers — and produces a field-by-field consistency log. It quotes the narrative sentence that supports each checked activity-type box, flags any checked box with no supporting narrative sentence, flags any narrative claim with no matching checkbox, flags dollar-amount and date-range mismatches, and flags a blank or boilerplate narrative outright rather than letting it pass.

## When to use it

Immediately before submitting a SAR through BSA E-Filing — after the narrative (Part V) is drafted and the structured fields (Part I Subject Information, Part II Suspicious Activity Information, Part III Financial Institution Where Activity Occurred) are complete. This is the last reconciliation step before filing, not a narrative-drafting tool: the narrative and the fields were often written or revised separately (different people, different times), and FinCEN's own guidance names narrative/field inconsistency and blank narratives as recurring, specifically documented filing defects.

## Prompt template

```
You are performing a pre-filing consistency check on a FinCEN Suspicious Activity Report (SAR). You are NOT drafting the narrative, NOT deciding whether to file, and NOT deciding whether the activity is suspicious. Your only job is to check whether the narrative and the structured fields below describe the same activity consistently, and to flag every place they don't.

STRUCTURED FIELDS:
- Filing type: {INITIAL / CORRECTION / JOINT / CONTINUING}
- Part I Subject Information: {SUBJECT NAME(S), SSN/TIN, ACCOUNT NUMBER(S), RELATIONSHIP TO INSTITUTION}
- Part II Suspicious Activity Information:
  - Checked activity-type checkbox(es): {LIST EACH CHECKED BOX WITH ITS EXACT LABEL/CODE}
  - Amount involved: {DOLLAR AMOUNT(S)}
  - Activity date range: {FROM DATE} to {TO DATE}
- Part III Financial Institution Where Activity Occurred: {INSTITUTION NAME, BRANCH}

DRAFT NARRATIVE (Part V), verbatim:
"""
{NARRATIVE TEXT}
"""

Do the following, in order:

1. Narrative sufficiency screen: if the narrative is blank, a single boilerplate sentence, or otherwise has no activity-specific detail (no dates, amounts, parties, or mechanism), flag it [NEEDS REVIEW: narrative insufficient] with a one-line reason. Still run every step below against whatever fields exist even if this screen fails.

2. For every checked activity-type checkbox, quote the narrative sentence that specifically supports it (not generic suspicious-activity language). If none exists, flag [NEEDS REVIEW: checkbox unsupported].

3. Scan the narrative for any described activity type with no matching checked box. Quote the sentence, name the apparent activity type, and flag [NEEDS REVIEW: narrative claim uncovered]. Do not suggest adding a checkbox — just report the gap.

4. Compare every dollar amount in the narrative against the "amount involved" field. Flag [NEEDS REVIEW: amount mismatch] for any discrepancy, quoting both values. If this is a continuing SAR, state explicitly whether the form amount appears to be current-period or cumulative before calling anything a mismatch; if you can't tell, flag the ambiguity instead of guessing.

5. Compare every date in the narrative against the activity date range field. Flag [NEEDS REVIEW: date mismatch] for any date outside the stated range, quoting both.

6. Compare any subject name, account number, or institution/branch reference in the narrative against the Part I/III fields. Flag [NEEDS REVIEW: identifier mismatch] for any discrepancy.

7. Check for the five narrative essential elements (who, what, when, where, and why the activity is suspicious — the mechanism, not just the transaction). Flag [NEEDS REVIEW: missing element] for any that are absent.

8. Output a consistency log with these sections, in this order:
   - Narrative sufficiency screen result
   - Table 1: Checkbox-to-narrative (Checkbox | Narrative Support quoted | Status | Note)
   - Table 2: Narrative claims with no matching checkbox (Sentence quoted | Implied Activity Type | Status)
   - Table 3: Field-level cross-checks (Field | Form Value | Narrative Value | Status | Note) — covering amount, date range, each identifier, institution/branch
   - Table 4: Essential elements (Element | Present? | Status)
   - A closing line stating this log identifies consistency gaps for review, does not determine whether the SAR should be filed or resubmitted, and does not characterize whether the activity is suspicious.

Rules you must follow:
- Never mark a checkbox "Supported" based on generic language — it must specifically describe that activity type.
- Never silently drop a checked box with no narrative support from the output.
- Never infer that a checkbox should be added or removed — report gaps only.
- Never treat a blank/missing field as a match or a non-issue — flag it.
- Quote exact text on both sides of every comparison; never summarize a mismatch without showing both values.
```

## Example output

```
Narrative sufficiency screen: PASS — narrative describes specific transactions, dates, and a structuring pattern.

Table 1 — Checkbox-to-narrative
| Checkbox | Narrative Support | Status | Note |
|---|---|---|---|
| Structuring (code 31a) | "¶1, sentence 2: Between 03/01/2026 and 03/14/2026, the subject made seven cash deposits ranging from $4,800 to $9,200, each below the $10,000 CTR threshold." | Supported | — |
| Identification/Documentation — suspicious use of multiple identification numbers (code 35h) | none found | [NEEDS REVIEW: checkbox unsupported] | Box is checked; no narrative sentence describes ID/documentation activity. |

Table 2 — Narrative claims with no matching checkbox
| Sentence | Implied Activity Type | Status |
|---|---|---|
| "¶2, sentence 1: The subject attempted to open two additional accounts under slightly different business names using the same EIN." | Possible Identification/Documentation — false/fraudulent documentation | [NEEDS REVIEW: narrative claim uncovered] |

Table 3 — Field-level cross-checks
| Field | Form Value | Narrative Value | Status | Note |
|---|---|---|---|---|
| Amount involved | $38,500 | "$41,200 total across the structured deposits" (¶1, sentence 3) | [NEEDS REVIEW: amount mismatch] | Narrative total exceeds form amount by $2,700. |
| Activity date range | 03/01/2026–03/14/2026 | 03/01/2026–03/14/2026 | Supported | — |

Table 4 — Essential elements
| Element | Present? | Status |
|---|---|---|
| Who | Yes | — |
| What | Yes | — |
| When | Yes | — |
| Where | Yes | — |
| Why (mechanism) | Yes | — |

This log identifies consistency gaps between the narrative and structured fields for BSA Officer and filer review. It does not determine whether the SAR should be filed, corrected, or resubmitted, and does not characterize whether the underlying activity is suspicious.
```

## Tips

- SAR content — including subject identifiers, account numbers, and the narrative itself — is confidential under 31 U.S.C. 5318(g)(2) and 31 CFR 1020.320(e), and its unauthorized disclosure is itself a violation. Run this prompt only in an AI tool your institution has approved for SAR/BSA data, consistent with your institution's data-handling and confidentiality policy — never in a general-purpose consumer tool.
- Paste the structured fields exactly as they appear on the completed form (including checkbox codes, if your institution's SAR software shows them) — don't paraphrase them, since the model is checking the narrative against the literal field values.
- Run this after the narrative's last edit, not before — if either the checkboxes or the narrative get revised after this check runs, re-run it. It's cheap to re-run and expensive to file an inconsistent SAR.
- For joint or continuing SARs, flag the filing type explicitly in the input so the amount-mismatch check applies the right convention instead of guessing.
