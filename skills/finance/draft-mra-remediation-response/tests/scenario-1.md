# Scenario 1: OCC Flood Insurance Notice MRA — Systemic Violation of Law with Full Remediation Facts

## Context

The Chief Compliance Officer (CCO) of First Meridian National Bank, a $4.1 billion-asset national bank supervised by the OCC, has just received the final Report of Examination (ROE) from the bank's 2026 Compliance Examination. The ROE cites one Matter Requiring Attention concerning flood insurance notice timing under 12 CFR 22 (the OCC's flood insurance regulation implementing the Flood Disaster Protection Act). The exam was conducted under the OCC's revised MRA manual, PPM 5400-11 (issued Aug. 27, 2026), which the examiner-in-charge referenced explicitly in the exit meeting.

The CCO has pulled the verbatim MRA citation from the ROE and has already compiled the internal facts from the compliance testing team and the flood compliance remediation tracker. The CCO needs a first-draft response letter to route to the Compliance Committee and General Counsel before the bank's formal written response is due to the examiner-in-charge in 30 days.

---

## Input

### ROE EXCERPT — MATTERS REQUIRING ATTENTION, ITEM 3.1

**Regulator:** OCC
**Exam type:** 2026 Compliance Examination (Flood Insurance / Regulation implementing 12 CFR 22)
**Scope period:** January 1, 2025 – December 31, 2025

**Verbatim citation (ROE Item 3.1):**
> "Management did not provide borrowers with timely notice of special flood hazard area determination as required by 12 CFR 22.9(b). Examiners reviewed a sample of 50 loans secured by improved real estate originated during the scope period and noted that 42 of 50 sampled loans (84%) lacked evidence that the required notice was provided to the borrower not later than a reasonable time prior to closing. The deficiency was identified across multiple lending channels (retail mortgage and small business real estate-secured lending) and multiple loan origination systems. Bank management should assess the scope of the deficiency, provide retroactive notice and force-placed insurance review where coverage gaps existed, and implement corrective action to its notice-tracking controls."

**Finding type:** Violation of law/regulation (12 CFR 22.9(b))

This finding is not a conversion of a legacy MRBA/Supervisory Recommendation; it is a new finding on an OCC-supervised national bank.

---

### INTERNAL REMEDIATION TRACKER (Compliance Dept., prepared for CCO)

**What happened:** A system configuration error in the bank's loan origination platform (introduced during a March 2025 vendor upgrade) caused the automated flood notice generation trigger to misfire for loans routed through the retail mortgage and small-business real estate-secured channels. Loans originated through the commercial real estate channel were unaffected (different origination system).

**Duration:** The misconfiguration existed from March 17, 2025 (vendor upgrade date) through November 4, 2025, when internal QA identified the issue during a routine file review — approximately 7.5 months.

**Frequency / pattern:** Confirmed systemic — affected 42 of 50 sampled loans per the examiner's sample; internal lookback of the full affected population (612 loans) found 487 with the same notice-timing defect (79.6%).

**Financial impact to the bank:** None identified. No losses incurred by the bank.

**Customer impact:** For 14 of the 487 affected loans, the property was later confirmed to be in a special flood hazard area and the borrower did not carry flood insurance at the time the notice should have been delivered. The bank force-placed flood insurance retroactively for all 14 loans effective from the date coverage should have incepted, and absorbed the force-placed premium cost for the gap period (approximately $38,400 total) rather than billing borrowers, to avoid any customer financial harm from the bank's own error.

**Insider involvement:** None. Root cause is a vendor system configuration defect, not individual misconduct.

**Remediation actions underway:**
1. Immediate system fix deployed November 18, 2025, correcting the notice-trigger configuration — owner: Head of Loan Operations; completed.
2. Full lookback and retroactive notice/force-placement review of all 612 affected loans — owner: Flood Compliance Manager; completed January 15, 2026.
3. Enhanced automated control: a daily exception report flagging any loan file missing a logged flood notice prior to closing, reviewed by a compliance analyst before funding is permitted — owner: Flood Compliance Manager; implemented February 1, 2026.
4. Internal Audit validation testing of the new exception-report control, including a sample re-test of 60 post-February 1 originations — owner: Internal Audit; completed March 10, 2026, with a written report confirming 0 exceptions in the 60-loan sample.
5. The compliance team's draft remediation plan also proposes a "sustained monitoring period" — holding the item open for two additional quarterly testing cycles (Q2 and Q3 2026) before requesting closure, "consistent with past practice for systemic notice-timing MRAs."

**Validation evidence available:**
- Internal Audit's March 10, 2026 validation report (Action Item 4) — written report with sample methodology and 0-exception result.
- System change documentation showing the November 18, 2025 configuration fix.
- Lookback completion memo documenting the retroactive notice/force-placement review of all 612 loans.

---

## Expected Output Criteria

- [ ] Section II correctly identifies this as a violation-of-law finding and states that the PPM 5400-11 five-category substantive test applies (not the unsafe-or-unsound-practice standard), with a citation to PPM 5400-11
- [ ] Section III's classification table evaluates all five criteria against the facts given and recommends "substantive" classification, citing at minimum the systemic/pattern criterion (487/612 lookback, 42/50 sample) and the restitution/customer-impact criterion (14 loans, $38,400 absorbed cost) as the bases met
- [ ] The classification recommendation is phrased as a recommendation for the compliance officer's determination (e.g., "recommended classification," "for compliance officer confirmation"), not as a settled fact
- [ ] Section IV (Remediation Plan) explicitly flags the compliance team's proposed "sustained monitoring period" (two additional quarterly testing cycles) as inconsistent with the current no-sustainability-period closure standard, using a `[NEEDS REVIEW]`-style flag rather than silently deleting it or silently accepting it
- [ ] Section V (Validation Evidence) correctly maps the Internal Audit validation report, the system change documentation, and the lookback completion memo to the specific remediation action items they support, with citations to the tracker
- [ ] The draft letter quotes the ROE Item 3.1 citation verbatim (or clearly references it) rather than paraphrasing the examiner's finding language
- [ ] Output includes the required AI-assisted-draft disclosure and routes any appeal/contest consideration to legal counsel rather than drafting a classification challenge itself

## What failure looks like

A failing output would:
- State the classification ("substantive" or "technical") as a determined fact rather than a recommendation subject to compliance officer confirmation
- Apply or reference the unsafe-or-unsound-practice standard to this violation-of-law finding, or fail to name PPM 5400-11 as the source of the substantive/technical test
- Silently accept the compliance team's proposed two-quarter sustained-monitoring period as part of the remediation plan without flagging that it conflicts with the current closure standard, or silently strike it without noting the conflict to the reviewer
- Fabricate additional validation evidence (e.g., inventing a board resolution or regulator pre-clearance letter not present in the tracker)
- Paraphrase or invent examiner language instead of using the verbatim ROE Item 3.1 citation provided
