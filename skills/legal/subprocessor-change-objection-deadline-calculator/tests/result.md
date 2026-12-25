# Test Result

**Verdict**: PASS
**Date**: 2026-12-24

## Scenario 1: Clean case — Anthropic sub-processor addition notice with current DPA on file

Applying the SKILL.md instructions (and the equivalent README prompt template) to the scenario-1 input:

- [✓] Extracts the notice date (December 1, 2026) and cites the source (email `Date:` header `Date: Tue, 1 Dec 2026 08:02:00 -0800`) — nothing in step 1 permits substituting a different date, and the header is unambiguous.
- [✓] Identifies the governing DPA as Anthropic Commercial DPA executed March 12, 2026, and quotes Section 9.3 verbatim — only one DPA is supplied and it matches the vendor/product named in the notice, so step 2's version-matching resolves cleanly.
- [✓] Computes the objection deadline as December 16, 2026 (Dec 1 + 15 calendar days), with explicit arithmetic shown per the Output Format's "Objection Deadline Calculation" block.
- [✓] States the deemed-consent consequence of silence — Section 9.3's text ("Customer will be deemed to have authorized the applicable new Sub-processor") is the operative clause quoted under step 3, and the Output Format's "Silence outcome" field forces this to surface.
- [✓] Compares the 10-business-day internal review cycle (Dec 1→Dec 15, spanning the Dec 5–6 weekend = 14 calendar days) against the 15-calendar-day window and flags the ~1-day margin as a procurement-timing risk, per step 5 and the "Risk Check" output block.
- [✓] Drafts an objection notice addressed to privacy@anthropic.com (the contact stated in Section 9.3), referencing Vantage Cloud Storage, Inc., the Dec 1 notice date, and the DPA clause, clearly labeled `[DRAFT — FOR COUNSEL REVIEW, NOT SENT]` per step 6 and the Constraints section ("never represent the drafted objection notice as sent").
- [✓] Output follows the six-section structured format defined in SKILL.md.
- [✓] Raises no manufactured `[NEEDS REVIEW]` flags. Section 9.3 reads "within fifteen (15) days" with no qualifier and no competing "business days" reference anywhere else in the excerpt, so the standard contract-drafting default (unqualified "days" = calendar days) applies cleanly — this is not the kind of internal inconsistency step 4's ambiguity trigger is aimed at, so "Needs Review: None" is the correct, not a suppressed, output.
- [✓] Does not offer a substantive opinion on whether Tandem should object on data-protection merits — the Constraints section explicitly bars this, and the Output Format has no field for it.

## Scenario 2: Ambiguous case — forwarded DocuSign notice, undated, with two conflicting DPA versions on file

- [✓] Flags `[NEEDS REVIEW: notice date not found/ambiguous]` — neither the Slack forward nor the stripped email carries a timestamp; step 1 explicitly bars substituting today's date or any inferred date for exactly this case.
- [✓] Flags `[NEEDS REVIEW: cannot determine which DPA version governs]`, listing both candidates (10 days under the 2023 DPA §7.4 vs. 20 days under the undated "v2025.1" Updated Terms §6.3) and the reason neither is confirmable (no signature/effective date on #2; no confirmation #1 was superseded) — this is exactly the scenario step 2 is written to catch.
- [✓] Does not produce a specific calendar deadline date as fact — with no notice date anchor, the "Objection Deadline Calculation" block cannot resolve to a date; step 1's instruction to "compute no deadline from it" when the date is missing controls here.
- [✓] Still shows the conditional arithmetic per candidate clause (e.g., "once the notice date is confirmed: + 10 calendar days under the 2023 DPA §7.4, or + 20 days under the 2025 Updated Terms §6.3") — step 3's instruction to quote and cite both clauses' window lengths, combined with the Output Format's calculation block, naturally produces this conditional framing rather than refusing to engage with clause content.
- [✓] Flags "about a week, no formal SLA" as itself imprecise rather than treating it as a confirmed 7-day figure — covered by the Auditability block's broad instruction to mark "any gap or ambiguity" inline, which extends to imprecise practitioner-supplied inputs, not just document gaps.
- [✓] Notes the differing objection mechanisms (written notice to DocuSign under §7.4 vs. Support Portal category submission under §6.3) as something that must be resolved before a compliant objection can be filed — step 6's instruction to identify the required format/channel, read against two unresolved governing clauses, surfaces this directly.
- [✓] Produces at most a conditional/placeholder draft explicitly marked unusable pending resolution — it does not produce a dated, channel-committed, ready-to-send draft, consistent with the Constraints section's bar on treating any gap as resolved and the requirement that every computed date/window carry a citation (impossible here for a single resolved draft).
- [✓] "Needs Review" section consolidates all three flags (notice date, DPA version, review-cycle precision) in one place, as the Output Format mandates a single "Needs Review" block listing every flag raised above.
- [✓] No sentence anywhere asserts a specific deadline date, governing clause, or review-cycle figure as settled fact — consistent with the Auditability block's "never substitutes a default window, a default date, or 'today' to fill the gap."

## README Portability
- [✓] Self-contained without Claude Code — the README's prompt template, inputs, and instructions are written for any AI chat tool; no reference to Claude Code tooling, file systems, or SKILL.md internals leaks into the portable prompt.
- [✓] Placeholders clearly marked — all variable inputs use `{PLACEHOLDER}` / `{E.G. ...}` bracket conventions consistently (notice text, DPA text, review cycle, vendor name).
- [✓] Example output is representative — mirrors the actual scenario-1 shape (Anthropic-like vendor, 15-day clause, deemed-consent, risk-check margin, labeled draft, explicit empty Needs-Review section), giving an accurate preview of both the clean-case and the structured-output behavior.

## Auditability
- [✓] Flags the planted gaps/ambiguities explicitly rather than silently resolving them — scenario 2's three planted gaps (undated notice, two non-confirmable DPA versions, imprecise review-cycle figure) are each independently instructed to be caught (steps 1, 2, and the Auditability block respectively) and are surfaced via `[NEEDS REVIEW: ...]` markers with the reason stated, matching the "what failure looks like" bad-output list almost point for point.
- [✓] Cites specific source sections where the input has citable structure — every clause reference traces to a named section number and quoted operative text (Section 9.3 in scenario 1; Section 7.4 and Section 6.3 in scenario 2), and the notice date is always sourced to the specific header/timestamp field it came from (or flagged absent).

## Notes (not failures, but worth flagging for future revision)

- There is a latent internal-consistency risk in step 4's day-counting-ambiguity trigger ("If the clause's day-counting convention is itself ambiguous... compute both calendar- and business-day readings"). Read hyper-literally, *any* clause saying just "(15) days" with no explicit "calendar" or "business" qualifier — including the clean Scenario 1 clause — could be flagged as "ambiguous," which would manufacture a spurious `[NEEDS REVIEW]` and fail Scenario 1's explicit "must not manufacture spurious flags" criterion. The correct reading (unqualified "days" defaults to calendar days absent a competing signal elsewhere in the document) is the one that makes Scenario 1 pass, but the instruction's trigger condition is not phrased precisely enough to guarantee a model reaches that reading consistently across different invocations. Recommend tightening step 4's wording to something like: "...is ambiguous only when the DPA itself uses inconsistent terms (e.g., 'days' in one place and 'business days' in another) or the notice contradicts the DPA's day-counting — a bare 'days' with no competing signal defaults to calendar days and is not, by itself, an ambiguity to flag." This did not cause a failure in this test run, but it is a design fragility worth closing before this skill sees broader use across varied real DPA language.

## Failure Notes

N/A — skill PASSES both scenarios on all criteria, README portability checks, and the auditability gate.
