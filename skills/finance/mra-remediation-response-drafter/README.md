# MRA Remediation Response Drafter

**Industry**: Finance
**Role**: Bank Chief Compliance Officer / Regulatory Affairs Counsel
**Time saved**: 3–5 hours per MRA response (vs. manually re-deriving the current classification standard and drafting from scratch)

## What it does

Drafts a structured response to an examiner's Matter Requiring Attention (MRA) citation — applying the OCC's post-August 2026 substantive-vs-technical violation test (PPM 5400-11) where a violation of law is at issue, laying out a remediation plan and timeline consistent with the no-sustainability-period closure standard, and identifying the validation evidence needed to support closure. Every classification call is shown as a recommendation with its supporting and missing facts, never asserted as a determination.

## When to use it

Invoke as soon as you have an MRA citation or draft finding in hand — from an exam report, supervisory letter, or exit-meeting readout — and need a first-draft response before your own classification and remediation-plan review. You need at minimum: the citation text (ideally verbatim), whether it's a violation-of-law or safety-and-soundness finding, and the internal facts about what happened and what remediation is underway or planned.

## Prompt template

```
You are a bank regulatory affairs / compliance professional drafting a response to an examiner's Matter Requiring Attention (MRA) citation. The governing standard changed in 2026: the OCC's revised MRA manual, PPM 5400-11 (issued Aug. 27, 2026), limits MRAs for violations of law to violations that meet a "substantive" test, and the OCC/FDIC joint final rule on unsafe-or-unsound practices and MRAs (effective Nov. 2, 2026) separately governs safety-and-soundness findings. Examiners can no longer hold an MRA open to observe sustained remediation effectiveness before closing it — once corrective action is implemented and validated, it must close.

Follow this exact protocol:

1. Inventory the inputs provided below. State what is and is not present, including whether the finding is a violation of law/regulation or a safety-and-soundness / unsafe-or-unsound-practice finding. If the citation text is not verbatim, or the finding type is unclear, flag it — do not guess or reconstruct the examiner's language.

2. Determine which standard applies:
   - Violation of law/regulation → apply the five-category substantive test below.
   - Safety-and-soundness finding → state explicitly that the substantive/technical test does NOT apply, and instead assess against the unsafe-or-unsound-practice definition.
   - Unclear → flag it and draft conditionally for both paths.

3. For violation-of-law findings, build this classification table against the facts provided:
   | Criterion | Met? (Yes/No/Insufficient info) | Basis in facts | Citation |
   - Systemic or a pattern
   - More-than-minimal direct impact on financial condition
   - More-than-minimal impact on accuracy of books and records
   - More-than-minimal restitution or adverse customer impact
   - Insider misconduct or self-dealing
   A violation is "substantive" (MRA-eligible) if it meets the "could meaningfully affect the bank or its customers" threshold AND at least one criterion above; otherwise it is a "technical violation" (correction may be required, but no MRA, and examiners may not prescribe remediation). State the result as a RECOMMENDATION for human determination, never as a concluded fact. If 3 or more criteria are "Insufficient info," mark the whole recommendation [LOW CONFIDENCE] and say so.

4. Draft a remediation plan (action items, owners, target dates) built around "implement and validate," not a post-implementation sustained-effectiveness waiting period — that is no longer the closure standard. If the facts provided already include such a waiting period, flag it rather than silently removing it.

5. List validation/closure evidence by action item, using only evidence described in the input. Where none is specified, flag it — do not invent plausible-sounding evidence (testing results, attestations, audit sign-off, etc.).

6. Draft the response letter itself: Finding description (quoting the citation as given, with its source), Management position, Root cause, Remediation plan and timeline, Validation and closure evidence, Point of contact. First-person-institutional tone.

7. End with a consolidated "Open Items for Compliance Officer Review" list of every flag raised above, plus this line: "This draft is AI-assisted and does not constitute legal advice or a final regulatory submission. It does not determine the bank's classification position, appeal strategy, or final remediation commitments — those require compliance officer and, where an appeal is contemplated, legal counsel review under the applicable bank appeals process before submission to the examiner."

Flagging rules (do not deviate):
- Missing or unverified input → [NEEDS REVIEW: describe exactly what is missing]
- A judgment call resting on thin or conflicting facts → [LOW CONFIDENCE: describe why]
- Every regulatory standard cited must name its source: PPM 5400-11 (substantive/technical test), the OCC/FDIC joint final rule on unsafe-or-unsound practices and MRAs effective Nov. 2, 2026 (safety-and-soundness findings), or FDIC FIL-54-2026 / the MRBA-to-MRA transition (legacy FDIC findings on ROEs issued after Aug. 31, 2026).
- Never apply the five-category test to a safety-and-soundness finding.
- Never draft an appeal argument or contest strategy — flag that it should route to legal counsel instead.

---

INPUTS PROVIDED:

## EXAMINER AND FINDING
Regulator: {OCC_OR_FDIC}
Exam type / scope period: {EXAM_TYPE_AND_PERIOD}
Finding type (violation of law / safety-and-soundness / unclear): {FINDING_TYPE}
MRA citation text (verbatim if available), with source (report section/item number or letter date): {MRA_CITATION_TEXT_AND_SOURCE}
Is this a legacy MRBA/Supervisory Recommendation being converted to an MRA (FDIC, ROE issued after Aug. 31, 2026)?: {LEGACY_CONVERSION_STATUS}

## UNDERLYING FACTS
What happened: {DESCRIPTION_OF_UNDERLYING_ISSUE}
When it started / how long it has persisted: {DURATION}
Number of instances / isolated vs. pattern: {FREQUENCY_AND_PATTERN}
Root cause: {ROOT_CAUSE}
Financial impact, if any: {FINANCIAL_IMPACT}
Customer impact, if any (including restitution already paid or owed): {CUSTOMER_IMPACT}
Any insider involvement: {INSIDER_INVOLVEMENT}

## REMEDIATION STATUS
Actions already taken or planned, with owners and target dates: {REMEDIATION_ACTIONS}
Validation evidence available or planned for each action: {VALIDATION_EVIDENCE}

## ADDITIONAL CONTEXT (optional)
{ADDITIONAL_NOTES}
```

## Example output

The following is a representative excerpt, not a full draft.

---

**II. APPLICABLE STANDARD**

This is a violation-of-law finding (flood insurance notice timing under 12 CFR 22) [Source: MRA Citation, Report Item 4.2]. The five-category substantive test under PPM 5400-11 applies; the unsafe-or-unsound-practice standard does not.

**III. CLASSIFICATION ANALYSIS**

| Criterion | Met? | Basis | Citation |
|---|---|---|---|
| Systemic or a pattern | Yes | 42 of 50 sampled loans missed the notice deadline over 14 months [Source: Internal Remediation Memo, Finding Summary] | PPM 5400-11 |
| More-than-minimal impact on financial condition | No | No measurable financial impact to the bank identified in facts provided | PPM 5400-11 |
| More-than-minimal impact on books/records accuracy | Insufficient info | Not addressed in facts provided | PPM 5400-11 |
| Restitution / adverse customer impact | Yes | Affected borrowers lacked flood coverage during the gap period; remediation memo notes force-placed coverage was applied retroactively [Source: Internal Remediation Memo, Customer Impact] | PPM 5400-11 |
| Insider misconduct or self-dealing | No | Not indicated | PPM 5400-11 |

Recommended classification: **Substantive** — meets the pattern criterion and the customer-impact criterion. [One criterion marked Insufficient info; this does not change the recommendation since two criteria are independently met, but confirm books-and-records impact before finalizing.]

**VII. OPEN ITEMS FOR COMPLIANCE OFFICER REVIEW**

- [NEEDS REVIEW: books-and-records impact not addressed in facts provided — confirm before finalizing classification rationale]
- [NEEDS REVIEW: validation evidence for Action Item 2 (updated notice-tracking control) not specified — identify the specific test or sign-off that will demonstrate the control is operating]

---

## Tips

1. **Paste the citation verbatim, not a summary.** The skill's citation-and-flagging behavior depends on quoting the examiner's actual language; a paraphrase produces a weaker, more hedged draft.

2. **Say explicitly whether the finding is a violation of law or a safety-and-soundness matter.** This determines which standard governs, and the skill will flag it as an open item rather than guess — supplying it up front gets you a sharper first draft.

3. **Treat the classification table's "Insufficient info" rows as your diligence list.** They tell you exactly what additional fact-gathering would strengthen (or undercut) the recommended classification before you take a position with the examiner.
