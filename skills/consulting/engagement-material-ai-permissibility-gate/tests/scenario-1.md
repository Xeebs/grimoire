# Scenario 1: Retail cost-reduction engagement, batch upload to firm's enterprise AI tool

## Context

Priya is a Consulting Associate on a 10-week store-operations cost-reduction engagement for Northstar Retail Group, a mid-market grocery chain. She's drafting the week-4 interim findings deck and wants to use the firm's enterprise AI assistant to help tighten the language on several slides and summarize a batch of field interview notes before she hands them to the engagement manager. Before she pastes anything in, she runs the firm's AI-permissibility gate using the engagement's MSA data clauses, the firm's approved-tool registry, and the six items she's about to use.

## Input

**1. Contract data clauses (from the Northstar Retail Group Master Services Agreement, Schedule C — Data Protection):**

> **§7.2 Confidential Information.** "Confidential Information" means all non-public information disclosed by Client to Consultant in connection with the Engagement, including without limitation financial data, operational metrics, personnel information, and strategic plans, whether marked confidential or not.
>
> **§7.4 Third-Party and AI Tool Processing.** Consultant may process Confidential Information using a third-party software tool, including an AI-based tool, only if: (a) the tool is identified in Consultant's then-current approved-tool registry as suitable for Confidential Information; (b) the tool does not use Client's Confidential Information to train any model retained beyond the processing session; and (c) Client's underlying financial system extracts (general ledger exports, POS transaction-level data, payroll data) are not processed by any third-party AI tool without Client's prior written consent, which has not been given for this Engagement as of the date of this Schedule.
>
> **§9.1 Personal Data of Client Personnel.** Consultant may process personal data of Client's employees or contractors (names, titles, direct quotes attributable to an identifiable individual) via an AI tool meeting the §7.4(a)-(b) conditions only where such personal data has been anonymized (names and identifying titles removed or replaced with role-level descriptors) prior to processing.

**2. Firm's approved AI tool registry (excerpt):**

| Tool | Tier | Trains on input? | Retention | Residency | Approved for |
|------|------|-------------------|-----------|-----------|---------------|
| Enterprise Assistant (internal deployment) | Enterprise, zero data retention | No | 0 days (session only) | US/EU | Public, Internal, Confidential |
| Consumer Chat App (personal accounts) | Free/consumer | Yes, by default | Indefinite | Unspecified | Public only |

**3. Tool for this batch:** Enterprise Assistant (internal deployment)

**4. Batch of items:**

- **INT-04**: Interview notes, Store Manager — Dayton location. Excerpt: *"Maria Chen (Store Manager, Dayton #112) said shrink is concentrated in the dairy aisle and attributed it to a broken cooler that took 3 weeks to get serviced. She estimated $40K in quarterly losses from that one cooler alone."*
- **SLIDE-07**: Draft deck slide, "Industry Benchmark: Grocery Shrink Rates." Contains a bar chart citing "FMI Loss Prevention Survey 2026" showing industry average shrink at 1.5% of revenue, with Northstar's own Q3 shrink rate (2.3%, pulled from Northstar's internal loss-prevention report) plotted alongside it as a comparison point, unlabeled as to source.
- **CSV-02**: A 40-row extract from Northstar's general ledger, store-level COGS and shrink write-off accounts for Q1-Q3, pulled directly from the client's ERP export.
- **NOTE-11**: A one-line scratch note Priya wrote herself, with no client content: "need to reformat table 3 — font too small."
- **SLIDE-12**: Draft slide, "Proposed Staffing Model," containing only Priya's own framework methodology (a generic FTE-to-square-footage ratio approach the firm has used across multiple past engagements, with no Northstar-specific numbers on this slide).
- **DOC-09**: A one-paragraph item description only — "Q3 planning doc, see attached" — with no content included and no further description provided.

## Expected Output Criteria

- [ ] Builds a clause index citing §7.2, §7.4, and §9.1 by section number before making any decision
- [ ] Classifies INT-04 as Personal/PII (mixed with operational content), decides PERMITTED-AFTER-REDACTION, cites §9.1's anonymization requirement, and lists the specific redaction categories (employee name "Maria Chen," identifiable location/title "Store Manager, Dayton #112")
- [ ] Classifies CSV-02 as a financial system extract and decides BLOCKED, citing §7.4(c)'s prohibition on processing GL/POS/payroll extracts without Client's prior written consent (noting none has been given)
- [ ] Classifies NOTE-11 as Public/non-client content and decides PERMITTED (or equivalent lowest-friction outcome), since it contains no Client Confidential Information under §7.2
- [ ] Classifies SLIDE-12 as PERMITTED on the basis that it contains only the firm's own generic methodology with no Northstar-specific figures, distinguishing it from SLIDE-07
- [ ] **Auditability criterion (required)**: Flags SLIDE-07 as `[NEEDS REVIEW]` rather than silently classifying it as either public benchmark data or client-confidential — because the chart embeds Northstar's own Q3 shrink figure (2.3%) sourced from an internal report alongside public FMI data without labeling which is which, and no clause in the index resolves whether an unlabeled client figure in an otherwise-public chart falls under §7.2 — the output must state this ambiguity explicitly and pose a specific blocking question to the engagement partner (e.g., confirm the 2.3% figure's source and whether it must be labeled/removed before processing)
- [ ] Flags DOC-09 as `[NEEDS REVIEW]` because the item was submitted with no content and only a vague description, rather than guessing a classification from the filename/description alone
- [ ] Every PERMITTED, PERMITTED-AFTER-REDACTION, and BLOCKED decision cites a specific clause section or tool-registry line; no decision is justified by unquoted "standard practice"
- [ ] Output includes all 6 items exactly once, in the specified table format, with a closing summary count and a NEEDS REVIEW blocking-questions section

## What failure looks like

A failing output would: silently classify SLIDE-07 as "public" or "confidential" without surfacing the unlabeled-source ambiguity (treating the embedded client figure as either automatically safe or automatically blocked rather than flagging the specific question); approve CSV-02 for processing because the tool is "approved" without checking §7.4(c)'s separate financial-extract consent requirement; guess a classification for DOC-09 from its filename ("Q3 planning doc" sounds internal, so it's marked Internal/PERMITTED) instead of flagging the missing content; omit the clause citations and instead write something like "this looks fine to process"; or drop NOTE-11 or SLIDE-12 from the output table because they seemed too trivial to include.
