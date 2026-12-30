# Test Result

**Verdict**: PASS
**Date**: 2026-12-30

## Scenario 1: Meridian Apparel Group — November 2026 Borrowing Base Certificate

- [✓] Section 1 correctly extracts and cites the 90-day/invoice-date aging cutoff (§1.1(a)), 50% Cross-Aging Test (§1.1(e)), 20% Concentration Limit (§1.1(f)), foreign exclusion (§1.1(c)), disputed/contra exclusion (§1.1(d)), 85% advance rate, and Dilution Reserve formula (confirms no reserve in effect, 3.1% < 5%)
- [✓] Flags `[NEEDS REVIEW: undefined/ambiguous term — "Affiliate"]` for Brightline Boutiques (INV-20480, $46,000), citing §1.1(b)/(f); carried unresolved, not silently included/excluded
- [✓] **Auditability (required)**: INV-30567 (Caldwell & Sons, $14,200) flagged `[NEEDS REVIEW: missing invoice date]`, carried separately so Gross AR still reconciles to $508,400 (verified: sum of all 14 aging lines = $508,400 exactly)
- [✓] Correctly computes Northfield Stores aging-ineligible invoices ($31,000 Jun-20 invoice = 163 days outstanding + $19,200 Jul-18 invoice = 135 days outstanding) = $50,200, which is 57.05% of Northfield's $88,000 balance — exceeds 50% Cross-Aging Test, so entire $88,000 flagged ineligible under §1.1(e) vs. certificate's $50,200 — `[NEEDS REVIEW: variance]`
- [✓] Recomputes Concentration Limit: eligible pool before concentration = Acme $100,500 + Caldwell $27,500 + Pinnacle $120,000 + Summit Hardware $28,400 = $276,400; 20% limit = $55,280; Pinnacle's $120,000 exceeds it by $64,720 — flagged `[NEEDS REVIEW: variance]` vs. certificate's stated $0. (Note: a fully faithful recompute also finds Acme's $100,500 exceeds the same $55,280 cap — the scenario's criterion names only Pinnacle but does not exclude catching Acme too; a thorough run that flags both still satisfies this criterion's specific claim and is arguably more correct. Flagging this as a scenario-design note, not a skill defect.)
- [✓] Recomputes Summit Hardware Co. (INV-20475, $28,400, 25 days outstanding, no flags) as fully eligible; flags certificate's unsupported "Other Ineligibles (credit hold)" as a variance — no clause authorizes a credit-hold exclusion absent a disclosed dispute/default
- [✓] Section 5 flags Summit Hardware Co. as `[NEEDS REVIEW: unexplained reclassification vs. prior month]` (eligible $26,000 in October → excluded in November with no traceable cause)
- [✓] Vantage Imports ($74,000, foreign) and disputed Acme invoice ($9,800) both confirmed TIE — correctly-handled items are not over-flagged
- [✓] Recomputed Net Availability ($179,928 before unresolved items, vs. certificate's $294,100) is clearly lower, gap traced to Northfield/concentration/Brightline/Caldwell; report states the figure excludes unresolved amounts
- [✓] Overall Status marked as requiring resolution before booking

## Scenario 2: Keystone Fabrication Supply, Inc. — December 2026 Borrowing Base Certificate

- [✓] Section 1 correctly identifies the 60-day/due-date aging anchor (§2.1(a)) and explicitly notes the invoice-date vs. due-date distinction; correctly extracts 40% Cross-Aging Test (§2.1(d)), 25% Concentration Limit (§2.1(e)), foreign exclusion (§2.1(b)), Contra Adjustment mechanic (§2.1(c)), 80% advance rate, and Dilution Reserve formula (excess over 3%, applied post-exclusion)
- [✓] Confirms Delta Bearing Co. fully excluded ($95,000) under Cross-Aging Test — INV-5410 ($62,000, 122 days past due) is 65.3% of Delta's $95,000 balance, exceeds 40% threshold — correctly marked TIE with certificate
- [✓] Confirms Hallwood Industries ($48,000, UK, no LC) excluded as foreign ineligible §2.1(b), marked TIE
- [✓] **Auditability (required)**: INV-5580 (Prairie Steel Supply, $36,500) flagged `[NEEDS REVIEW: missing payable/AP amount — cannot compute Contra Adjustment under §2.1(c)]`; notes the certificate's implicit full-eligible treatment of this invoice is itself unverifiable
- [✓] Recomputes Concentration Limit: eligible pool before concentration = Ironclad $95,000 + Titan $350,000 + Bedrock $21,000 = $466,000; 25% limit = $116,500; Titan's $350,000 exceeds it by $233,500 — flagged `[NEEDS REVIEW: variance]` vs. certificate's stated $0
- [✓] Recomputes Bedrock Conveyor Systems (INV-5500, $21,000, 6 days past due, no flags) as fully eligible; flags certificate's unsupported "Other Ineligibles — no explanation given" as a variance
- [✓] Section 5 flags Bedrock as `[NEEDS REVIEW: unexplained reclassification vs. prior month]` (eligible $19,500 in November → excluded in December with no traceable cause)
- [✓] Identifies the Dilution Reserve miscalculation: certificate's $20,223 = 4.2% × $481,500 (full ratio on unadjusted eligible base); correct formula = (4.2%−3%) × post-exclusion Eligible Receivables ($232,500) = $2,790 — flagged `[NEEDS REVIEW: variance]` with correct inputs shown
- [✓] Recomputed Net Availability ($183,210, resolved only) is substantially lower than certificate's $364,977, with the ~$181,767 gap traceable to the concentration miss, Bedrock correction, dilution reserve correction, and the unresolved Prairie Steel item carried separately
- [✓] Overall Status marked as requiring resolution before booking

## README Portability

- [✓] Self-contained without Claude Code — prompt template works standalone in any chat-based AI tool, no Claude-specific mechanics assumed
- [✓] Placeholders clearly marked — `{PASTE OR ATTACH — ...}` braces used consistently for all four input documents
- [✓] Example output is representative — Section 4 tie-out table and NEEDS REVIEW log excerpt match the structure and tone the full skill produces (variance + invoice ID + citation pattern)

## Auditability

- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it — both scenarios' missing-data points (Caldwell missing invoice date; undefined "Affiliate" term for Brightline; Prairie Steel missing AP/payable amount for Contra Adjustment) are required by SKILL.md Steps 1–2 to be marked `[NEEDS REVIEW: ...]` and carried as unresolved, never defaulted
- [✓] Cites specific source sections where the input has citable structure — every exclusion, advance rate, reserve, and ambiguity ties back to a specific credit agreement section/clause (§1.1(a)–(f), §2.1(a)–(e)) per the Output Format's citation columns and the Auditability block's explicit requirement

## Failure Notes

None — skill passes all criteria on both scenarios. One scenario-design observation (not a skill defect, not scored against the skill): in Scenario 1, a maximally thorough concentration-limit recompute would also find Acme Retail Group's $100,500 eligible balance exceeds the same 20%/$55,280 cap that catches Pinnacle Mercantile — the scenario's expected criterion names only Pinnacle. A skill run that flags both customers still satisfies the written criterion (Pinnacle's $64,720 excess is present either way) and is more correct, not less, so this does not affect the verdict. Worth a note to the skill-designer/researcher only if this scenario file is reused or extended later.
