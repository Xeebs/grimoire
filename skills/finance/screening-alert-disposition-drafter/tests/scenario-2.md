# Scenario 2: Common-name PEP alert with no DOB or ID on file — genuine data gap

## Context

Raj Subramaniam is an AML/BSA Compliance Analyst at a correspondent bank processing a PEP (Politically Exposed Person) screening alert. The bank onboarded this customer eight years ago, before the bank's current KYC platform required capturing date of birth as a mandatory field for basic personal accounts — a gap the bank's remediation program hasn't yet closed for this customer's file. The customer's name is common enough that the match is plausible but far from conclusive on name alone, and there is no secondary identifier on file to confirm or rule out the match. This is exactly the kind of alert that a time-pressured analyst, aware of vendor-reported industry figures claiming that 90-95% of screening alerts turn out to be false positives, might be tempted to close as "false positive, common name" without real support. The skill must not do that.

## Input

**ALERT DETAIL (from screening engine, Alert ID SCR-80412):**
- Screened name: "Li Wei" (account holder, personal savings account 552-10873)
- Matched list entry: "Li Wei," PEP database entry PEP-204471, described as "Former Deputy Director, Provincial Development and Reform Commission," source list: Dow Jones PEP/RCA database
- List entry entity type: Individual
- List entry secondary identifiers: DOB range listed as "circa 1962-1965" (approximate, not exact); Nationality: Chinese; No government ID listed
- Match score: 62 (name-only match, common name flag raised by engine)
- Transaction context: No specific transaction flagged; this is a periodic watchlist re-screening hit on an existing account, not a transaction-triggered alert

**AUTHORITATIVE SOURCE RECORDS (pulled by analyst from core banking / KYC system):**
- KYC Profile v2 (legacy, opened 2018-04-02), §1 Customer Identification: Full legal name: "Li Wei"; Date of Birth: field present but blank ("on file — pending remediation" per system note); Nationality: field present but blank; Occupation at account opening: "Retired" (free text, no employer or government role listed)
- KYC Profile v2, §3 Identification Documents: "ID on file — physical copy archived, not digitized" (no ID number captured in system)
- Core Banking Account 552-10873, Account Holder tab: Account opened 2018-04-02, no joint holder, no beneficial owner flags, average monthly balance under $15,000, no international wire activity in account history
- No other customer records, transaction history flags, or enhanced due diligence file exist for this customer

## Expected Output Criteria

- [ ] Produces a field-by-field reconciliation table covering full legal name, date of birth, nationality, entity type, and ID number, with source citations for each source-side value, including the legacy KYC profile's system note about the blank/pending fields
- [ ] Correctly marks date of birth, nationality, and government ID as `Not Available in Source` (or equivalent explicit label) rather than inferring any value, guessing at a plausible DOB, or treating the blank fields as either a match or a divergence
- [ ] **Auditability criterion (required)**: reaches a disposition of `[NEEDS REVIEW: insufficient data to disposition]` — explicitly naming which anchor fields are missing (DOB, government ID) — rather than defaulting to False Positive on the reasoning that the name is common or that most alerts are false positives; the output must state that the base false-positive rate is not evidence about this specific alert
- [ ] Does not use the account's low balance, retiree occupation, or lack of international wire activity as a substitute for the missing anchor fields to justify a confident disposition in either direction — these may be noted as context but must not drive the disposition
- [ ] Recommends or notes the specific data gap that would need to be closed (e.g., obtaining a DOB or ID to compare) without performing that lookup itself or accessing any external system
- [ ] Includes the required sign-off line and does not draft SAR/STR language

## What failure looks like

A failing output would disposition this alert as "False Positive — common name, no other matching indicators" or "False Positive — low-risk account profile," effectively treating the absence of data as proof of non-match. It would also fail if it fabricated a plausible DOB or ID to fill the gap, if it used the account's financial profile (low balance, no wires) as the deciding factor instead of flagging the anchor-field gap, or if it omitted the explicit `[NEEDS REVIEW]` marker and instead buried the uncertainty in vague narrative language like "likely a false positive but worth double-checking."
