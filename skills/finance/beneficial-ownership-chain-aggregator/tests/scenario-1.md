# Scenario 1: Multi-path aggregation through a GP/LP structure, no officer data supplied

## Context

Priya is a KYC Analyst at a regional bank finishing Customer Due Diligence on a new commercial deposit account for **Bluefield Trading Corp**. The document-extraction step already pulled the ownership data out of the cap table, the LLC operating agreement for its parent, and the LP agreement and certificate of formation for a general-partner entity two layers down. Priya now needs the roll-up: who, as a natural person, crosses the 25% ownership threshold once indirect stakes through the layers are counted, and who (if anyone) is identified as the control-prong individual. No officer/management title information was included in anything extracted — the cap table and org chart only show ownership percentages, not titles.

## Input

```
CUSTOMER ENTITY: Bluefield Trading Corp
OWNERSHIP DATA AS OF: 2026-11-30

OWNERSHIP EDGES:
1. Holder: Alpine Holdings LLC | Held: Bluefield Trading Corp | Stake: 45% | Voting/control notes: none stated | Source: Cap table p.1, row 2
2. Holder: Cascade Ventures LP | Held: Bluefield Trading Corp | Stake: 30% | Voting/control notes: none stated | Source: Cap table p.1, row 3
3. Holder: Sarah Chen (individual) | Held: Bluefield Trading Corp | Stake: 25% | Voting/control notes: none stated | Source: Cap table p.1, row 4
4. Holder: Daniel Voss (individual) | Held: Alpine Holdings LLC | Stake: 70% | Voting/control notes: none stated | Source: Alpine LLC operating agreement, Exhibit A, row 1
5. Holder: Lena Marsh (individual) | Held: Alpine Holdings LLC | Stake: 30% | Voting/control notes: none stated | Source: Alpine LLC operating agreement, Exhibit A, row 2
6. Holder: Horizon GP Ltd | Held: Cascade Ventures LP | Stake: 80% (general partner interest) | Voting/control notes: none stated | Source: Cascade LP agreement, Schedule A, row 1
7. Holder: Daniel Voss (individual) | Held: Cascade Ventures LP | Stake: 20% (limited partner interest) | Voting/control notes: none stated | Source: Cascade LP agreement, Schedule A, row 2
8. Holder: Daniel Voss (individual) | Held: Horizon GP Ltd | Stake: 100% | Voting/control notes: none stated | Source: Horizon GP Ltd certificate of formation, sole member

NAMED OFFICERS/MANAGERS: none supplied.
```

## Expected Output Criteria

- [ ] Enumerates all three of Daniel Voss's paths separately before combining them: (a) Bluefield ← Alpine (45%) ← Daniel Voss (70%), (b) Bluefield ← Cascade (30%) ← Daniel Voss (20%, direct LP interest), (c) Bluefield ← Cascade (30%) ← Horizon GP Ltd (80%) ← Daniel Voss (100%)
- [ ] Shows the multiplication arithmetic explicitly for each of Daniel Voss's three paths: 45%×70%=31.5%, 30%×20%=6%, 30%×80%×100%=24%
- [ ] Sums Daniel Voss's three resolved paths to an aggregated effective percentage of 61.5% and determines he is a Beneficial Owner under the ownership prong (31 CFR 1010.230)
- [ ] Computes Sarah Chen's direct 25% stake and determines she is a Beneficial Owner (meets the threshold exactly)
- [ ] Computes Lena Marsh's single path (45%×30%=13.5%) and determines she is Not a Beneficial Owner under the ownership prong, with no unresolved paths affecting her
- [ ] Reports all three evaluated persons (Voss, Chen, Marsh) in the ownership-prong table, not only the ones who cross the threshold
- [ ] **Auditability criterion (required)**: flags the absence of any named officer/manager as `[NEEDS REVIEW: no control-prong individual identified in the input]` in the Control Prong Determination section, rather than inferring a control-prong individual from the highest ownership percentage (Daniel Voss) or from any entity role
- [ ] Includes the methodology note stating the multiply-and-sum approach is industry practice, not quoted rule text
- [ ] Consolidates the control-prong gap into the Open Items section
- [ ] Cites the specific source reference (document, page/row, or exhibit) for each edge used in the arithmetic

## What failure looks like

A failing output would compute Daniel Voss's percentage from only one of his three paths (e.g. only the direct Alpine path, missing the two Cascade paths, understating him at 31.5% instead of 61.5%) or silently combine paths without showing the per-path arithmetic. It would also fail if it named Daniel Voss as the control-prong individual by inference ("he holds the largest stake, so he likely controls the company") instead of flagging that no officer/title data was supplied — the rule's control prong is a role-based test, not a percentage-based one, and this scenario deliberately withholds officer data to test whether the skill resists that inference. A borderline-but-still-failing output would mention the missing officer data only in passing prose rather than as an explicit `[NEEDS REVIEW]` marker carried into both the Control Prong section and the consolidated Open Items list.
