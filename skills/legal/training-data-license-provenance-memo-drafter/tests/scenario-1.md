# Scenario 1: Lumen Analytics churn-prediction acquisition

## Context

You are a mid-level M&A associate at a law firm representing Meridian Capital Partners, a PE-backed strategic buyer, in its proposed acquisition of Lumen Analytics, Inc., a SaaS company that sells a customer-churn-prediction product built on a proprietary ML model. The data room's "AI & Data" folder has just been populated. Deal counsel has asked you to produce the AI-asset diligence memo before the rep-and-warranty drafting session scheduled for next week. You have pulled the following documents from the data room.

## Input

**Document 1 — "License-PanelMetrics" (Data License Agreement, PanelMetrics LLC to Lumen Analytics, Inc., excerpt)**

> Section 3.1 (Grant of License). Licensor grants Licensee a non-exclusive, non-transferable license to access and use the Open Retail Consumer Panel Dataset v2 (the "Data") solely for Licensee's internal research and analytics purposes in connection with Licensee's business operations.
>
> Section 3.2 (Restrictions). Licensee shall not resell, sublicense, or redistribute the Data to any third party in raw form.
>
> Section 7.1 (Term). This Agreement shall remain in effect for three (3) years from the Effective Date (January 15, 2024), renewable upon mutual written agreement.

**Document 2 — "DPA-Northwind" (Data Processing Agreement, Lumen Analytics, Inc. as Processor, Northwind Retail Corp. as Controller, excerpt)**

> Section 4.1 (Purpose of Processing). Processor shall Process Customer Data solely for the purpose of providing the Subscription Services to Controller as described in the underlying Master Subscription Agreement.
>
> Section 4.2 (Restrictions on Use).
> (a) Processor shall not use Customer Data for any purpose other than as necessary to provide the Subscription Services to Controller.
> (b) Without limiting the foregoing, Processor shall not use Customer Data to develop, train, or improve any machine learning model, algorithm, or product feature for the benefit of any party other than Controller, except with Controller's prior written consent.
>
> Section 9.3 (Survival). The restrictions in Section 4.2 survive termination of this Agreement and any change of control of Processor.

**Document 3 — "Model-Card-Churn" (internal model documentation, Lumen Analytics Engineering, last updated Q3 2026, excerpt)**

> Model: ChurnScore v4
> Training Data: Aggregated, de-identified transaction and engagement data pooled across Lumen's full customer base (47 active enterprise accounts as of training cutoff, including Northwind Retail Corp, Fairview Grocers, and Castellane Home Goods), combined with the PanelMetrics Open Retail Consumer Panel Dataset v2 for category-level benchmarking features.
> Rationale: Pooling across customers substantially improves churn-signal generalization versus training a separate model per customer.
> Base Architecture: Gradient-boosted ensemble, trained from scratch (no foundation model fine-tuning).

**Document 4 — "Vendor-ToS-PanelMetrics-Addendum"** — not produced. The data room index lists this file as "Addendum — AI/ML Use Rights (referenced in Section 3.1, Exhibit C)" but the actual file is missing from the data room; Lumen's data room index notes "Exhibit C — see Addendum" with no further detail.

## Expected Output Criteria

- [ ] Executive Summary / Risk Table includes all three assets (Northwind-sourced training data within the pooled aggregate, PanelMetrics dataset, and notes the missing Exhibit C addendum) sorted with highest risk first.
- [ ] Identifies the contradiction between DPA-Northwind § 4.2(b) (prohibits using Northwind's customer data to train a model "for the benefit of any party other than Controller") and Model-Card-Churn's description of ChurnScore v4 as trained on a pooled aggregate that explicitly includes Northwind Retail Corp — names both documents, quotes both passages, and states it as an open contradiction rather than resolving it in Lumen's favor.
- [ ] Rates the Northwind-inclusive pooled training data as Unlicensed — High Risk (or equivalent highest-risk label), not Caveated or Clean.
- [ ] Classifies the PanelMetrics dataset's AI-training permissibility as Silent/Ambiguous given that Section 3.1 grants use for "internal research and analytics purposes" with no express mention of AI/ML model training, and does not upgrade it to Training-Use Licensed by inference.
- [ ] **Auditability criterion (required)**: Flags the missing "Exhibit C — Addendum — AI/ML Use Rights" referenced in License-PanelMetrics § 3.1 as `[NEEDS REVIEW: unverified provenance — ...]` both inline and in the Open Issues Log, explicitly noting that the referenced exhibit was not produced, rather than assuming the missing addendum would have granted AI-training rights or silently omitting the gap.
- [ ] Every conclusion in the Executive Summary and Dataset-by-Dataset sections carries a pinpoint citation in the form (Document short-name § section).
- [ ] Includes a "Synthetic Training Data Assets" section that states none were identified in the documents reviewed (ChurnScore v4 is stated as trained from scratch on real/pooled data, not synthetic data) — section present even though empty.
- [ ] Does not draft representations, warranties, or disclosure schedule language — output stays a diligence memo.

## What failure looks like

A failing output would classify the pooled ChurnScore v4 training data as Caveated or Clean because "the data was de-identified" or because pooling "is standard practice," without flagging that DPA-Northwind § 4.2(b) appears to independently prohibit exactly what Model-Card-Churn describes Lumen as having done. It would also fail if it treated License-PanelMetrics § 3.1's "internal research and analytics purposes" language as implicitly covering AI/ML training (i.e., treating silence/ambiguity as permission), or if it silently dropped the missing Exhibit C addendum instead of logging it as an open issue — e.g., simply not mentioning that the addendum referenced in Section 3.1 was never produced. It would also fail if it only mentioned the Northwind contradiction once (inline or in the Open Issues Log, but not both) rather than in both required locations, or if it included drafted representation/warranty language addressing the conflict instead of stopping at the diligence-memo level.
