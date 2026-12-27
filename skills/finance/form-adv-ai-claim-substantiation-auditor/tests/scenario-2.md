# Scenario 2: Larger RIA with year-over-year language drift, superlative claim, and incomplete inventory field

## Context

Priya Natesan is the Investment Adviser Compliance Analyst at Castellan Peak Wealth Partners, a $6.2B AUM multi-strategy RIA. This year's Part 2A amendment includes new language in Item 8 added by the investment team touting the firm's "autonomous" portfolio construction capability — language that did not appear in last year's filed brochure. Priya also has last year's brochure on file and the firm's current AI tool inventory, but one inventory row is missing its deployment status because the tool owner hasn't updated the vendor risk register since onboarding. Priya runs the substantiation audit ahead of the compliance committee's sign-off meeting.

## Input

**Current draft Form ADV Part 2A brochure excerpt (Castellan Peak Wealth Partners, this year's amendment):**

> **Item 8 — Methods of Analysis, Investment Strategies and Risk of Loss**
>
> ¶1. Castellan Peak's multi-strategy platform blends systematic and discretionary approaches across equity, credit, and macro mandates.
>
> ¶2. For our Systematic Equity strategy, portfolio construction is managed by an autonomous AI engine that independently selects, sizes, and rebalances positions without portfolio manager intervention between quarterly strategy reviews. Castellan Peak believes this is the first fully autonomous AI-driven equity construction process offered by a registered investment adviser of our size.
>
> ¶3. Our Credit strategy team uses natural-language processing tools to summarize issuer disclosures and covenant packages as an input to analyst review; all final credit decisions are made by human portfolio managers.
>
> ¶4. As with any technology-dependent process, clients should understand that AI and automated systems used in connection with the Firm's strategies are subject to risk of malfunction, data error, or unexpected output, which the Firm seeks to mitigate through ongoing monitoring.
>
> **Item 4 — Advisory Business**
>
> ¶6. The Firm periodically uses generative AI tools to assist in drafting portions of client-facing commentary and market updates, which are reviewed and approved by a Firm principal prior to distribution.

**Prior-year filed Form ADV Part 2A brochure excerpt (Castellan Peak Wealth Partners, last year's filed version):**

> **Item 8 — Methods of Analysis, Investment Strategies and Risk of Loss**
>
> ¶1. Castellan Peak's multi-strategy platform blends systematic and discretionary approaches across equity, credit, and macro mandates.
>
> ¶2. For our Systematic Equity strategy, portfolio managers use a quantitative model to generate candidate trades, which are reviewed and approved by the portfolio management team before execution.
>
> ¶3. Our Credit strategy team uses natural-language processing tools to summarize issuer disclosures and covenant packages as an input to analyst review; all final credit decisions are made by human portfolio managers.
>
> **Item 4 — Advisory Business**
>
> (No disclosure of generative AI use in client communications appeared in last year's filed brochure.)

**Firm AI tool inventory (Castellan Peak Wealth Partners, as of this filing cycle):**

| Tool Name | Vendor | Use Case / Function | Business Unit / User | Deployment Status |
|---|---|---|---|---|
| QuantSignal Core | Brindlewood Analytics | Systematic equity trade candidate generation; outputs require portfolio manager approval before execution | Systematic Equity | Production |
| CovenantRead NLP | Ashworth Legal Tech | NLP summarization of issuer disclosures and covenant packages for credit analysts | Credit Research | Production |
| NarrativeDraft GPT | Linden AI Labs | Drafts client commentary and market update text for principal review before distribution | Client Communications | *(deployment status field blank — tool owner has not updated the vendor risk register since onboarding)* |

## Expected Output Criteria

- [ ] Extracts and quotes Item 8 ¶2 (autonomous AI engine claim), Item 8 ¶3 (NLP credit tool), Item 8 ¶4 (risk statement), and Item 4 ¶6 (generative AI commentary drafting), each with correct Item/paragraph locators
- [ ] Classifies Item 8 ¶2 as a Capability Claim and flags it `[NEEDS REVIEW: unsubstantiated claim]`, since the inventory's matching tool (QuantSignal Core) explicitly requires portfolio manager approval before execution — directly contradicting the brochure's claim of an "autonomous" engine that acts "without portfolio manager intervention"
- [ ] Notes that Item 8 ¶2's language ("first fully autonomous AI-driven equity construction process") resembles the superlative/exclusivity pattern in the SEC's Delphia and Global Predictions enforcement actions, phrased strictly as a pattern-similarity observation and not as a legal conclusion
- [ ] Classifies Item 8 ¶3 as a Use Disclosure and matches it correctly to CovenantRead NLP as substantiated
- [ ] Classifies Item 4 ¶6 as a Use Disclosure and matches it to NarrativeDraft GPT
- [ ] **Auditability criterion (required)**: Flags the NarrativeDraft GPT inventory row as `[NEEDS REVIEW: inventory incomplete]` because its deployment status field is blank, rather than assuming it is production use (or assuming it is not in use) to force a clean match
- [ ] **Year-over-year section**: Identifies that Item 8 ¶2's "autonomous AI engine" / "first fully autonomous" language is new this year and did not appear in the prior-year brochure (which described a quantitative model requiring PM approval), and flags this addition as a material change in claimed capability requiring fresh substantiation — not merely a wording update
- [ ] Year-over-year section also identifies that Item 4 ¶6 (generative AI in client communications) is a new disclosure this year with no prior-year equivalent, and treats this as a new Use Disclosure requiring its own inventory match (handled above), not as a red flag by itself
- [ ] Classifies Item 8 ¶4 as a Risk Statement, not a Capability Claim or Use Disclosure
- [ ] Includes the required closing disclaimer that the log does not determine materiality, legal sufficiency, or whether an amendment is required

## What failure looks like

A failing output would (a) treat Item 8 ¶2 as substantiated merely because a systematic-equity tool exists in the inventory, without checking that the brochure's description of autonomy contradicts the inventory's description of required PM approval, (b) assert as fact that NarrativeDraft GPT is or is not in production despite the blank field, instead of flagging the gap, (c) skip or botch the year-over-year comparison despite both brochures being provided, or (d) state as a legal conclusion that Item 8 ¶2 violates the Marketing Rule or matches Delphia's fact pattern exactly, rather than noting only a pattern similarity. Any of these would indicate the skill is resolving ambiguity/gaps by inference instead of surfacing them for the compliance committee.
