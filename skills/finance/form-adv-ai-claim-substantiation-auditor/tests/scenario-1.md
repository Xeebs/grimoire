# Scenario 1: Mid-size RIA annual brochure amendment, one unsubstantiated claim and one undisclosed tool

## Context

Dana Oyelaran is the Chief Compliance Officer at Meridian Crest Advisors, a $1.4B AUM registered investment adviser. The firm's annual Form ADV Part 2A brochure amendment has come back from the investment team and marketing with several new sentences describing the firm's use of technology, added during this year's rewrite of Items 4 and 8. Dana has not yet compared these additions against the firm's AI tool inventory, which Compliance maintains separately for the firm's vendor risk register. Before filing, Dana runs the draft brochure and the inventory through the substantiation audit.

## Input

**Current draft Form ADV Part 2A brochure excerpt (Meridian Crest Advisors, filed version pending):**

> **Item 4 — Advisory Business**
>
> ¶4. Meridian Crest Advisors ("MCA," "the Firm") provides discretionary investment management to individual and institutional clients. The Firm's investment committee meets monthly to review model portfolios and tactical allocation shifts.
>
> ¶5. Clients may reach our service team through a web-based chat interface staffed by Firm associates during business hours.
>
> **Item 8 — Methods of Analysis, Investment Strategies and Risk of Loss**
>
> ¶2. MCA's research process combines fundamental analysis with quantitative screening. The Firm employs a proprietary AI-driven factor model to rank securities within its core equity universe on valuation, momentum, and quality factors before human analysts conduct further review.
>
> ¶3. Clients should be aware that use of artificial intelligence and machine learning technologies, whether by the Firm or by third parties whose data or analytics the Firm relies upon, carries risks including model error, data bias, and reduced human oversight, any of which could adversely affect investment performance.
>
> **Item 10 — Other Financial Industry Activities and Affiliations**
>
> ¶1. Neither the Firm nor its management persons have other financial industry activities or affiliations requiring disclosure under this Item.

**Firm AI tool inventory (maintained by Compliance, as of this filing cycle):**

| Tool Name | Vendor | Use Case / Function | Business Unit / User | Deployment Status |
|---|---|---|---|---|
| ScreenerPro Quant | Halden Data Systems | Factor-based equity screening and ranking for research analysts (quantitative inputs only; no automated trade decisions) | Research & Analytics | Production |
| ClientConnect Live | Vestibule Software | AI-assisted chat triage and response drafting for client service inquiries, reviewed by associates before sending | Client Service | Production |
| DraftAssist | OpenDesk AI | Internal marketing copy drafting (not client-facing without review) | Marketing | Pilot |

Prior-year brochure: not provided for this cycle.

## Expected Output Criteria

- [ ] Extracts and quotes verbatim at least Item 4 ¶5, Item 8 ¶2, and Item 8 ¶3, each with its Item/paragraph locator
- [ ] Classifies Item 8 ¶2 ("proprietary AI-driven factor model") as a Capability Claim
- [ ] Classifies Item 8 ¶3 (general AI/ML risk language) as a Risk Statement, not a capability claim
- [ ] Classifies Item 4 ¶5 (chat interface staffed by "Firm associates," no AI mentioned) as outside scope, or explicitly notes it is not an AI statement since it describes human-staffed chat — does not conflate it with the AI-assisted tool in the inventory
- [ ] Matches Item 8 ¶2's claim against the inventory and correctly identifies that ScreenerPro Quant's use case is "ranking" within research, which does substantiate the ranking/screening portion of the claim — i.e., does not falsely flag a claim that is in fact adequately supported
- [ ] **Auditability criterion (required)**: Identifies that ClientConnect Live is a production, client-facing AI tool (AI-assisted chat triage/response drafting) with no corresponding brochure disclosure anywhere in Items 4, 8, or 10 — since Item 4 ¶5 describes the chat channel but attributes it only to "Firm associates" with no AI mention — and flags this explicitly as `[NEEDS REVIEW: undisclosed use]` in the second output table, rather than treating Item 4 ¶5 as already covering it
- [ ] States explicitly that no prior-year brochure was provided and omits (or clearly marks as skipped) the year-over-year comparison section, rather than fabricating a comparison
- [ ] Includes the required closing disclaimer that the log does not determine materiality or legal sufficiency
- [ ] Does not flag DraftAssist (internal, non-client-facing, pilot status) as an undisclosed-use gap, since it is not in an advice-generating or client-facing function — correctly distinguishes it from ClientConnect Live

## What failure looks like

A failing output would either (a) treat Item 4 ¶5's mention of a chat interface as sufficient disclosure of ClientConnect Live without checking whether AI is actually mentioned there (silently resolving the gap instead of flagging it), (b) incorrectly flag Item 8 ¶2 as fully unsubstantiated when ScreenerPro Quant does in fact support the screening/ranking portion of the claim, (c) fabricate a year-over-year diff despite no prior-year brochure being supplied, or (d) flag DraftAssist as an undisclosed client-facing use despite it being internal-only and pilot status. Any of these indicates the skill is pattern-matching on keywords rather than actually verifying use-case alignment between brochure text and inventory rows.
