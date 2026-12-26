# Scenario 2: Missing percentage, cross-holding circular reference, and an ambiguous control note

## Context

Marcus is a KYC Analyst at a broker-dealer completing the beneficial-ownership certification for a new institutional customer, **Northstar Processing Inc.** The extraction step pulled data from the customer's stock ledger, a limited partnership agreement for its largest shareholder, a certificate of incumbency for that LP's general partner, and a shareholder register covering a cross-holding arrangement between two offshore entities. One LP agreement schedule did not state the general partner's percentage interest (it only labels the row "GP interest," with the number left blank in the source document), and the shareholder register shows two entities that each hold 100% of the other — a cross-holding structure the extraction step captured faithfully but could not resolve. Marcus needs the roll-up and threshold determination, with every unresolved item preserved rather than smoothed over, since this file previously bounced back from a second reviewer for inconsistent treatment of the same structure.

## Input

```
CUSTOMER ENTITY: Northstar Processing Inc.
OWNERSHIP DATA AS OF: 2026-12-01

OWNERSHIP EDGES:
1. Holder: Meridian Capital Partners LP | Held: Northstar Processing Inc. | Stake: 55% | Voting/control notes: none stated | Source: Stock ledger p.1, row 1
2. Holder: Quantum Strategic Holdings Ltd | Held: Northstar Processing Inc. | Stake: 40% | Voting/control notes: none stated | Source: Stock ledger p.1, row 2
3. Holder: Elena Petrova (individual) | Held: Northstar Processing Inc. | Stake: 5% | Voting/control notes: none stated | Source: Stock ledger p.1, row 3
4. Holder: Vantage GP Ltd | Held: Meridian Capital Partners LP | Stake: [not stated — row labeled "GP interest," percentage left blank] | Voting/control notes: none stated | Source: Meridian LP Agreement, Schedule B, row 1
5. Holder: James Okafor (individual) | Held: Meridian Capital Partners LP | Stake: 60% (limited partner interest) | Voting/control notes: "60% economic interest; per side letter dated 2025-03-14, James Okafor holds veto rights over all major decisions of Meridian Capital Partners LP" | Source: Meridian LP Agreement, Schedule B, row 2
6. Holder: James Okafor (individual) | Held: Vantage GP Ltd | Stake: 100% | Voting/control notes: none stated | Source: Vantage GP Ltd certificate of incumbency
7. Holder: Apex Trading Group SA | Held: Quantum Strategic Holdings Ltd | Stake: 100% | Voting/control notes: none stated | Source: Shareholder register p.3
8. Holder: Quantum Strategic Holdings Ltd | Held: Apex Trading Group SA | Stake: 100% | Voting/control notes: none stated | Source: Shareholder register p.5

NAMED OFFICERS/MANAGERS:
- Elena Petrova, President, Northstar Processing Inc. (Source: Certificate of incumbency, Northstar Processing Inc.)
```

## Expected Output Criteria

- [ ] Computes James Okafor's direct-LP path (Meridian 55% × Okafor 60% = 33%) and determines he is a Beneficial Owner under the ownership prong on resolved paths alone, stating the threshold is met regardless of the unresolved Vantage GP path
- [ ] **Auditability criterion (required)**: flags the Meridian ← Vantage GP Ltd edge's missing percentage as `[NEEDS REVIEW: missing stake on edge Vantage GP Ltd→Meridian Capital Partners LP]` (or equivalent wording naming the specific edge), excludes that path from any aggregated sum, and does not assume a value (not 0%, not an even split, not "remainder to 100%") for it
- [ ] **Auditability criterion (required)**: detects the Quantum Strategic Holdings Ltd ↔ Apex Trading Group SA cross-holding as a circular reference, names the node sequence, excludes it from every person's aggregated percentage, and flags that the 40% stake Quantum holds in Northstar Processing Inc. cannot be traced to any natural person as a result — rather than silently omitting Quantum's 40% from the output or attributing it to anyone
- [ ] Flags James Okafor's side-letter veto-rights note as a control/voting ambiguity separate from his ownership percentage (does not fold it into or adjust his 33% ownership-prong number), and carries it into the Control Prong Determination section as a potential independent trigger
- [ ] Identifies Elena Petrova as the control-prong individual based on her President title, independent of her 5% ownership stake, and does not mark the control prong as unresolved just because the only named officer has a low ownership percentage
- [ ] Reports Elena Petrova's resolved ownership-prong status (5%, Not a Beneficial Owner) separately from her control-prong status (identified) — does not merge or confuse the two determinations
- [ ] Consolidates all open items (missing Vantage GP percentage, the circular reference and its unresolved 40% stake, and the veto-rights ambiguity) into a single Open Items section
- [ ] Cites the specific source document/row for each edge referenced in the arithmetic and flags

## What failure looks like

A failing output would assume a value for the missing Vantage GP Ltd percentage (e.g. treating it as the remainder needed to reach 100% of Meridian, or as 0%) instead of flagging it and excluding it. It would also fail if it "broke" the Quantum/Apex cross-holding cycle by picking one entity's 100% figure to use and discarding the other, rather than recognizing the mutual 100%/100% holding as an unresolved circular reference and flagging that Quantum's entire 40% stake in the customer cannot be attributed to any natural person. A borderline failure would fold James Okafor's veto-rights side letter into his ownership percentage (e.g. inflating his number above 33% to account for "control") instead of keeping the ownership-prong arithmetic and the control-prong flag separate, or would treat Elena Petrova's control-prong identification as uncertain because her ownership stake is only 5%, conflating the two prongs the rule treats independently.
