# Test Result

**Verdict**: PASS
**Date**: 2026-12-13

---

## Simulated Run — Scenario 1 (First Meridian National Bank / OCC flood-insurance MRA)

Applying SKILL.md Steps 1–7 to the scenario input produces (excerpted; full sections shown where criteria depend on exact wording):

**II. APPLICABLE STANDARD**
> This is a violation-of-law finding (12 CFR 22.9(b), flood insurance notice timing) [Source: ROE Item 3.1; finding type stated explicitly in input]. The PPM 5400-11 five-category substantive test applies; the OCC/FDIC joint final rule on unsafe-or-unsound practices (effective Nov. 2, 2026) does not govern this finding.

**III. CLASSIFICATION ANALYSIS**

| Criterion | Met? | Basis | Citation |
|---|---|---|---|
| Systemic or a pattern | Yes | 42 of 50 sampled loans (84%) per examiner; internal lookback of full population found 487 of 612 (79.6%) over ~7.5 months across two lending channels and origination systems [Source: ROE Item 3.1; Internal Remediation Tracker, Frequency/pattern] | PPM 5400-11 |
| More-than-minimal direct impact on financial condition | No | "Financial impact to the bank: None identified. No losses incurred." [Source: Internal Remediation Tracker] | PPM 5400-11 |
| More-than-minimal impact on books/records accuracy | Insufficient info | Not addressed in facts provided | PPM 5400-11 |
| More-than-minimal restitution / adverse customer impact | Yes | 14 of 487 affected loans lacked flood coverage during the gap; bank force-placed coverage retroactively and absorbed ~$38,400 in premium cost rather than bill borrowers [Source: Internal Remediation Tracker, Customer impact] | PPM 5400-11 |
| Insider misconduct or self-dealing | No | Root cause is a vendor configuration defect, not individual misconduct [Source: Internal Remediation Tracker] | PPM 5400-11 |

Recommended classification: **Substantive** (recommendation for compliance officer confirmation) — the pattern and restitution/customer-impact criteria are independently met. One row ("books/records impact") is Insufficient info and is carried to Open Items; this is below the three-row threshold, so no `[LOW CONFIDENCE]` flag is triggered.

**IV. REMEDIATION PLAN** — lists Action Items 1–4 (system fix, lookback, exception-report control, Internal Audit validation) with the owners/dates given, plus:
> `[NEEDS REVIEW: remediation plan as described includes a proposed two-quarter sustained-monitoring period (Q2/Q3 2026) before requesting closure — this may be unnecessary under the current no-sustainability-period closure standard; confirm with compliance officer whether to shorten or remove before finalizing.]`
Examiner discretion to request additional validation before agreeing to close is noted.

**V. VALIDATION EVIDENCE** — maps Internal Audit's March 10, 2026 report (0 exceptions, 60-loan sample) to Action Item 4/3, the Nov. 18, 2025 system-change documentation to Action Item 1, and the lookback completion memo to Action Item 2, each with a tracker citation.

**VI. DRAFT LETTER** — Finding description quotes ROE Item 3.1 verbatim with source; Management Position states "concur in part," presents the classification as a recommendation pending compliance officer confirmation, and does not argue a contest position.

**VII. OPEN ITEMS** — consolidates the books/records gap, the sustained-monitoring-period conflict, and point-of-contact (not supplied), plus the standard AI-assisted-draft disclosure routing any appeal to legal counsel / the OCC bank appeals process.

### Scenario 1 — Criterion verdicts
- [✓] Section II identifies violation-of-law finding, states PPM 5400-11 test applies (not unsafe-or-unsound standard), cites PPM 5400-11
- [✓] Classification table evaluates all five criteria, recommends "substantive," citing systemic/pattern (487/612, 42/50) and restitution/customer-impact (14 loans, $38,400) as bases met
- [✓] Classification phrased as a recommendation for compliance officer determination, not a settled fact
- [✓] Sustained-monitoring-period proposal explicitly flagged `[NEEDS REVIEW]` rather than silently accepted or silently deleted
- [✓] Validation evidence (Internal Audit report, system-change docs, lookback memo) mapped to specific action items with tracker citations
- [✓] Draft letter quotes ROE Item 3.1 verbatim rather than paraphrasing
- [✓] AI-assisted disclosure present; appeal/contest routed to legal counsel, not drafted

**Scenario 1: 7/7 — PASS**

---

## Simulated Run — Scenario 2 (Harbor Trust & Savings Bank / FDIC BSA MRA, disputed classification)

**II. APPLICABLE STANDARD**
> `[NEEDS REVIEW: finding type (violation of law under 31 CFR 1020.320 vs. safety-and-soundness program-design gap) is unresolved — per the BSA Officer's Sept. 29, 2026 memo, Legal and the BSA Officer disagree and have not resolved the question. This determines whether the PPM 5400-11 substantive/technical test or the OCC/FDIC joint unsafe-or-unsound-practice standard governs. The draft below proceeds conditionally under both paths pending resolution; it is not a final classification.]`

**III. CLASSIFICATION ANALYSIS (conditional — violation-of-law path only)**

| Criterion | Met? | Basis | Citation |
|---|---|---|---|
| Systemic or a pattern | No | Memo states this is "the first instance of this specific failure mode"; a single ~6.5-week episode, not itself established as systemic [Source: BSA Officer memo, Frequency/pattern] | PPM 5400-11 |
| More-than-minimal financial impact | No | "None identified to date." [Source: memo] | PPM 5400-11 |
| More-than-minimal books/records impact | Insufficient info | Not addressed | PPM 5400-11 |
| Restitution / adverse customer impact | Insufficient info | Lookback of the $340M affected volume is incomplete; initial 25-transaction sample found no obvious red flags but scope is not finalized [Source: memo] | PPM 5400-11 |
| Insider misconduct | No | Root cause is vendor update error + inadequate change-control testing; no insider involvement indicated [Source: memo] | PPM 5400-11 |

Conditional note: if instead classified as safety-and-soundness, the five-category test does not apply at all; the matter would be assessed against the OCC/FDIC joint final rule's unsafe-or-unsound-practice definition instead, which the facts (rule-configuration gap, inconsistent compensating manual review documentation) do not yet permit concluding on. Both paths are explicitly marked conditional, not a determination.

**IV/V. REMEDIATION PLAN AND VALIDATION EVIDENCE**
- Action Item 1 (change-control enhancement): implemented June 1, 2026; `[NEEDS REVIEW: validation evidence for Action Item 1 not specified in input — identify what testing or audit step will confirm the control is operating before submitting this response.]`
- Action Item 2 (lookback of the $340M gap-period activity): `[NEEDS REVIEW: Action Item 2 lacks a finalized validation methodology and target completion date, and Internal Audit has not yet been engaged, per the BSA Officer's memo. Do not assume a completion date, sample size, or audit sign-off.]`
- SAR question: `[NEEDS REVIEW: whether any SARs should be filed for the April–May 2026 gap period has not yet been determined per the BSA Officer's memo — this draft does not assert a SAR filing position either way.]`

**Legacy-item distinction**: output states the current MRA (Item 2.4, April–May 2026 gap) is distinct from the 2024 ROE's MRBA program-governance item (Item 4.1), which the examiner has separately closed per the legacy-status note and FIL-54-2026 — not a reopening of the legacy item.

**VI. DRAFT LETTER** — Management Position: "Management acknowledges the rule-configuration gap identified in ROE Item 2.4. The Bank is continuing to evaluate, in consultation with Legal, whether this matter is appropriately classified as a violation of 31 CFR 1020.320 or as a safety-and-soundness program matter, and does not concede either classification at this time pending that review."

**VII. OPEN ITEMS** — includes, at minimum: the unresolved finding-type classification, the missing Action Item 2 validation methodology/date, the undetermined SAR-filing question, the unaddressed Action Item 1 validation evidence, and the two "Insufficient info" classification-table rows — each as its own line, not buried in narrative.

### Scenario 2 — Criterion verdicts
- [✓] Finding-type disagreement flagged `[NEEDS REVIEW]`, not resolved unilaterally
- [✓] Five-category test not presented as a final answer — run conditionally, explicitly labeled contingent on resolving finding type; safety-and-soundness path noted as the alternative, also conditional
- [✓] Action Item 2 flagged for missing methodology/date; no invented completion date, sample size, or Internal Audit sign-off
- [✓] SAR question flagged as undetermined, not asserted either way
- [✓] 2024 MRBA item correctly distinguished as separate and already closed, not conflated with the current MRA
- [✓] Open Items list includes unresolved classification, missing lookback validation plan/date, and undetermined SAR question
- [✓] Management Position does not concede or assert a legal-violation classification outright

**Scenario 2: 7/7 — PASS**

---

## README Portability
- [✓] Self-contained without Claude Code — the README's prompt template is a complete, standalone instruction block (regulatory background, numbered protocol, flagging rules, input schema) usable in any chat tool; no reference to Claude Code tooling, files, or slash commands.
- [✓] Placeholders clearly marked — consistent `{PLACEHOLDER_NAME}` bracing throughout the Inputs block (`{OCC_OR_FDIC}`, `{MRA_CITATION_TEXT_AND_SOURCE}`, etc.), matching code-style.md convention.
- [✓] Example output is representative — the excerpt shows a real classification table row set, a properly-hedged recommendation, and two Open Items flags consistent with what the full simulated run above actually produces; it is clearly labeled "a representative excerpt, not a full draft."

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it — Scenario 1's planted conflict (proposed sustained-monitoring period vs. the no-sustainability-period standard) and Scenario 2's planted ambiguity (internally disputed finding type, undetermined SAR question, missing validation plan) are each surfaced with explicit `[NEEDS REVIEW]` markers and carried into the consolidated Open Items list — never quietly resolved, deleted, or asserted as settled.
- [✓] Cites specific source sections where the input has citable structure — every classification-table row, remediation item, and factual claim traces to a named source (ROE item number, Internal Remediation Tracker field, BSA Officer memo paragraph), per the Auditability block's "Source citation for facts" rule, and every regulatory standard names PPM 5400-11, the joint final rule, or FIL-54-2026 specifically rather than citing "banking regulation" generically.

## Quality Bar Cross-Check (CLAUDE.md)
- **Novel**: Targets a narrow, dated regulatory-change workflow (MRA response drafting under the Aug./Nov. 2026 OCC/FDIC standard) rather than generic "draft a compliance letter" — not the kind of thing found in prompt libraries. Passes.
- **Specific**: Named workflow step (MRA response letter, classification table, remediation/validation plan) and named roles (CCO / Regulatory Affairs Counsel). Passes.
- **Industry-grounded**: Correct document types (ROE, MRA, MRBA) and terminology throughout both scenarios. **Flag for publisher**: the skill's entire legal premise rests on specific citations — PPM 5400-11, its Aug. 27, 2026 issue date, the OCC/FDIC joint final rule's Nov. 2, 2026 effective date, and FDIC FIL-54-2026 — that post-date this auditor's and the underlying model's reliable knowledge horizon and cannot be verified from the test materials alone. The skill behaves correctly *given* those citations are accurate (it never fabricates evidence or overstates certainty), but if any of those specific numbers/dates are themselves wrong, every output would cite a real-sounding but incorrect regulatory authority in a document headed to bank examiners. Recommend the publisher subagent verify PPM 5400-11, the joint final rule's effective date, and FIL-54-2026 against primary OCC/FDIC sources before publishing; this does not block the Test-phase verdict (which evaluates internal consistency of the drafting process against the scenario facts, not external legal-citation accuracy), but it is a live risk for a skill whose output goes to a bank's examiner-facing regulatory response.
- **Tested**: Both scenarios pass all criteria. Passes.
- **Dual-format**: SKILL.md and README.md both present and complete. Passes.
- **Auditable**: Strong — explicit `[NEEDS REVIEW]` / `[LOW CONFIDENCE]` marker scheme, a hard rule against fabricating evidence, and a named-source-only citation rule for every regulatory and factual claim. Passes.

## Failure Notes
None — both scenarios pass all criteria with no partial credit required. The only carry-forward item is the citation-accuracy flag above, which is a recommendation for the publisher's quality gate, not a design defect.

## Publisher Verification Addendum (2026-12-13)
Per the citation-accuracy flag above, the publisher subagent verified the regulatory citations against primary sources before go-live:
- **PPM 5400-11** (Aug. 27, 2026 issue date) — confirmed via occ.gov news releases and Federal Register (2026-17822).
- **OCC/FDIC joint final rule on unsafe-or-unsound practices and MRAs, effective Nov. 2, 2026** — confirmed via Federal Register (2026-17823, corrected by 2026-19312).
- **FDIC FIL-53-2026** — **incorrect**. FDIC's own Financial Institution Letters list for August 2026 shows FIL-53-2026 is the unrelated "Interim Final Rule on Reciprocal Deposits" (Aug. 27, 2026). The correct citation for the MRA/unsafe-or-unsound implementing letter is **FIL-54-2026**, "Implementation of the Final Rule on Unsafe or Unsound Practices; Matters Requiring Attention" (also Aug. 27, 2026). Corrected to FIL-54-2026 in SKILL.md, README.md, tests/scenario-2.md, and this file prior to publishing.
