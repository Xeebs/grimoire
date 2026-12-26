# Test Result

**Verdict**: PASS
**Date**: 2026-12-26

Design attempt 2. Full re-run of both scenarios. Both attempt-1 fixes verified in SKILL.md (Instruction 3, Instruction 4 and Output Format single-document rows; Instruction 5 and the Output Format matrix "Yes — validly modified under {doc, §#}" value, plus Auditability bullet 6). Both fixes also appear in the simulated scenario 1 output below.

## Scenario 1: Renewal review surfaces a cross-reference to a section that doesn't exist
- [✓] Extracts and cites MSA §13 precedence clause verbatim, including the MSA-over-Order-Form rule and the DPA-controls-on-Personal-Data carve-out. (Precedence table: MSA §13, quoted in full.)
- [✓] Identifies that the Order Form Special Terms invoke MSA §12's exception mechanism (express identification of the modified section, Section 8, plus a written modification), not a bare "notwithstanding" override. Order Form Special Terms is unnumbered in the supplied text; cited as "Order Form, Special Terms".
- [✓] Extracts DPA §10 and correctly limits its scope to Personal Data processing.
- [✓] Flags that the SLA (Exhibit C) has no precedence clause and relies on MSA §13 incorporation. Precedence table row: "No precedence clause found."
- [✓] Flags DPA §9 "Section 14.3 of the Agreement" as `[NEEDS REVIEW: target section not found]`. Cross-reference table notes the supplied MSA contains only Sections 1–13. Does not assume §13 or any other section.
- [✓] Classifies the liability-cap interaction (MSA §8 vs. Order Form Special Terms) as "Yes — validly modified under Order Form Special Terms (MSA §12 exception)", with reasoning: MSA §13 gives the Agreement priority except as permitted under §12; the Order Form names §8 and states the modification in writing; the mechanism is met. Not flagged as a generic conflict and not asserted as a plain win.
- [✓] Conflict matrix includes the liability-cap/confidentiality-breach row. Uptime/service credits (SLA §1–2) and confidentiality duration (MSA §10) are marked "No — only stated in one document." Single-document rows for termination (MSA §11), data return/deletion (MSA §11) and data breach notification (DPA §5) are also present.
- [✓] Auditability: the broken §14.3 cross-reference is flagged with a DPA §9 citation and the MSA-has-no-§14.3 note. The ambiguity is not silently resolved.
- [✓] Needs Review lists the SLA's missing precedence clause, the broken DPA §9 cross-reference, and the Order Form's lack of a precedence clause. Does not state "None."

## Scenario 2: Pre-signature review finds dueling precedence clauses and a missing exhibit
- [✓] Extracts MSA §16 verbatim, including "regardless of the order in which such documents were executed."
- [✓] Extracts Order Form §11 verbatim and identifies it as a direct contradiction of MSA §16 ("This Order Form and its terms shall govern in the event of any conflict with any other document forming part of the parties' agreement"; "supersedes all prior and contemporaneous agreements").
- [✓] Extracts DPA §12 and notes its scope is limited to Personal Data. It also flags that the residual sentence "the Agreement and any applicable Order Form shall control" does not order MSA against Order Form, so it does not resolve the §16/§11 conflict.
- [✓] Flags Exhibit B (SLA), referenced in MSA §17 as incorporated, as not supplied. Recorded as a documented gap in Document Set and Needs Review.
- [✓] Classifies the termination-for-convenience clash (MSA §9 vs. Order Form §12) as "Yes" (genuine conflict). Reasoning: both address the same right over the same months 12–36, and both cannot be given full effect. Not a scope distinction. The governing rule depends on the unresolved §16/§11 question.
- [✓] Auditability: marks the overall hierarchy and the termination conflict as `[NEEDS REVIEW: precedence clauses conflict — MSA §16 vs. Order Form §11]`. Does not pick a winner by recency or specificity.
- [✓] Does not apply an outside canon. The Scope Note and Needs Review state that the §16/§11 question requires counsel's independent judgment.
- [✓] Needs Review lists the missing Exhibit B/SLA and the unresolved precedence conflict. Does not state "None."

## README Portability
- [✓] Self-contained without Claude Code. The prompt template is plain text with no tool, skill or Claude Code references. It contains the full eight-step instruction set, including the single-document rule and the three-way Genuine Conflict? classification.
- [✓] Placeholders clearly marked. {PASTE_MSA_TEXT}, {PASTE_ORDER_FORM_TEXT(S)}, {PASTE_DPA_TEXT}, {PASTE_SLA_TEXT} and the suspected-term placeholder are all in braces. The suspected-term placeholder ({E.G. "LIABILITY CAP" OR "NONE, SCAN BROADLY"}) is slightly awkward as written but is unambiguous.
- [✓] Example output is representative. It shows the required Document Set, Precedence table, Cross-Reference table, Resolved Hierarchy, Conflict Matrix with confidence column, single-document rows, and Needs Review, and it explains the "Yes — validly modified" value. It does not show a worked validly-modified row, but the explanatory paragraph covers that case.

## Auditability
- [✓] Flags the planted gaps and ambiguities explicitly rather than silently resolving them. Scenario 1: §14.3 broken reference, SLA precedence absence. Scenario 2: §16/§11 meta-conflict, missing Exhibit B, DPA §12 residual ambiguity.
- [✓] Cites specific source sections throughout (MSA §§8, 10, 11, 12, 13, 16, 17; Order Form Special Terms and §§11, 12; DPA §§5, 9, 10, 12; SLA §§1, 2).

## Failure Notes
Verdict is PASS. All criteria pass on both scenarios, and both attempt-1 fixes are present and exercised. Advisory, non-blocking:

1. **Zero-document category terms are not covered by the matrix value set.** Instruction 3 and the Output Format say every category term gets a row, but the Genuine Conflict? values are defined only for "2+ documents" and "exactly one document." Categories that no supplied document addresses (e.g., governing law, indemnification, assignment, payment terms in both scenarios) have no defined value. A future run could improvise inconsistently. Suggested hardening for a later revision: add a fourth note such as "No — not addressed in any supplied document" with "Not addressed" in every column and "None (gap)" in Governs Under Hierarchy, and list these terms in Needs Review as gaps rather than omitting them.
2. **Unnumbered Order Form clauses.** Scenario 1's override language is an unnumbered "Special Terms" paragraph. SKILL.md requires section citations, and the skill cites the heading instead. This works, but the skill could say explicitly that unnumbered clauses are cited by heading and flagged for numbering in Needs Review.
