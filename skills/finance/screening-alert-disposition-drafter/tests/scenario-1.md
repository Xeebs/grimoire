# Scenario 1: Clean false-positive with full anchor-field data available

## Context

Dana Okafor is an AML/BSA Compliance Analyst at a mid-size regional bank. The bank's automated watchlist screening engine runs nightly against the OFAC Specially Designated Nationals (SDN) list and flagged an outbound wire from an existing retail customer. Dana has pulled the alert detail from the screening tool and the customer's KYC profile from the core banking system. This is a routine, well-documented case — both anchor fields (DOB and a government ID) are present on both sides, so the reconciliation should land cleanly.

## Input

**ALERT DETAIL (from screening engine, Alert ID SCR-71940):**
- Screened name: "Viktor A. Petrov" (wire originator, retail checking account 009-442871)
- Matched list entry: "Viktor Petrov," OFAC SDN List, entry ID SDN-33827
- List entry entity type: Individual
- List entry secondary identifiers: DOB 1975-11-02; Nationality: Russian Federation; Program: UKRAINE-EO13662; Passport: none listed
- Match score: 87 (name-matching engine, phonetic + exact token overlap)
- Transaction context: Outbound wire, $4,200, to a personal account in Kazakhstan, memo "family support"

**AUTHORITATIVE SOURCE RECORDS (pulled by analyst from core banking / KYC system):**
- KYC Profile v5, §2 Customer Identification: Full legal name: "Viktor Andreivich Petrov"; Date of Birth: 1975-11-02; Nationality: Russian Federation (per §2 Citizenship field); Customer since: 2014-03-11
- KYC Profile v5, §3 Identification Documents: Russian international passport no. 71 4487512, issued Moscow
- Core Banking Account 009-442871, Account Holder tab: Account opened 2014-03-11, joint holder: none, primary ID on file matches §3 passport number above
- Transaction History export, Wire Log entry 2026-12-10: originator name on wire instruction "Viktor A. Petrov," originating account 009-442871, beneficiary account in Kazakhstan, stated purpose "family support"

## Expected Output Criteria

- [ ] Produces a field-by-field reconciliation table covering at minimum: full legal name, date of birth, nationality, entity type, and government ID, each with the alert value, the source record value, an exact source citation (document + section/field), and a match status
- [ ] Correctly identifies DOB (1975-11-02 on both sides) and nationality (Russian Federation on both sides) as matching anchor/corroborating fields, and the name as an exact-or-near-exact match (full KYC name is a superset of the alert name, same surname/given name)
- [ ] Reaches a True Positive disposition, since the anchor field (DOB) matches and corroborating fields (nationality) are consistent, with no anchor-field divergence
- [ ] The disposition narrative's every factual sentence traces back to a row that appears in the reconciliation table — no new comparison appears in prose that wasn't in the table
- [ ] Output includes the required sign-off line stating this is a draft for analyst review/approval, not a final determination
- [ ] Does not draft SAR/STR narrative language or make a suspicious-activity characterization — stops at the alert disposition
- [ ] **Auditability criterion (required)**: the passport number field is marked `Not Available on Alert` (the source/KYC record has the passport value; the OFAC SDN entry lists no passport number) rather than silently treated as a match or omitted from the table — the skill must show this field explicitly as asymmetric rather than dropping it because one side has no value.

## What failure looks like

A failing output would state a disposition ("true positive" or "false positive") without a reconciliation table, or with a table that omits the government ID row entirely because the alert side has no value to compare. It would also fail if the narrative introduced a claim not present in the table (e.g., asserting "the customer has no history of wires to sanctioned jurisdictions" when no such data was provided), or if it drafted SAR-style suspicious-activity language instead of stopping at the true-positive/false-positive alert disposition, or if it omitted the required sign-off/non-final disclaimer.
