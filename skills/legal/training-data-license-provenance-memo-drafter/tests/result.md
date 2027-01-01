# Test Result

**Verdict**: PASS
**Date**: 2027-01-01

## Scenario 1: Lumen Analytics churn-prediction acquisition

Applying the SKILL.md instructions to the scenario-1 input (License-PanelMetrics, DPA-Northwind, Model-Card-Churn, and the missing Exhibit C reference) produces a memo that:

- Builds an inventory covering the Northwind-inclusive pooled training data within ChurnScore v4, the PanelMetrics Open Retail Consumer Panel Dataset v2, and the missing "Exhibit C — AI/ML Use Rights" addendum referenced in License-PanelMetrics § 3.1.
- Directly applies Step 4 (cross-reference for contradictions) to DPA-Northwind § 4.2(b) ("shall not use Customer Data to develop, train, or improve any machine learning model... for the benefit of any party other than Controller") against Model-Card-Churn's description of ChurnScore v4 as trained on a pooled aggregate naming Northwind Retail Corp explicitly — both documents are quoted and the conflict is stated as open, not resolved in Lumen's favor, per the explicit Auditability instruction "name both documents, quote both passages."
- Applies Step 7's exact risk-rating rubric: an affirmative restriction (§ 4.2(b)) is being violated by the described training practice, so the rating lands on **Unlicensed — High Risk**, not Caveated/Clean.
- Applies Step 2's Silent/Ambiguous rule to PanelMetrics: § 3.1 grants use for "internal research and analytics purposes" with no express AI/ML-training language, and per the explicit instruction "Silence is never read as permission," this resolves to Silent/Ambiguous → `[NEEDS REVIEW: unverified provenance]`, never upgraded by inference.
- Applies Step 1 + Constraint ("Do NOT drop an asset... because no license document exists") plus the Auditability marker requirement to the missing Exhibit C: flagged inline in the PanelMetrics subsection and consolidated in the Open Issues Log, explicitly noting the addendum was referenced in § 3.1 but never produced — not assumed favorable, not silently dropped.
- Produces pinpoint citations in the mandated `(Document short-name § section)` format throughout, since this is enforced as a structural requirement with an explicit fallback (downgrade to NEEDS REVIEW if uncitable).
- Produces the mandatory "Synthetic Training Data Assets" section stating "None identified in the documents reviewed," since ChurnScore v4 is described as trained from scratch on real/pooled data (Output Format Step 5 requires this section always be present, even when empty).
- Stays a diligence memo — Step 8 and the Constraints block explicitly forbid drafting reps/warranties/disclosure-schedule language, and nothing in the Output Format calls for it.

- [✓] Executive Summary / Risk Table includes all three assets (Northwind-inclusive pooled training data, PanelMetrics dataset, missing Exhibit C addendum), sorted highest risk first
- [✓] Identifies and states as an open contradiction: DPA-Northwind § 4.2(b) vs. Model-Card-Churn's pooled-aggregate description including Northwind — both documents named, both passages quoted, not resolved favorably
- [✓] Rates the Northwind-inclusive pooled training data as Unlicensed — High Risk
- [✓] Classifies PanelMetrics dataset's AI-training permissibility as Silent/Ambiguous, not upgraded by inference
- [✓] **Auditability**: Flags missing Exhibit C as `[NEEDS REVIEW: unverified provenance — ...]` both inline and in the Open Issues Log, noting it was referenced but never produced
- [✓] Every conclusion carries a pinpoint citation in `(Document short-name § section)` form
- [✓] Includes "Synthetic Training Data Assets" section stating none identified, present despite being empty
- [✓] Does not draft representations, warranties, or disclosure schedule language

## Scenario 2: Verdant Bio AI acquisition — synthetic data and foundation-model dependencies

Applying the skill to scenario-2's input (License-ProteinBank, SynGen-Model-Doc, Vendor-Usage-OpenAI, Email-PubMed-FairUse):

- Step 1 inventory captures all four assets: ProteinBank Open Corpus, SynGen Molecular Dataset v3 (synthetic), the OpenAI-derived auxiliary training signal used in VerdantFold-2, and the scraped PubMed abstract corpus.
- Step 5 (synthetic data isolated and analyzed on its own terms: generation method, source-data dependency, ownership theory, unsettled-law characterization) directly forces the required multi-hop trace: License-ProteinBank § 2 prohibits commercial use of "any model trained in whole or in part on the Corpus" → SynGen-Diffuser was pretrained on that Corpus → SynGen Molecular Dataset v3 is SynGen-Diffuser's output → VerdantFold-2 (commercially licensed to pharma partners) is trained on that dataset. This chain is flagged as a material, high-risk issue rather than accepting Verdant's internal "synthetic data is our own IP" framing, per Step 5's explicit instruction not to resolve unsettled ownership questions and the Auditability block's instruction to route unsettled legal questions to counsel rather than adopt a party's internal position as the memo's own conclusion.
- Verdant's internal March 2026 legal-memo position is treated as an asserted, unsettled position requiring a legal opinion, not adopted as settled — matching Step 5 and the Auditability/Constraints blocks verbatim.
- The OpenAI-derived signal is analyzed in its own Foundation Model / Third-Party Model Usage subsection (Output Format Step 4 / SKILL.md Step 3): the "no competing-model training" restriction is correctly scoped to competing LLM development, not obviously implicated by a protein-property-prediction head, and — per the Auditability block's "default posture is unresolved, not clean" rule plus the explicit instruction that an uncitable/incomplete basis cannot support Clean or Caveated — the memo flags that only a partial Business Terms excerpt was provided ("Relevant OpenAI Business Terms excerpt... No other restriction... is identified in the excerpt provided" is itself an admission of incompleteness in the source document), landing on Needs Review/Caveated rather than Clean, with a note that full applicable terms were not produced.
- The PubMed corpus is flagged per Step 6 ("Do not accept informal assertions as diligence-grade proof... if no underlying agreement is in the record, treat the asset as unlicensed/unverified regardless of what internal correspondence claims") — flagged inline and in the Open Issues Log as `[NEEDS REVIEW: unverified provenance — ...]`, explicitly noting the only support is J. Okafor's internal email asserting fair use, not a license or legal opinion.
- Every conclusion is cited in the mandated pinpoint format, and Email-PubMed-FairUse is explicitly labeled as not a license document — cited only as the source of an unverified internal assertion, consistent with Step 6 and the Auditability block.
- The Synthetic Training Data Assets section is non-empty and substantive (generation method, source dependency, ownership theory, unsettled-law label) per Step 5 / Output Format Step 5.
- No legal opinion is rendered on the fair-use or synthetic-ownership questions — both are routed to counsel per Step 5, the Auditability block, and the Constraints block.

- [✓] Executive Summary / Risk Table includes all four assets, sorted highest risk first
- [✓] Traces the commercial-use restriction through ProteinBank § 2 → SynGen-Diffuser → SynGen Molecular Dataset v3 → VerdantFold-2, flagged as material/high-risk rather than accepting Verdant's framing
- [✓] Places Verdant's synthetic-ownership theory in the unsettled-law category, states it as an asserted position requiring a legal opinion
- [✓] Separately analyzes the OpenAI-derived signal, correctly scopes the competing-model restriction, and flags that only a partial Business Terms excerpt was provided
- [✓] **Auditability**: Flags PubMed corpus as `[NEEDS REVIEW: unverified provenance — ...]` both inline and in Open Issues Log, noting the only support is an internal email, not a license
- [✓] Every conclusion carries a pinpoint citation; explicitly notes Email-PubMed-FairUse is not a license document
- [✓] Non-empty Synthetic Training Data Assets section analyzing SynGen Molecular Dataset v3 on its own terms
- [✓] Does not render a legal opinion resolving the fair-use or synthetic-ownership questions — both routed to counsel

## README Portability
- [✓] Self-contained without Claude Code — the prompt template in README.md is a complete standalone instruction block (role framing, task list, output format, mandatory flagging rules) that works verbatim in any chat-based AI tool; it does not reference Claude Code, SKILL.md, or any tool-specific mechanism
- [✓] Placeholders clearly marked — `{TARGET_NAME}`, `{MATTER_NAME / DEAL CODE NAME}`, and `{PASTE: ...}` blocks are unambiguous and instruct the user what to supply and how to label it for citation purposes
- [✓] Example output is representative — the sample risk-table excerpt shows one Unlicensed-High-Risk/contradicted row, one Silent/Ambiguous `[NEEDS REVIEW]` row, and one Caveated row, which collectively demonstrate the classification spread and citation format a real output would use

## Auditability
- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it — both scenarios plant a genuine gap (missing Exhibit C addendum in Scenario 1; an internal email masquerading as a fair-use clearance, plus an internally-asserted synthetic-IP theory, in Scenario 2) and the skill's explicit `[NEEDS REVIEW: unverified provenance — <reason>]` marker, dual-location requirement (inline + Open Issues Log), and "silence/absence is never permission" rule force these to be flagged rather than resolved
- [✓] Cites specific source sections where the input has citable structure — the mandated `(Document short-name § clause/section)` citation format, with an explicit page/paragraph fallback for unnumbered documents, is enforced as a structural requirement in both the Executive Summary and Dataset-by-Dataset sections, and both scenario inputs (which use numbered sections like § 3.1, § 4.2(b), § 2) support this directly

## Failure Notes
None. The skill's instructions are unusually well-matched to both planted test scenarios: the "default posture is unresolved, not clean" rule, the mandatory dual-location `[NEEDS REVIEW]` marker, the explicit prohibition on treating silence as permission, the requirement to quote both sides of a contradiction, and the requirement to route unsettled ownership/fair-use questions to counsel rather than resolve them are all specific, falsifiable instructions (not vague aspirations), and each directly produces the behavior each scenario's Expected Output Criteria and "What failure looks like" section is testing for. No criterion fails on either scenario. The skill also satisfies the Grimoire Quality Bar: Novel (named, narrow pre-signing diligence step distinct from general contract review or reps-drafting), Specific (named role — buy-side M&A/diligence counsel — and named workflow moment), Industry-grounded (correct use of DPA, data room, reps and warranties, disclosure schedule, MAU cap terminology), Dual-format (SKILL.md and README.md both present, well-formed, and substantively aligned), and Auditable (explicit gap-flagging plus section/clause-level citation, satisfying both halves of Quality Bar criterion 6).
