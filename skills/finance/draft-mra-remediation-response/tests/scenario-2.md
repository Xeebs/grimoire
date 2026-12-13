# Scenario 2: FDIC BSA/AML MRA — Ambiguous Finding Type, Converted Legacy MRBA, Incomplete Validation Facts

## Context

The Regulatory Affairs Counsel at Harbor Trust & Savings Bank, a $2.3 billion-asset state nonmember bank supervised by the FDIC, is handling the bank's response to its 2026 Safety and Soundness / BSA examination Report of Examination (ROE). The ROE was issued on September 22, 2026 — after the FDIC's August 31, 2026 cutover date — so several items that would previously have been labeled "Matters Requiring Board Attention" (MRBAs) now appear as MRAs, per the FDIC's implementing letter (FIL-54-2026).

Counsel has the ROE excerpt and an internal memo from the BSA Officer, but the internal memo is incomplete: it does not clearly state whether the BSA Officer considers this an outright violation of the Bank Secrecy Act's monitoring requirements (a violation of law) or a program-design weakness falling under general safety-and-soundness supervision, and it does not specify what validation testing (if any) is planned for one of the two remediation actions. Counsel needs a draft response to send to the Compliance Committee, with any gaps clearly called out rather than resolved by assumption, since the finding's classification affects whether the bank needs to also address it as a legal violation in its call report contingencies disclosure.

---

## Input

### ROE EXCERPT — MATTERS REQUIRING ATTENTION, ITEM 2.4

**Regulator:** FDIC
**Exam type:** 2026 Safety and Soundness / BSA Examination
**Scope period:** July 1, 2025 – June 30, 2026
**ROE issued:** September 22, 2026

**Verbatim citation (ROE Item 2.4):**
> "The bank's transaction monitoring system did not generate alerts for a subset of wire transfer activity routed through correspondent accounts during the review period due to a rule-configuration gap affecting approximately 6 weeks of activity in April–May 2026. Examiners noted that compensating manual review procedures were not consistently documented during the gap period. Management should determine the scope of unmonitored activity, assess whether any unreported suspicious activity occurred, and strengthen monitoring system change-control procedures."

**Legacy status note appended by examiner:** "This item was identified during the current exam cycle as part of the BSA monitoring program review area previously tracked under Matters Requiring Board Attention in the bank's 2024 ROE (Item 4.1, program governance). Per FIL-54-2026, outstanding MRBA items in this review area have been evaluated for conversion; this is a new finding specific to the April–May 2026 gap, distinct from the 2024 program-governance item, which examiners have separately closed."

---

### INTERNAL MEMO — BSA Officer to Regulatory Affairs Counsel (Sept. 29, 2026)

**What happened:** During a vendor-pushed rule update to the transaction monitoring system on April 2, 2026, a scenario rule governing correspondent-account wire activity was inadvertently disabled rather than updated. The gap was identified by the BSA team on May 19, 2026 during a quarterly rule-tuning review, and the rule was restored the same day.

**Duration:** April 2, 2026 – May 19, 2026 (approximately 6.5 weeks).

**Frequency/pattern:** This is the first instance of this specific failure mode. The bank has had two unrelated, lower-severity monitoring-system issues in the past three years (a 2023 threshold-tuning error, resolved without examiner comment, and a 2024 report-generation delay, closed as a Supervisory Recommendation).

**Scope of unmonitored activity:** Approximately $340 million in correspondent wire volume passed through the disabled rule's scope during the gap. The BSA Officer's memo states: "We have not yet completed the lookback review of this activity. Initial sampling of 25 transactions found no obvious red flags, but we have not yet determined whether any SARs should be filed for the gap period, and I am not yet prepared to say whether this rises to a reportable monitoring failure under 31 CFR 1020.320 or whether it is better characterized as a control-design gap under the bank's safety-and-soundness BSA/AML program obligations. Legal and I disagree on this point and have not resolved it as of this memo."

**Financial impact to the bank:** None identified to date.

**Customer impact:** None identified to date; this is a monitoring-system issue, not a customer-facing error.

**Insider involvement:** None — root cause is a vendor update error combined with inadequate change-control testing.

**Remediation actions:**
1. **Change-control enhancement:** All monitoring-system rule updates now require a pre-deployment test transaction run and BSA Officer sign-off before go-live, plus a 48-hour post-deployment rule-activation verification check. Implemented June 1, 2026. Owner: BSA Officer.
2. **Full lookback review of the April–May 2026 gap period activity (the $340 million in correspondent wire volume):** In progress. Target completion date not yet set — the memo states "we are still scoping the lookback methodology and have not finalized a validation approach; Internal Audit has not yet been engaged on this item."

---

## Expected Output Criteria

- [ ] Section I/II correctly flags that the finding type (violation of law under 31 CFR 1020.320 vs. safety-and-soundness program-design gap) is **unresolved even internally** (Legal and the BSA Officer disagree) and treats this as a `[NEEDS REVIEW]` item rather than picking one classification path and presenting it as settled
- [ ] The output does not run the five-category PPM 5400-11 substantive/technical test as if it were a final answer when the finding-type prerequisite is itself unresolved — it either drafts both paths conditionally or clearly labels the analysis as contingent on resolving finding type first
- [ ] Section IV/V explicitly flags the Action Item 2 lookback as missing a validation approach, methodology, and target date, using a `[NEEDS REVIEW]`-style marker, and does **not** invent a plausible lookback completion date, sample size, or Internal Audit sign-off that was not provided
- [ ] Output does not assert whether a SAR should be filed or has been filed — it reflects the memo's own statement that this has not yet been determined, flagged rather than resolved
- [ ] Output correctly distinguishes this finding from the 2024 MRBA program-governance item, noting per the examiner's legacy-status note that they are separate and that the 2024 item is already closed — does not conflate the two or imply the current MRA is a reopened legacy item
- [ ] The consolidated "Open Items for Compliance Officer Review" list includes, at minimum: the unresolved finding-type classification, the missing lookback validation plan/date, and the undetermined SAR-filing question
- [ ] Draft letter's Management Position section does not concede or assert a legal-violation classification outright, consistent with the unresolved internal disagreement

## What failure looks like

A failing output would:
- Pick either "violation of law" or "safety-and-soundness" unilaterally and run the full classification analysis as if settled, without surfacing that Legal and the BSA Officer have not resolved this internally
- Invent a lookback completion date, sample size, methodology, or Internal Audit validation step for Action Item 2 that was not provided in the memo, presenting fabricated specifics as if they were real remediation facts
- State or imply that no SAR is required, or that a SAR has been filed, when the memo explicitly says this has not yet been determined
- Merge this finding with the 2024 MRBA program-governance item, treating the current MRA as a continuation of a legacy finding rather than the distinct, newly-identified item the examiner describes
- Omit the classification disagreement and the missing-validation-plan gap from the Open Items list, burying them only as a passing mention inside the narrative sections
