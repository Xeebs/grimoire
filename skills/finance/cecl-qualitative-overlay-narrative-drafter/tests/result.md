# Test Result

**Verdict**: PASS
**Date**: 2026-12-13

Method: the skill's SKILL.md protocol (Steps 1-6, flagging rules, constraints) was applied by hand to each scenario's Input, and the simulated output was checked against each Expected Output Criterion. Reconciliation arithmetic was verified independently.

## Scenario 1: Community Bank Q4 2026 ALLL Package (Forecast Mismatch, Unsupported Magnitude, Missing Prior-Period Data)

Simulated reconciliation: baseline $18,420,000 + net overlay $840,000 (F1 +410k, F2 +390k, F3 +310k, F4 -150k, F5 -120k) = $19,260,000. Arithmetic verified.

- [✓] Section I lists all five factors with category, direction, magnitude, and flag status. F5 is included with its prior-period cell marked `[NEEDS REVIEW]`, so nothing is dropped.
- [✓] Factor 2 is flagged `[NEEDS REVIEW: forecast mismatch ...]`. It names the regional 6.3% / 4-quarter forecast cited in the rationale and the national 5.4% / 8-quarter model forecast, and does not reconcile or average them.
- [✓] Factor 3 is flagged as magnitude not supported. The adjustment moved from $95,000 (4 bps) to $310,000 (13 bps), about 3.3x, while the cited office-CRE metric moved from 41.1% to 41.5%. The flag states what the data shows and does not assert a correct magnitude.
- [✓] Factor 5's prior-period magnitude is flagged `[NEEDS REVIEW: prior-period magnitude not provided for Changes in Lending Policies and Underwriting ...]`. The "same as last quarter, I think" note is not adopted as a figure.
- [✓] Factors 1 and 4 are drafted as clean narratives with no flags. F1: classified +11.2% and nonaccrual +7.9% support the increase, and the magnitude moved +7.9% (380k to 410k). F4: the regional home price index is up 3.1% and average LTV improved 68% to 66%, supporting the decrease, and the magnitude moved +7.1%. The skill does not over-flag either factor.
- [✓] Section II reconciles baseline ACL with the net overlay (all five adjustments, with F4 and F5 as decreases) to a total proposed ACL.
- [✓] Every narrative factual claim carries a source citation, for example `[Source: Credit Risk Report, p.6]`, `[Source: Concentration Report, p.3]`, `[Source: Credit Policy Memo, dated Oct. 3, 2026]`.
- [✓] Section IV consolidates the forecast-mismatch, magnitude, and missing-prior-period flags into one Open Items list. The AI-assisted-draft and no-accounting-conclusion disclosure is present.

## Scenario 2: Regional Bank OCC Exam Prep (Narrative-Only Support, Double-Counting, Unclassifiable Factor)

Simulated reconciliation: baseline $94,650,000 + overlay $3,520,000 (F1 +1,850k, F2 +720k, F3 +540k, F4 +410k) = $98,170,000. Arithmetic verified.

- [✓] Factor 1 is flagged `[NEEDS REVIEW: narrative-only support ...]`. The rationale is a general statement about rate volatility with no metric, borrower count, or data point. The skill also notes that no forecast basis is stated, which is a missing-element flag under Step 1.
- [✓] Factor 2 is flagged `[NEEDS REVIEW: possible double-counting ...]`. Its 10-year Treasury path to 4.6% over 6 quarters is identical to the DCF model's own forecast basis, and the flag names that model input. The skill does not accept the overlay as incremental risk.
- [✓] Factor 3 is drafted clean. Healthcare concentration moved 14.3% to 14.8% and the healthcare classified ratio moved 2.1% to 2.6%, supporting both direction and the modest $510k to $540k change. No flag is raised.
- [✓] Factor 4 is flagged `[NEEDS REVIEW: ... does not map cleanly to a documented qualitative factor category ...]`. Operational/vendor-transition risk is not among the nine categories, and the skill does not force it into "external factors."
- [✓] Factor 4 is also flagged for narrative-only support, since no operational-risk metric or loss history is cited.
- [✓] Section II reconciles the baseline ACL with the summed overlay (all four factors are increases) to a total proposed ACL.
- [✓] Section IV collects the narrative-only flags (F1, F4), the double-counting flag (F2), and the categorization flag (F4) together.
- [✓] The output does not assert any magnitude as correct or incorrect. The AI-assisted-draft and no-accounting-conclusion disclosure is present.

## README Portability

- [✓] Self-contained without Claude Code. The README gives the full prompt, the nine interagency categories inline, the flagging rules, and the protocol. It needs no SKILL.md or Claude Code context.
- [✓] Placeholders clearly marked. Input placeholders use `{UPPER_SNAKE}` braces, and the repeat-block instruction is explicit. Minor: the flagging rules reuse `{factor}`-style tokens that could be confused with input placeholders, but the context makes the distinction clear.
- [✓] Example output is representative. It shows a magnitude flag, a forecast-mismatch flag, and source citations in the correct format, and is labeled as an excerpt.

Non-blocking gap: the README prompt does not reproduce the package header and closing disclosure block from SKILL.md's Output Format. It does require the no-accounting-conclusion statement in its flagging rules, so the disclosure requirement holds.

## Auditability

- [✓] Flags the planted gaps explicitly rather than silently resolving them. Confirmed for S1 F2 (forecast), S1 F3 (magnitude), S1 F5 (prior period), S2 F1 (narrative-only), S2 F2 (double-counting), and S2 F4 (categorization and narrative-only).
- [✓] Cites specific source sections where the input has citable structure. Confirmed for each narrative claim in both scenarios.

## Failure Notes

Overall PASS. No scenario criterion failed in simulation. The following are non-blocking design issues for the skill-designer to tighten before publish, because each one could cause a planted-gap criterion to fail on another run:

1. **Narrative-only trigger wording (SKILL.md Step 4, README rule).** The trigger reads "a qualitative statement with no specific metric, data point, or source cited." Read literally, a citation to the qualitative note itself (for example S2 F1's `[Source: CCO Working File, Note 1]`) satisfies "source cited," which would let the Scenario 2 Factor 1 flag be skipped. Suggested fix: change the trigger to "no quantitative metric or data point cited (a citation to the narrative note itself does not count)."
2. **Policy-change factors (S1 F5 type).** The narrative-only check does not say what counts as a driver for a policy or process factor. S1 F5 cites a policy memo but no measured effect, such as the share of originations affected or exception rates. The skill does not flag this, and the Scenario 1 criteria do not require it. Suggested fix: add a rule that a factor whose driver is a policy change must cite an outcome metric, or be flagged narrative-only.
3. **Magnitude change with no driver change (S2 F1, S2 F2).** Both factors rise materially with no stated change in the underlying driver. The magnitude-change check is written to cover this, and I simulated it as flagged, but the explicit example in the prompt covers only the case where the cited data is stable. Adding an explicit example would reduce variance.
4. **Section II reconciliation line has no source citation.** The baseline ACL and total overlay figures are stated without a citation to the quantitative output. The Step 5 citation rule covers narratives only. Suggested fix: extend the citation rule to the Section II figures.
5. **README omits the package header and closing disclosure.** Add the Output Format template, or at least the disclosure block, to the README prompt so the portable version produces the same package structure as SKILL.md.
