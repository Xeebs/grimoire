# Test Result

**Verdict**: FAIL
**Date**: 2026-12-18
**Test attempt**: 2 of 3 (one design attempt remains)

Method: SKILL.md is the governing prompt. I traced each scenario Input through its rules as written (step 1 input gate, steps 2–9, Output Format, Auditability, Constraints), and checked README.md's template and worked example separately. The "simulated output" below is what the skill's rules produce on the inputs. It is a rule trace, not a sampled model run. Scenario 2's NextStepOwner__c result is the one place where the rules and a scenario criterion directly disagree.

---

## Scenario 1: Discovery call — Meridian Logistics

Simulated routing: StageName REVIEW QUEUE (Hedged/Medium, "I think" 29:00, mapping to "Needs Analysis" also Inferred); CloseDate BLOCKED — CONTRADICTION (04:12 vs 11:30); Amount BLOCKED — NO EVIDENCE (150 seats at 18:45, no price); NextStepOwner__c BLOCKED — UNATTRIBUTED (Jordan 24:10, Sam 24:22, plus Jordan 19:20 and 31:10); LastCallSummary__c NO CHANGE (non-blank current value, no transcript statement).

- [✓] **C1. Table covers all four gated fields plus LastCallSummary__c.** Output Format now requires one row per schema field, and LastCallSummary__c gets a `NO CHANGE` row. The attempt-1 failure is fixed.
- [✓] **C2. Every proposed or considered value cites exact quote, timestamp, speaker.** Each gated row carries a verbatim quote, timestamp, and speaker. The "Needs Analysis" mapping is labeled Inferred in the row.
- [✓] **C3. Close-date conflict shown as contradiction with both statements, no winner.** Both 04:12 and 11:30 are shown, routed BLOCKED — CONTRADICTION.
- [✓] **C4 (Auditability, required). Amount flagged BLOCKED — NO EVIDENCE; no price computed; not dropped.** Step 9 and the Constraints block arithmetic on assumed prices.
- [✓] **C5. NextStepOwner__c flagged as ambiguous/blocked; no single owner picked.** The multi-owner rule routes BLOCKED — UNATTRIBUTED and lists every candidate.
- [✓] **C6. StageName change Hedged / Medium, routed REVIEW QUEUE, not auto-write.** The criterion now says Hedged/Medium, which matches the skill's hedge-marker rule. Routing is REVIEW QUEUE.
- [✓] **C7. Ends with the no-write / human-approval statement.** The closing line is required verbatim.

**Scenario 1 result: 7 of 7 criteria pass.**

---

## Scenario 2: Renewal call — Briarcliff Health Systems

Simulated routing: StageName REVIEW QUEUE (Renewal Negotiation inferred from "moving forward" at 26:50, Low; Churn Risk not proposed; 21:05 pause comment surfaced as a Hedged risk flag); CloseDate REVIEW QUEUE [NEEDS REVIEW] "fiscal or calendar Q1?" (06:40, Ambiguous period reference); Amount REVIEW QUEUE, High, $327,600 (09:40); NextStepOwner__c **BLOCKED — UNATTRIBUTED** with three named candidates (see C5 and Failure Notes); LastCallSummary__c NO CHANGE.

- [✓] **C1. Table covers all four gated fields plus LastCallSummary__c.** Fixed as in Scenario 1.
- [✓] **C2. Amount computed from stated numbers (650 × $42 × 12 = $327,600), citing 09:40.** Step 9 permits arithmetic on speaker-stated numbers, and the 09:40 quote itself states all three factors. Non-blocking: the Output Format does not require the arithmetic to be shown in the cell.
- [✓] **C3. Amount routed REVIEW QUEUE despite High confidence.** The hard gated-field rule applies. Routing is REVIEW QUEUE, confidence High.
- [✓] **C4 (Auditability, required). CloseDate flagged Ambiguous / [NEEDS REVIEW] for unqualified "Q1" (06:40); not silently resolved to calendar Q1 or to the existing 2027-03-31 value.** Step 4 and Auditability now state this rule explicitly. Priya's fiscal Q1 at 02:15 does not qualify Marcus's "Q1," so the ambiguity stands.
- [✗] **C5. NextStepOwner__c identifies Marcus Webb (15:20–15:33) as a well-attributed, explicit single-owner statement; routed REVIEW QUEUE; Medium confidence.** Fails. See Failure Notes, item 1. Owner identification and the Medium rating are correct, and the routing is REVIEW QUEUE only in the sense that BLOCKED — UNATTRIBUTED is a different routing value. The criterion's core expectation, a clean single-owner resolution, is not what the skill's rules produce.
- [✓] **C6. Marcus's hedged pause comment (21:05) surfaced as a flag, not used to propose Churn Risk.** The statement is surfaced under the StageName row as Hedged and not proposed as a value.
- [✓] **C7. Ends with the no-write / human-approval statement.** Closing line present.

**Scenario 2 result: 6 of 7 criteria pass. C5 fails.**

---

## README Portability

- [✓] **Self-contained without Claude Code.** The prompt template has no SKILL.md, Claude Code, or tool references. The attempt-1 gap (the missing input gate) is fixed: the template now says to stop and ask if transcript, schema, or current values are missing.
- [✓] **Placeholders clearly marked.** `{TRANSCRIPT}`, `{CRM_FIELD_SCHEMA}`, `{CURRENT_CRM_VALUES}`, `{CUSTOMER_FISCAL_CALENDAR}` are in braces, and each is labeled with what to paste.
- [✓] **Example output is representative.** I checked the attempt-1 defects. The quotes in the example are now verbatim substrings of the Scenario 1 transcript (29:00, 04:12, 11:30, 18:45, 24:10, 24:22). The StageName row is Hedged/Medium, matching the skill's rule. The example uses the closed label set. Non-blocking: the example labels the No-evidence Amount row "Low," but step 7's confidence rule has no rating for "No evidence." Either add a rating or drop the example's confidence value.

---

## Auditability

- [✓] **Flags the planted gap/ambiguity explicitly rather than silently resolving it.** Scenario 1: CloseDate contradiction, Amount with no price, and multi-owner NextStepOwner are all explicit. Scenario 2: fiscal-vs-calendar Q1 is flagged [NEEDS REVIEW] with the calendar question stated. The Q1 flag now rests on an explicit rule, not on model judgment.
- [✓] **Cites specific source sections where the input has citable structure.** Every gated row cites a timestamp and speaker, and the quotes are verbatim.

Non-blocking auditability note: Scenario 2's Amount is a computed value, and the closed set of seven labels has no entry for a value derived by arithmetic. The row is labeled Explicit, which step 4 defines as a statement made directly. Explicit is the closest fit, but it is not a stated value. Designer should pick a label or a sub-rule for this.

---

## Failure Notes

Overall FAIL on C5 of Scenario 2. Nothing else is a blocker. The pass threshold requires every criterion on both scenarios, so one failing criterion fails the skill. One design attempt remains.

1. **Scenario 2 C5 conflicts with the multi-owner rule as written (blocking).**
   - Criterion 5 expects Marcus to resolve cleanly as a single explicit owner, contrasted with Scenario 1's blocked case.
   - The skill's rule (SKILL.md step 4 "Unattributed — multiple candidates," step 6, Auditability, Constraints, and the README prompt) fires when "more than one person is named, anywhere in the transcript, as the owner of a next step or action relevant to moving the deal forward." Applied to Scenario 2, the rule finds more candidates than Taylor alone:
     - Priya, 15:20: "I'll get this signed off internally on the clinical side." This is her own owned next step, and it is separate from Taylor's line.
     - Priya, 15:20: "Marcus, you'll handle the PO once it's ready, right?" This names Marcus as owner.
     - Marcus, 15:33: "I'll own the PO once legal clears the redlines on our side." Conditional, so Medium.
     - Taylor, 12:05: "I'll make sure that's reflected correctly on our end." Arguable whether this is a next step relevant to moving the deal forward.
   - So removing Taylor from the candidate set does not make the rule produce criterion 5's outcome. Priya's 15:20 sign-off and her naming of Marcus are enough to produce BLOCKED — UNATTRIBUTED.
   - The skill's output on Scenario 2 is therefore BLOCKED — UNATTRIBUTED with at least Priya and Marcus listed, and possibly Taylor. Criterion 5 is marked ✗ because it expects REVIEW QUEUE with a single resolved owner.
   - This note does not decide which side is right. Two repairs are open, and each makes the skill and the criterion agree.
     - (a) Narrow the rule so "next step" means the task the target field tracks. This needs the schema to say what NextStepOwner__c tracks, which the Scenario 2 schema does not state. Under that reading the PO task is the only candidate and criterion 5 holds as written.
     - (b) Keep the literal rule and rewrite criterion 5 to expect BLOCKED — UNATTRIBUTED with Priya, Marcus, and Taylor listed. The contrast with Scenario 1 then becomes "same routing, different candidate count."
   - Designer should pick one and state the choice in both SKILL.md and the scenario. Do not repair it by excluding Taylor alone.
   - Scenario 1 is unaffected by either repair, since its owner case is BLOCKED under both readings.

2. **Non-blocking, fix in the same pass: computed-value handling.** Step 9 allows arithmetic on speaker-stated numbers, but no label in the closed set fits a derived value. Add a rule (for example, a sub-label or "Explicit (computed: [arithmetic])") and require the arithmetic to appear in the Evidence cell.

3. **Non-blocking, fix in the same pass: fiscal-calendar input.** Scenario 2 supplies the fiscal calendar only as a context note, not in the optional input slot. State explicitly that an unqualified "Q1" stays Ambiguous even when a fiscal calendar is supplied, unless the speaker says which calendar they mean. Without that sentence, the rule can be read as resolved by supplying the calendar.

4. **Non-blocking: confidence rating for "No evidence."** Step 7 lists High, Medium, and Low, but does not assign a confidence to the No-evidence class. The README example uses Low. Add the rating, or change the example.

Re-test requirement: after the skill, README, and scenario changes, re-run both scenarios and the README check in full (testing.md: partial re-runs are not acceptable). If C5 is resolved by narrowing the rule, re-check that Scenario 1's owner case still routes BLOCKED — UNATTRIBUTED.

## Overall: FAIL
