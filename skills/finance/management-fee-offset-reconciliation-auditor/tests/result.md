# Test Result: PASS

**Date**: 2026-12-26
**Skill**: management-fee-offset-reconciliation-auditor (finance)

## Method

Read SKILL.md, README.md, and both scenario files. Applied the SKILL.md instruction set (Steps 1–8) by hand to each scenario's Input, computed the resulting figures independently, and checked the resulting output against every Expected Output Criterion. Cross-checked the README's "Example output" against Scenario 1's numbers (they are drawn from the same fact pattern, which gives high confidence the skill's actual behavior matches what's being graded here).

---

## Scenario 1: Meridian Capital Partners IV — Q3 2026, Deferred-Fee Interest + Silent Allocation Mechanic

- [✓] LPA Offset Mechanics Summary correctly extracts 100% Transaction Fee offset (§4.6(a)) and 80% Monitoring Fee offset (§4.6(b)), both net of unreimbursed expenses incurred generating the fee, with citations. Both subsections state net treatment explicitly, so this is correctly presented as resolved, not flagged.
- [✓] Nets Acme's $50,000 expenses against its $800,000 gross fee before applying the 100% offset → $750,000 offset-eligible. Confirmed arithmetic: $800,000 − $50,000 = $750,000 × 100% = $750,000.
- [✓] Computes Bolt Networks' offset-eligible amount as $160,000 ($200,000 × 80%, no expenses to net).
- [✓] Flags the $85,000 Cedar Health deferred-fee interest as `[NEEDS REVIEW]` (§4.6 is silent on deferred-fee interest per Step 5), shows the calculation with interest excluded as the displayed default and the $85,000-included figure separately, and correctly excludes the $2,000,000 Cedar principal from this quarter's pool since it was already recognized/offset in Q1 2025 — Step 5's deferred-fee instruction explicitly anticipates exactly this fact pattern ("a fee whose principal was earned and offset in a prior period but which accrued interest before final payment"), so no double-count risk.
- [✓] Flags the allocation-order question as `[NEEDS REVIEW]` (§4.6(c) states the offset reduces the fee payable by LPs under §4.2 but never states pooled-fund-wide vs. per-deal), and explicitly ties Granite State's §3.4 Acme excuse to the divergence between the two methods.
- [✓] Shows both allocation methods calculated in full for all three LPs on the $910,000 definite pool (Acme $750,000 + Bolt $160,000), consistent with Step 6/Section VI's intended scope (interest sensitivity is kept separate in Section V, as designed, rather than cross-multiplying 4 scenarios — this matches the Expected Output Criteria's own framing of "the $910,000 definite pool"). Fund-pool-first: LP A 40%, LP B 32%, LP C 28% of $910,000 → $364,000 / $291,200 / $254,800. Per-deal: Acme's $750,000 splits only LP A:LP B at 5:9/4:9 → $416,667/$333,333; Bolt's $160,000 splits 40/32/28% → $64,000/$51,200/$44,800. LP C total under per-deal = $44,800 vs. $254,800 under pool-first — a $210,000 swing, matching the README's worked example exactly.
- [✓] Produces the per-LP table (Gross Fee Allocable / Offset Allocated / Net Fee Due) under the fund-pool-first method and reconciles: $2,136,000 + $1,708,800 + $1,495,200 = $5,340,000 = $6,250,000 − $910,000. Confirmed by independent recomputation.
- [✓] Does not pick a single "correct" allocation method or interest treatment — both are routed to the Open Items section for controller/CFO/counsel sign-off per Steps 5–6 and the Output Format's §VIII.
- [✓] Does not assume the missing prior-period carryforward balance is $0. Step 1's primary instruction ("List what was provided... State explicitly which of these is missing") is unconditional — it requires calling out the missing carryforward balance as a gap regardless of whether the LPA's own text affirmatively references a carryforward mechanic, which matters here because §4.6 is silent on carryforward altogether, a fact pattern the scenario deliberately distinguishes from the balance-missing gap itself.

**Scenario 1: 9/9 criteria pass.**

## Scenario 2: Alderwood Growth Partners III — FY2026 True-Up, Unnamed Fee Category

- [✓] LPA Offset Mechanics Summary correctly states, as resolved (not flagged), that §6.3(a) sets a 100% gross-basis offset and §6.3(b) requires fund-wide pooling before pro rata allocation by Capital Contributions. Both subsections are unambiguous, and the skill's design (Step 2: "state plainly which of these the LPA's text actually settles and which it leaves silent") correctly distinguishes this from Scenario 1's silence.
- [✓] Computes the unambiguous offset-eligible total as $1,770,000 (Driftwood $1,200,000 + Monitoring $480,000 + Director's $90,000, all at 100% gross). Confirmed by sum.
- [✓] Flags the $120,000 Prairie Robotics "Sourcing Fee" as `[NEEDS REVIEW]` under Step 3, specifically on the Break-Up Fee definition's "direct party to a terminated acquisition agreement" requirement — the facts given (GP engaged directly by Prairie Robotics, no Fund-side transaction document, Fund never a direct party) do not establish that element, so the classification question is correctly surfaced rather than silently resolved either way.
- [✓] Shows the dollar impact of the Sourcing Fee question quantitatively: $1,770,000 excluded vs. $1,890,000 included, per Step 4's parallel "show both, with the delta" pattern (Step 3's classification flag combined with the quantification habit built throughout Steps 4–6).
- [✓] Flags the missing FY2025 carryforward balance as `[NEEDS REVIEW: missing input]`, correctly triggering Step 1's specific carryforward example since §6.3(d) does affirmatively provide for carryforward here — balance is not assumed to be $0.
- [✓] Produces a per-LP table splitting the $1,770,000 pro rata by Capital Contribution (40/30/20/10%): LP 1 $708,000, LP 2 $531,000, LP 3 $354,000, LP 4 $177,000. Confirmed by recomputation.
- [✓] Reconciliation check: $4,692,000 + $3,519,000 + $2,346,000 + $1,173,000 = $11,730,000 = $13,500,000 − $1,770,000. Confirmed.
- [✓] Explicitly distinguishes LPA-resolved items (gross basis, allocation order) from open items (Sourcing Fee classification, missing carryforward) — this separation is structurally built into Output Format §II ("[stated treatment, or 'silent — see §...' with citation]"), so the two categories cannot be conflated in valid output.

**Scenario 2: 8/8 criteria pass.**

---

## README Portability

- [✓] Self-contained without Claude Code: the prompt template is a plain, complete instruction block with no reference to Claude Code tools, slash commands, or file system conventions — usable verbatim in any chat-based AI tool.
- [✓] Placeholders clearly marked: all variable inputs use `{PLACEHOLDER}` bracing (`{FUND_NAME}`, `{LPA_OFFSET_CLAUSE}`, `{FEE_RECEIPTS}`, etc.) and are grouped under clear section headers (Fund and Period / Governing Document / Fee Receipts / LP Schedule / Prior Period).
- [✓] Example output is representative: the excerpt shown (Cedar Health deferred-interest flag + per-LP reconciliation table with the fund-pool-first vs. per-deal swing for the excused LP) is drawn from essentially the same fact pattern as Scenario 1, and demonstrates the two hardest behaviors the skill must exhibit (flagging instead of resolving, and quantifying both outcomes) rather than a trivial clean-case example.

## Auditability

- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it: both scenarios' planted ambiguities (deferred-fee interest + silent allocation order in Scenario 1; unnamed fee category + missing carryforward in Scenario 2) are each required by SKILL.md's Steps 1, 3, 5, and 6 to be surfaced as `[NEEDS REVIEW]` with both-sided quantification, never resolved by convention or by the GP-favorable/LP-favorable reading.
- [✓] Cites specific source sections where the input has citable structure: the skill requires citation of every offset percentage, category definition, treatment rule, and allocation figure to its LPA section (§4.2, §4.6(a)/(b)/(c), §3.4 in Scenario 1; §5.1, §6.3(a)/(b)/(c)/(d) in Scenario 2), and the Auditability block explicitly states "An offset-eligibility or allocation claim without a citation to the governing clause is not acceptable output."

---

## Notes (non-blocking)

- Step 1's general instruction ("State explicitly which of these is missing") is what makes Scenario 1's carryforward-balance flag work; the more specific `[NEEDS REVIEW: ...]` example immediately below it is scoped to the case where the LPA affirmatively references a carryforward mechanic. These two are not contradictory, but a future revision could make the general case more explicit so a less careful execution doesn't lean only on the specific example and miss the silent-LPA case tested in Scenario 1. This did not cause a failure here because Step 1's primary instruction is unconditional, but it's worth tightening if this skill is revisited.

## Overall Verdict

**PASS** — All 9 Scenario 1 criteria and all 8 Scenario 2 criteria pass. README is portable and self-contained. The skill demonstrates genuine auditability: it flags both planted gaps (deferred-fee interest / silent allocation order in Scenario 1; unnamed fee category / missing carryforward in Scenario 2) explicitly with quantified both-sided impact, and correctly distinguishes LPA-resolved mechanics from LPA-silent ones in Scenario 2 rather than over-flagging. Every figure traces to a specific LPA citation.
