# Test Result

**Verdict**: PASS
**Date**: 2026-12-30

Full re-run of both scenarios against the revised SKILL.md and README.md (design attempt 2). Each criterion was traced against the skill's explicit instructions and the scenario inputs. No criterion was skipped.

## Scenario 1: Negative outside basis and an unexplained Item L difference in a feeder/blocker structure
- [✓] Classifies Vance and Larkspur as Feeder-into-Master and Oakhurst as Blocker-Fronted, citing the structure description (Step 2 covers this; feeder holds master interest, Oakhurst holds via blocker)
- [✓] Flags Oakhurst's Item L applicability for CPA confirmation rather than reconciling as a direct K-1 (Step 2 blocker-fronted flag; Constraints)
- [✓] Vance outside basis = $8,250,000 + $1,100,000 = $9,350,000, two-term formula, both sources cited (Step 7 formula; 743(b) excluded)
- [✓] $85,000 shown as a separate INSIDE-BASIS ITEM, excluded from $9,350,000, cited to 754/743(b) schedule, with the verbatim `[NEEDS REVIEW: CPA to confirm treatment of Section 743(b) in this outside basis workpaper]` flag (Step 7 template)
- [✓] Does not relabel $85,000 as net of amortization or net remaining balance; input states it is the FY2026 current-period amount and the skill uses only that framing (Step 5 balance-vs-period rule applies only when input is silent)
- [✓] Flags Vance as 743(b) transferee at an inconsistent layer (feeder LP named for a master-level election) with `[NEEDS REVIEW: transferee of record ... inconsistent with the layer ...]` (Step 5 transferee-layer check)
- [✓] Larkspur outside basis = $(1,190,000) + $740,000 = $(450,000), flagged `[NEEDS REVIEW: NEGATIVE OUTSIDE BASIS ...]` citing Sections 705/731/733 with magnitude shown; no "IRS-flagged" language (Step 8)
- [✓] Vance reconciled capital $8,250,000 ties to draft Item L $8,250,000 as TIES, no flag (Step 9)
- [✓] Larkspur $(1,190,000) vs draft $(1,150,000): $40,000 difference beyond $100 tolerance flagged as unexplained, neither figure overwritten, no rounding attribution (Step 9; Auditability)
- [✓] Cantwell Blocker Corp K-1 traced (capital $4,350,000, liability $610,000), no 743(b) on blocker, cited by document name (Step 6 trace; Section 5 output)
- [✓] Flags that the blocker's $4,350,000 capital is not a roll-forward row and that feeder ownership cannot be confirmed to 100% (the input says the blocker holds 100% of the feeder while Vance and Larkspur also appear as feeder LPs, a conflict the skill would surface under Step 1)
- [✓] Flags that no draft Schedule M-2 was provided and the M-2 tie-out was not performed (Step 9; Section 4 "NOT PROVIDED")
- [✓] Capital account and outside basis are kept as distinct terms (Auditability, final bullet)
- [✓] Output follows the six required sections, with all flags consolidated in Section 6 (Output Format)
- [✓] Entire output labeled DRAFT — FOR CPA REVIEW, NOT A FINAL K-1 POSITION (Output Format header; closing statement)

## Scenario 2: Missing blocker K-1 and an omitted per-LP liability line
- [✓] Classifies Dunmore and Castellemare as Feeder-into-Master and Granite State as Blocker-Fronted (Step 2)
- [✓] Dunmore outside basis = $5,320,000 + $480,000 + $0 = $5,800,000, all three terms cited; $0 743(b) rests on the explicit "Elections in Effect: None" statement in Document 3 (Step 5 explicit-no-election rule; Step 7)
- [✓] Dunmore capital $5,320,000 ties to Item L $5,320,000 as TIES, no flag (Step 9)
- [✓] Castellemare capital $2,165,000 ties to Item L $2,165,000 independently of its outside basis gap (Step 9 is capital-only and independent of Step 7)
- [✓] Castellemare liability share flagged as not available (folded into the aggregate $1,340,000 line), outside basis "cannot compute," no proration by ownership or capital (Step 4 explicit prohibition; Step 7 cannot-compute rule; Auditability bullet 2)
- [✓] Granite State blocker K-1 flagged as unavailable, outside basis "cannot be reconciled this period," and the $2,100,000 prior-year figure is not substituted (Step 6 explicit prohibition on prior-period substitution)
- [✓] Castellemare liability gap and Granite State blocker K-1 gap appear as separate Exceptions Worklist items naming the document and LP (Step 6 / Step 4 / Section 6)
- [✓] No fund-level aggregate outside basis total is produced that includes an inferred figure (Constraints, final bullet)
- [✓] Entire output labeled DRAFT — FOR CPA REVIEW, NOT A FINAL K-1 POSITION (Output Format header)

Also exercised beyond the criteria: the skill would flag the "two other LPs omitted" row in the liability schedule as a completeness gap (Step 3/4), and the 6.8% blocker interest versus the unstated feeder ownership for the other LPs (Step 1). Both are correct behavior the scenario did not require.

## README Portability
- [✓] Self-contained without Claude Code: the prompt template is complete, states all steps, the output format, and the CRITICAL rules without referring to SKILL.md or any Claude Code construct
- [✓] Placeholders clearly marked: {FUND NAME}, {STRUCTURE TYPE: ...}, {REPORTING PERIOD}, and the bracketed paste fields in each source-document item are brace-delimited and labeled
- [✓] Example output is representative: the Castellemare excerpt has correct arithmetic ($4,218,006 + $612,400 = $4,830,406) and the Hartwell excerpt demonstrates the blocker-fronted and missing-liability flags. Non-blocking limitation: the example does not show a 743(b) inside-basis line with its NEEDS REVIEW flag or a negative-basis flag, so the two highest-risk behaviors are described in the prompt but not demonstrated in the example.

## Auditability
- [✓] Flags the planted gaps explicitly rather than silently resolving them: the 743(b) transferee layer, the 743(b) balance-vs-period ambiguity, the negative Larkspur basis, the $40,000 Item L difference, the blocker/roll-forward structure gap, the missing M-2, the Castellemare aggregate line, and the Granite State missing blocker K-1 are each named with a `[NEEDS REVIEW: ...]` marker
- [✓] Cites specific source sections where the input has citable structure: every figure is required to carry the document name plus row, column, tab, or table reference (Step 3, Step 4, Step 5; Auditability bullet 1; Example output)

## Failure Notes
Not applicable (PASS). Non-blocking items for the skill-designer to address before or with publication:

1. Wording of the negative-basis flag. SKILL.md Step 8 and README step 8 say a negative figure "indicates either a computation error or unrecognized gain under Section 731(a)(1)." Section 731(a)(1) causes gain to be recognized when distributions exceed basis, so "unrecognized gain" reads backwards in a flag the CPA will read. Suggested fix: "or gain under Section 731(a)(1) that would require recognition if the basis figure is correct; CPA to determine which." This keeps the regulatory basis and the CPA-determination requirement while removing the ambiguity.
2. README example coverage. Add one short excerpt showing a 743(b) inside-basis line with its NEEDS REVIEW flag, so the README example demonstrates the feature the prompt treats as highest-risk.
3. Vendor attribution in the SKILL.md Context block names Carta and Formidium with claims described as vendor-stated and uncorroborated. The attribution is honest, but the file gives no source link for those claims. Either add a citation or drop the names. This does not affect the audit verdict.
