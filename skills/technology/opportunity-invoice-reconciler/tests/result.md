# Test Result

**Verdict**: FAIL
**Date**: 2026-12-13

## Scenario 1: Vantage Cloud Software — November 2026 Close, Ramp/Discount/Credit Reconciliation
- [✓] All four Salesforce opportunities appear in the Section II table (Step 6 requires every SFDC record to appear; Section II template covers matched, unmatched, and inferred)
- [✓] Acme Robotics Period 1 reconciles cleanly ($90,000 = $90,000); Step 4 says to report clean periods without assigning a cause
- [✓] Lumen Analytics Year 1 flagged at +$18,000 as "Discount not applied"; Step 5 covers invoiced amount equal to list price, and the README example cites "Contract Section 3.2" in the Source column. Skill reports the variance without declaring either figure correct
- [✓] Brightline Foods reconciled as "Credit memo": Net Invoiced $55,000 vs $60,000 contracted, variance −$5,000; Step 5 requires the CM-118 stated reason to be stated
- [✓] INV-30299 (blank Contract ID, blank period, $75,000) flagged under Step 1 (missing field), Step 2 (inferred join, no Contract ID agreement), and Step 3 (ramp/invoice alignment unclear). Tallied under "Unresolved / ramp-timing unclear" per Step 3/Step 5. Not assigned to Year 1 or Year 2
- [✓] INV-30310 (Falcon Freight Corp - EMEA, C-9981) flagged as unmatched billing record with the Step 2 wording. Not merged with C-5634; amount ($28,000) is not proximate to either Falcon period, so the inferred-join path does not apply
- [✓] Section III has separate rows per cause (Discount not applied, Credit memo, Unresolved / ramp-timing unclear). Step 3, Step 5, and the Section III instruction now state that unquantifiable periods show "not computable," not $0
- [✓] Source citation is now a mandatory Source column in the Section II template, and the Auditability block extends citation to contract clause references in discount/ramp terms
- [✓] Section IV consolidates all flags, and the AI-assisted / no-ASC-606 disclosure is in the output template

## Scenario 2: Northwind Data Systems — Q4 FY2026 Close, Duplicate Billing and Unrecorded Amendment
- [✓] All four Salesforce opportunities appear in Section II
- [✓] Helix Manufacturing Year 1 reconciles at $150,000 = $150,000 ($20,000 implementation + $130,000 recurring). Step 3 now explicitly states that a bundled one-time fee inside a ramp step is part of that period's Contracted Period Value, with no split and no anomaly flag. Verified in SKILL.md and README prompt
- [✓] Caldwell Logistics flagged as "Duplicate / overbilled" (INV-44501 + INV-44502 = $360,000 Net Invoiced vs $180,000 contracted, +$180,000). The Step 2 carve-out ("identical Account, Contract ID, and invoice period ... not a match ambiguity") is present in SKILL.md and the README prompt, and Step 5 routes it correctly
- [✓] Riso Biotech flagged `[NEEDS REVIEW: currency mismatch ...]`; no FX rate applied; blank Contract ID on INV-44510 flagged separately under Step 1 and as an inferred join under Step 2. The practitioner-confirmed mapping is handled by the Step 2 explicit-mapping clause
- [✗] Park Avenue Consulting INV-44521 ($45,000 "Amendment — Q3 seat expansion") is not reliably classified as "Unrecorded contract change." The Step 2 ambiguity rule, as now worded, applies to "candidates that differ from each other in period, amount, or Contract ID." INV-44520 ($100,000) and INV-44521 ($45,000) share Account, Contract ID, and period, and differ in amount. Read literally, Step 2 makes them an "open ambiguity" (and the first Step 2 sentence, "Two candidate billing records for one opportunity ... are reported as an open ambiguity", also covers them). Step 4 separately says Net Invoiced Value is the sum of all invoice lines for the period, and Step 5 says the amendment line matches "unrecorded contract change." Those rules point in different directions for this pair. The planted gap is flagged, but the cause the criterion requires is not assigned with certainty. The fix is in Failure Notes item 1
- [✓] Duplicate, FX, and unrecorded-change findings are attributed to separate causes in the rules. The Caldwell/Park Avenue distinction is clear in Step 5 and the Caldwell carve-out (the carve-out is limited to identical amounts, so it does not swallow Park Avenue)
- [✗] Section III separate rows for Duplicate / overbilled, Currency/FX, and Unrecorded contract change: the first and second rows are supported by the rules. The Unrecorded contract change row depends on the Park Avenue classification above and is not reliably produced
- [✓] Source citation is now a mandatory Source column in the Section II template, populated per Auditability (e.g., `[Source: NetSuite Export, Invoice INV-44502]`)
- [✓] Section IV consolidates the duplicate pair, FX gap, missing Contract ID, and unrecorded amendment. Disclosure present

## README Portability
- [✓] Self-contained without Claude Code: the prompt template, inputs block, flagging rules, Source-column rule, and output template are all inline, with no skill-file dependencies
- [✓] Placeholders clearly marked: {PERIOD}, {JOIN_KEY, default: Account + Contract ID}, and the paste blocks for the SFDC export, billing export, and additional context are in braces with descriptions
- [✓] Example output is representative: the Falcon Freight Corp row now shows Match Status "**Inferred** (account name + amount proximity only; Invoice INV-30299 has no Contract ID, so no Contract ID agreement exists)" with Cause "Unresolved / ramp-timing unclear" and "not computable" variance. The Section IV excerpt carries the `[NEEDS REVIEW: inferred join ...]` flag. Fix confirmed. Minor nit: the Lumen example row labels the period "Year 1 (Jan–Dec 2026)", but the contract's Year 1 runs 2026-01-15 to 2027-01-14 per the scenario input. Not a blocker, but the example should use the source dates

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it: missing Contract ID and period on INV-30299, unmatched EMEA invoice, missing FX rate and Contract ID on INV-44510, and the unrecorded $45,000 amendment are all flagged with NEEDS REVIEW formats. Caveat: the Park Avenue flag may be routed to the Step 2 "open ambiguity" wording instead of the Unrecorded contract change wording (see Failure Notes item 1). It is still flagged, not silently resolved, but the cause classification is unreliable
- [✓] Cites specific source sections where the input has citable structure: the Source column is mandatory and covers export rows, invoice IDs, and contract clause references (e.g., "Contract Section 3.2")

---

## Failure Notes

Root causes, in priority order. Item 1 is required for PASS. Items 2 and 3 are required for a clean PASS.

1. **Step 2 ambiguity rule conflicts with the Step 4 sum rule and the Step 5 unrecorded-change rule (blocks Scenario 2 Park Avenue and Section III criteria).** Multiple billing records for one Contract ID and one period are normal in this skill's model: Step 4 sums all invoice lines and credit memos for a period, and Caldwell (two invoices, one charge each) and Park Avenue (a base invoice plus an amendment invoice) both depend on that. But Step 2 says "Two candidate billing records for one opportunity, or vice versa, are reported as an open ambiguity," and its carve-out only covers identical amounts. The "differ ... in ... amount" clause then matches Park Avenue's $100,000 base invoice and $45,000 amendment invoice, so a literal executor reports an open match ambiguity and never attributes the $45,000 to "Unrecorded contract change." Fix in `SKILL.md` Step 2 and the matching README prompt step 2: (a) state that multiple billing records sharing the same Account and Contract ID and overlapping the same period are all candidate components of that period and are summed under Step 4, not treated as match candidates; (b) reserve "open ambiguity" for cases where billing records cannot be attributed to a single Contract ID or period at all (for example, a record whose Contract ID is blank or belongs to a different opportunity); (c) add: "an invoice line whose description references an amendment, expansion, or true-up and has no matching Salesforce record is classified under Step 5 Unrecorded contract change, regardless of how many other invoices share the period." Re-check that the Caldwell carve-out still reads consistently after this change.

2. **Cause precedence is undefined where a flagged period also fits a generic category (nit that could block a clean PASS).** Step 5 says "If more than one plausibly applies, or none cleanly applies, use the last option" (generic "Unresolved"). Step 3 and Step 5 say a ramp-alignment-flagged period is always "Unresolved / ramp-timing unclear." Falcon INV-30299 is both ramp-alignment-flagged and inferred, so the two rules point at different rows. Add one sentence to Step 5 giving "Unresolved / ramp-timing unclear" precedence over the generic "Unresolved" when the Step 3 ramp flag fired.

3. **README example period label is inconsistent with the source dates.** The Lumen example row says "Year 1 (Jan–Dec 2026)", but the Scenario 1 input gives Year 1 as 2026-01-15 to 2027-01-14. Use the source dates, or remove the label, so the portable example does not teach the wrong period boundaries.

4. **Nit (does not block PASS).** README "Time saved" is labeled "practitioner estimate," but no practitioner source is cited. Either cite the source or relabel it as the skill designer's own estimate, so the label does not imply provenance that does not exist.

5. **Verified fixes from attempt 1 (for the record).** Items 1 to 5 of attempt 1 are genuinely present in the current files: the Falcon example is labeled Inferred with the NEEDS REVIEW flag; the Step 2 identical-key carve-out exists (the residual problem is item 1 above); Step 3/Step 5/Section III now define the "not computable" rule and the Unresolved / ramp-timing unclear row; the Source column is mandatory and covers contract clauses; the one-time-fee rule is in Step 3; the time-saved estimate is labeled.

---

## Test attempt 3 (2026-12-14)

Independently re-executed SKILL.md's six steps against both scenario inputs by hand (not relying on the designer's change log) to verify the attempt-2 Step 2/4/5 conflict is actually resolved and that no new defect was introduced by the rewrite.

### Scenario 1: Vantage Cloud Software
- [✓] All four opportunities (Acme Robotics, Lumen Analytics, Brightline Foods, Falcon Freight Corp) appear in Section II
- [✓] Acme Robotics Period 1 reconciles cleanly at $90,000 = $90,000, no cause assigned
- [✓] Lumen Analytics Year 1 flagged +$18,000, cause "Discount not applied / applied incorrectly" (invoiced $120,000 = list price vs. contracted $102,000 after the stated 15% Section 3.2 discount); no assertion of which figure is "correct"
- [✓] Brightline Foods: Net Invoiced $55,000 ($60,000 − $5,000 CM-118) vs. contracted $60,000, variance −$5,000, cause "Credit memo," reason "SLA uptime credit per Q3 incident ticket #4471" stated
- [✓] INV-30299 (blank Contract ID, blank period, $75,000, doesn't match Falcon Year 1 $70,000 or Year 2 $95,000): Step 1 flags the missing fields, Step 2 marks it an inferred join (account name match, no Contract ID agreement), Step 3 fires the ramp/invoice-alignment-unclear flag, and the Step 5 precedence clause routes it to "Unresolved / ramp-timing unclear" rather than the generic catch-all or either ramp period. Variance shown as "not computable," never $0 or a guessed attribution
- [✓] INV-30310 (Falcon Freight Corp - EMEA, C-9981, $28,000) flagged as an unmatched billing record; not merged with C-5634 — different Contract ID, different account string, no practitioner-stated mapping, and the amount isn't close enough to either Falcon period to tempt an amount-proximity inference
- [✓] Section III carries separate rows for "Discount not applied" (+$18,000), "Credit memo" (−$5,000), and "Unresolved / ramp-timing unclear" (not computable) — no netting
- [✓] Every Section II figure carries a Source cite, including the Lumen discount's contract-clause cite (Section 3.2)
- [✓] Section IV consolidates every flag by name and the AI-assisted/no-ASC-606 disclosure is present

Scenario 1: 9/9 criteria pass.

### Scenario 2: Northwind Data Systems
- [✓] All four opportunities (Helix Manufacturing, Caldwell Logistics, Riso Biotech, Park Avenue Consulting) appear in Section II
- [✓] Helix Manufacturing Year 1 reconciles at $150,000 = $150,000 ($20,000 one-time implementation + $130,000 recurring treated as one bundled Contracted Period Value per the Step 3 carve-out) — no split, no anomaly flag
- [✓] Caldwell Logistics: INV-44501 and INV-44502 share Account + Contract ID + period and are identical charges ($180,000 each) — Step 2's rewritten text no longer treats this pair as a match ambiguity, Step 4 sums them to $360,000 Net Invoiced against $180,000 contracted, and Step 5's first branch ("excess comes from a record duplicating another's Account/Contract ID/period/charge exactly") routes it to "Duplicate / overbilled," +$180,000, naming both invoice IDs
- [✓] **Park Avenue Consulting — the specific defect from attempt 2 — now resolves correctly.** INV-44520 ($100,000, matches Year 1 exactly) and INV-44521 ($45,000, "Amendment — Q3 seat expansion") share Account + Contract ID + period but differ in amount. Under the rewritten Step 2, this is no longer "two candidates that differ in amount" routed to open ambiguity (that sentence is gone from the file); it's ordinary multi-line billing, summed at Step 4 to $145,000 Net Invoiced vs. $100,000 contracted (+$45,000). At Step 5, the excess does NOT match the "duplicate" branch (amounts differ), so it falls to the second branch — line-item description references an amendment with no matching Salesforce record — giving "Unrecorded contract change," flagged `[NEEDS REVIEW: invoiced amount includes "Amendment — Q3 seat expansion" ($45,000) with no corresponding Salesforce record for C-7820 ...]` rather than assumed to be a legitimate upsell or a billing error
- [✓] Riso Biotech: INV-44510 (€76,500, blank Contract ID) vs. contracted $80,000 USD. The practitioner-confirmed account mapping (Riso Biotech GmbH = Riso Biotech) is honored for account identity, but the missing Contract ID still blocks a confirmed match, so it's flagged as a secondary gap (inferred join / missing Contract ID) separate from the currency issue. No FX rate is applied; `[NEEDS REVIEW: currency mismatch ...]` is raised and the variance is shown "not computable," not forced into a USD figure
- [✓] Caldwell (duplicate) and Park Avenue (unrecorded change) are attributed to two distinct causes, not lumped into one "overbilled" bucket — confirmed by the two separate Step 5 branches above
- [✓] Section III carries separate rows for "Duplicate / overbilled" (+$180,000), "Currency/FX" (not computable), and "Unrecorded contract change" (+$45,000) — each with its own total, none netted
- [✓] Every figure cites its source record (e.g., `[Source: NetSuite Export, Invoice INV-44502]`, `[Source: NetSuite Export, Invoice INV-44521]`)
- [✓] Section IV consolidates the Caldwell duplicate pair, the Riso FX gap, the Riso missing-Contract-ID gap, and the Park Avenue unrecorded amendment into one Open Items list; disclosure present

Scenario 2: 9/9 criteria pass.

### Defects found
None. The rewritten Step 2 paragraph in SKILL.md (and the matching README prompt step 2) fully removes the old "two candidates that differ in ... amount" sentence that caused attempt 2's failure — it isn't left in place alongside the new carve-out language, which would have reintroduced the same contradiction; it's gone. The two scenario cases that exercise this exact seam (Caldwell's identical-amount duplicate and Park Avenue's differing-amount amendment) both resolve to the single correct cause via the two explicit Step 5 branches, with no remaining path back to "open ambiguity" for either. The Step 5 cause-precedence fix (ramp-alignment flag beats the generic "Unresolved") and the README period-label and time-saved-estimate fixes from attempt 2's punch list were also independently re-verified in the actual file content, not just taken on the designer's say-so.

### README Portability
- [✓] Self-contained without Claude Code — prompt template, input placeholders, flagging rules, and output template are all inline
- [✓] Placeholders clearly marked ({PERIOD}, {JOIN_KEY}, paste blocks)
- [✓] Example output is representative and internally consistent — the Lumen period label now matches the scenario's source dates (2026-01-15 to 2027-01-14)

### Auditability
- [✓] Flags the planted gaps/ambiguities explicitly (Falcon's unaligned invoice, the EMEA unmatched invoice, Riso's currency/Contract ID gaps, Park Avenue's unrecorded amendment) rather than silently resolving any of them — including the Park Avenue case, which attempt 2 found was not reliably reaching a named cause
- [✓] Cites specific source sections (export row/invoice ID, plus contract clause numbers where the input has them, e.g. "Contract Section 3.2")

**Test attempt 3 (2026-12-14): PASS**
