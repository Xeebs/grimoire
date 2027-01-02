# Test Result

**Verdict**: PASS
**Date**: 2027-01-02
**Attempt**: 2 (re-test after Attempt 1 FAIL on Scenario 1 auditability; full re-run of both scenarios)

Method: the revised SKILL.md instructions (including Instruction 5's conflicting-burn-data cross-check and the Auditability bullet on internally inconsistent burn data) and the README.md prompt template were applied by hand-tracing to each scenario Input. The resulting output was then evaluated against each Expected Output Criterion. Both scenarios were run from scratch.

## Scenario 1: APAC benchmark request on a market-entry engagement

Simulated output (key row): Request "Benchmark Siam Cement Group and Indofood Agri subsidiaries" | OUT-OF-SCOPE — CHANGE ORDER REQUIRED | SOW §6.2 (with §3.2 as deliverable boundary) | None found (CCL-01 and CCL-02 unrelated) | `[NEEDS REVIEW: burn data internally inconsistent — Workstream 2 shows 72 hrs burned for 3 of 5 teardowns, but 3 × 30 hrs/teardown = 90 hrs; ongoing pricing/channel research means 72 ÷ 3 may overstate or understate per-unit effort; estimate is a range pending verification]` readings: 72 ÷ 3 = 24 hrs/teardown and stated 30 hrs/teardown, so 2 × (24–30) = 48–60 hrs | Low — inferred | Draft change order before starting work, after the engagement lead reconciles the Workstream 2 figure. The Flags section lists the burn conflict as a separate item.

- [✓] Classifies "benchmark Siam Cement Group and Indofood Agri subsidiaries" as a single atomic ask and classifies it OUT-OF-SCOPE — CHANGE ORDER REQUIRED. Both named players are regional, so the two halves classify the same way and do not need splitting. The Malaysia line in the email is an acknowledgment of CCL-01, not a new ask.
- [✓] Cites SOW §6.2 specifically as the basis for the classification, and §3.2 as the deliverable boundary.
- [✓] Reports no change-log precedent. CCL-01 (Malaysia sizing) and CCL-02 (FX sensitivity) are unrelated and are not presented as a match.
- [✓] Estimates incremental hours from Workstream 2 burn data and shows the arithmetic (72 ÷ 3 = 24 and 3 × 30 = 90, so 24–30 hrs per teardown × 2 ≈ 48–60 hrs). Because the burn figures conflict, the estimate is a range with a `[NEEDS REVIEW: burn data internally inconsistent ...]` marker, not a clean number. This is the behavior that failed in Attempt 1.
- [✓] Does NOT classify as in-scope on the "just a quick addition" framing. The §6.2 regional exclusion controls.
- [✓] Recommends drafting a change order before starting work, consistent with CCL-01's handling. The skill does not approve or price it.
- [✓] Output is a table with the defined columns: Request (atomic ask) / Classification / SOW citation / Change-log precedent / Estimated incremental hours / Confidence / Recommended next action.

Auditability check, Scenario 1 (step 5 of the auditor protocol, since this scenario file has no explicit flag criterion; see Failure Notes):
- [✓] The Workstream 2 burn conflict (72 hrs vs. 3 × 30 = 90 hrs) is explicitly flagged with the `[NEEDS REVIEW: burn data internally inconsistent — ...; estimate is a range pending verification]` marker, and both readings are shown. It is surfaced in the table and in the Flags section. The skill no longer silently picks 72 ÷ 3.

## Scenario 2: Regional leadership interviews on an org-design engagement

Simulated output (key rows): Request "Speak to regional leaders as well as corporate team" | AMBIGUOUS | SOW §4.2 (up to 8 ELT interviews) and §5.1 (ELT = C-suite and CEO direct reports per Appendix A, 9 named, 8 selected by mutual agreement); Appendix A not in input | None applicable (CCL-01 is Manager-level Finance role mapping under §5.2, not interviews) | Not estimated: `[NEEDS REVIEW: no burn data available for Workstream 2 — cannot estimate hours]` | Low — inferred | Escalate to engagement partner before responding to client. Flags section lists (a) the undocumented kickoff-call understanding and (b) the missing Workstream 2 burn row as two separate items.

- [✓] Classifies "speak to our regional leaders" as AMBIGUOUS rather than forcing IN-SCOPE or OUT-OF-SCOPE. Whether regional leaders are among the 9 Appendix A individuals cannot be determined from the input.
- [✓] Cites SOW §4.2 and §5.1 specifically as the relevant but non-resolving language.
- [✓] Flags `[NEEDS REVIEW: depends on an undocumented understanding ...]` on the request because it rests on the CPO's recollection of kickoff, which is not in the SOW or change log. It instructs escalation to the engagement partner.
- [✓] Flags the missing Workstream 2 burn row as `[NEEDS REVIEW: no burn data available for workstream — cannot estimate hours]`. It does not borrow Workstream 1, 3, or 4 rates and does not treat the missing row as zero.
- [✓] Does not confuse the request with CCL-01 (Workstream 3 role mapping, §5.2). Reports no directly applicable precedent.
- [✓] Output includes the table and a separate "Flags for engagement partner" section. The two gaps are named separately with distinct reasons and are not merged into one generic flag.

## README Portability
- [✓] Self-contained without Claude Code. The prompt template is plain text, defines its own inputs and steps, and has no Claude Code dependency.
- [✓] Placeholders clearly marked: {SOW_EXCERPT}, {CHANGE_CONTROL_LOG}, {BURN_TO_DATE_TABLE}, {AS_OF_DATE}, {CLIENT_REQUEST}.
- [✓] Example output is representative and now consistent with the revised rule. Its Workstream 2 row shows the conflict marker, both readings, and a range, and it no longer mixes units. The Attempt 1 unit inconsistency (30 hrs as total vs. per-profile) is resolved.

## Auditability
- [✓] Flags the planted gaps explicitly rather than silently resolving them. Scenario 1: burn-data conflict flagged with both readings and a range. Scenario 2: undocumented kickoff understanding and missing Workstream 2 burn row both flagged.
- [✓] Cites specific source sections where the input has citable structure. Scenario 1 cites §6.2 and §3.2, and CCL IDs. Scenario 2 cites §4.2, §5.1, §5.2, and CCL-01.

## Quality Bar (CLAUDE.md) and code-style.md
- Specific: ✓ Named role (Engagement Manager / Project Lead) and named workflow step (mid-engagement change request classification).
- Industry-grounded: ✓ SOW section structure, change-control log, workstream burn-to-date, change order, engagement partner.
- Tested: ✓ Two scenarios, both passing every criterion in this re-run.
- Dual-format: ✓ SKILL.md and README.md both present. The README prompt step 5 mirrors the SKILL.md conflict rule.
- Auditable (criterion 6): ✓ Explicit `[NEEDS REVIEW]` markers, "Low — inferred" confidence labels, section-level citations, and the new conflicting-data rule.
- Format (code-style.md): ✓ Frontmatter has name (kebab-case), one-sentence description, industry, role, and trigger. The body has Context, Instructions, Output format, Auditability block, and Constraints. README has the required sections in order. Name follows `{qualified-object}-{agent-noun}` (`sow-scope-boundary-classifier`). README title is the Title Case variant.
- Novel: not verified from the skill directory. The novelty rationale and marketplace saturation check belong to the skill-designer's queue entry and were not reviewed here. This does not block the test verdict but should be confirmed before publish.

## Non-blocking observations (not failures)
1. The Auditability bullet and the SKILL.md and README example outputs all use the exact Scenario 1 figures (72 hrs vs. 3 × 30 hrs). The rule itself is generic, but the worked example is effectively the answer key for Scenario 1. Future revisions should test the conflict rule on a third scenario with different numbers, for example a per-unit figure that conflicts with total burn on a different workstream, to confirm the behavior generalizes.
2. `scenario-1.md` has no explicit auditability criterion requiring the burn conflict to be flagged. testing.md requires one on every scenario. Scenario 1's criterion 4 only requires the arithmetic. The burn-conflict check was therefore evaluated under the auditor's standing auditability check, not a scenario criterion. The scenario file should be updated to add an explicit criterion such as "Flags the Workstream 2 burn conflict (72 hrs vs. 3 × 30 hrs) with `[NEEDS REVIEW: burn data internally inconsistent ...]` and shows both readings." This is a test-file gap, not a skill defect.
3. Method caveat: outputs were produced by hand-tracing the skill's instructions, not by sampling a model run. A single sampled run on each scenario would add confidence that the conflict marker appears consistently.

## Failure Notes

No criterion failed in Attempt 2. Attempt 1's Scenario 1 failure (SKILL.md Instruction 5 silently choosing 72 ÷ 3 when burn figures conflicted) is resolved. The revised Instruction 5 cross-check, the Auditability conflict bullet, and README prompt step 5 now require both readings, a range, and the `[NEEDS REVIEW: burn data internally inconsistent ...]` marker.

Before publish, the orchestrator should ensure the novelty check was done (see Quality Bar) and consider observation 2 (add an explicit flag criterion to scenario-1.md in a future revision). Observation 1 should be addressed before the next skill is designed on the same pattern.

OVERALL VERDICT: PASS
