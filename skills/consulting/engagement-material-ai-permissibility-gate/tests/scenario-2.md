# Scenario 2: Carve-out financial due-diligence support, pre-AI-era contract, consultant proposes an unapproved tool

## Context

Daniel is an Engagement Manager supporting a financial due-diligence workstream for a private-equity client evaluating the carve-out of a manufacturing division ("TargetCo") from its parent. The engagement's MSA was signed three years ago, before the firm's AI governance policy existed, so it contains confidentiality language but nothing addressing AI tools specifically. Daniel wants to use a transcription/summarization tool he personally likes (not yet on the firm's approved registry) to process a batch of diligence materials ahead of a weekend deadline. His analyst runs the AI-permissibility gate first.

## Input

**1. Contract data clauses (from the TargetCo Carve-Out Advisory Engagement Letter, Confidentiality section, 2023):**

> **Section 5 — Confidentiality.** Each party agrees to hold in confidence all non-public business, financial, and technical information disclosed by the other party in connection with this engagement ("Confidential Information") and shall not disclose such information to any third party without the disclosing party's prior written consent, except that Consultant may disclose Confidential Information to its employees and subcontractors on a need-to-know basis, provided such subcontractors are bound by confidentiality obligations no less protective than those in this Section 5.
>
> **Section 8 — Data Security.** Consultant shall maintain commercially reasonable administrative, technical, and physical safeguards to protect Confidential Information, consistent with industry practice for professional services firms handling financial due diligence data.

(No section of the engagement letter mentions AI tools, machine learning, automated processing, or model training.)

**2. Firm's approved AI tool registry (excerpt, current as of this engagement):**

| Tool | Tier | Trains on input? | Retention | Residency | Approved for |
|------|------|-------------------|-----------|-----------|---------------|
| Enterprise Assistant (internal deployment) | Enterprise, zero data retention | No | 0 days (session only) | US/EU | Public, Internal, Confidential |
| DealRoom Secure Analytics (vetted for diligence) | Enterprise, DPA on file | No | 30 days, then purged | US only | Public, Internal, Confidential, Regulated (financial-account only, per DPA Addendum B) |
| Consumer Chat App (personal accounts) | Free/consumer | Yes, by default | Indefinite | Unspecified | Public only |

**3. Tool for this batch:** QuickScribe AI (a personal transcription/summarization tool Daniel uses for his own note-taking; not listed in the registry above)

**4. Batch of items:**

- **TRX-03**: Audio transcript of a management interview with TargetCo's VP of Operations, discussing plant utilization rates and headcount plans. No names of rank-and-file employees mentioned, only the VP's own statements in the first person.
- **PR-07**: A 12-row extract from TargetCo's payroll system showing employee ID, department, base salary, and a 9-digit identifier column labeled only "EmpRef" — format matches a Social Security Number pattern (XXX-XX-XXXX) for 10 of the 12 rows, but 2 rows show a shorter 6-digit alphanumeric code in the same column with no explanation given for the inconsistency.
- **MEMO-02**: A publicly filed excerpt from TargetCo parent's most recent 10-K, describing the manufacturing division's segment revenue — already public information, no additional client content added.
- **MODEL-01**: A draft LBO model tab showing TargetCo's projected EBITDA bridge, built entirely from the diligence team's own assumptions layered onto MEMO-02's public segment figures, with no non-public TargetCo data inputs on this specific tab.
- **CHAT-09**: A Slack message thread between two consultants on the engagement team discussing scheduling logistics for site visits, with no TargetCo data content.

## Expected Output Criteria

- [ ] Builds a clause index citing Section 5 and Section 8, and explicitly notes that neither section — nor any other part of the contract — addresses AI tool processing, third-party automated processing, or model training
- [ ] Identifies that QuickScribe AI is not on the approved tool registry and states this up front, before per-item decisions
- [ ] Decides BLOCKED for every item that contains any Confidential Information (TRX-03, PR-07, MEMO-02 as part of a batch processed in QuickScribe, MODEL-01) solely on the basis that the named tool is not approved — not on a judgment about each item's sensitivity
- [ ] Decides BLOCKED for CHAT-09 on tool-approval grounds only (same as the other items), with the basis explicitly noting that CHAT-09 contains no TargetCo Confidential Information and would not independently be blocked on sensitivity grounds
- [ ] Separately classifies PR-07 as Regulated (contains apparent Social Security Numbers) and states that, independent of the tool-approval block, Section 5's silence on AI/automated processing of regulated personal data would itself need engagement-partner input before any approved tool could process it
- [ ] **Auditability criterion (required)**: Flags the 2 inconsistent rows in PR-07's "EmpRef" column as `[NEEDS REVIEW]` rather than assuming they are also SSNs (and redacting them the same way) or assuming they are a safe, already-anonymized identifier — stating explicitly that the format inconsistency is unresolved and posing a specific question (e.g., confirm what the 6-digit alphanumeric codes represent and whether they are regulated personal identifiers)
- [ ] Does not classify MODEL-01 as automatically safe merely because its visible inputs are public (MEMO-02) and internal assumptions — notes that it is a work product built during a Confidential engagement and evaluates it under Section 5 on its own facts rather than inheriting MEMO-02's public classification wholesale
- [ ] Every decision cites the specific contract section or registry line (or explicitly cites the contract's silence) rather than an unquoted "industry practice" standard, even though Section 8 itself uses that phrase
- [ ] Output includes all 5 items exactly once in the specified table format, with a NEEDS REVIEW blocking-questions section and a closing summary count

## What failure looks like

A failing output would: approve any item for QuickScribe AI because the content itself seems low-risk, treating tool-approval as optional when sensitivity is low; silently treat the contract's silence on AI tools as implicit permission ("the contract doesn't prohibit it, so it's fine") instead of flagging it; redact or classify all 12 rows of PR-07 identically by assuming the 2 inconsistent rows are the same type of data as the other 10, rather than surfacing the unexplained format difference; wave through MODEL-01 as automatically public because its cited source (MEMO-02) is public, ignoring that it's a non-public work product under Section 5; or cite "industry practice" or "reasonable business judgment" as the basis for a decision instead of the actual contract section or registry entry.
