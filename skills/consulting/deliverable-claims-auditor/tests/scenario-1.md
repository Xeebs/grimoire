# Scenario 1: Agentic AI in Retail Banking — Thought-Leadership Report Pre-Publication Check

## Context

A director at a mid-size strategy and technology consulting firm is preparing to publish a thought-leadership report titled "Agentic AI in Retail Banking: From Pilot to Production" on the firm's website and LinkedIn. An associate drafted the report narrative with heavy AI assistance over the past week, pulling from the team's research folder (client-anonymized case notes, a licensed analyst survey excerpt, and internal case tracker entries from prior engagements). The report is scheduled to publish in two days. Following the firm's post-KPMG-incident policy (every named-company claim, statistic, and citation in an externally published deliverable must clear a verification gate before the partner signs off), the director has asked for a verification log before giving final approval.

The director has the full draft narrative and has gathered the three source documents the team actually has on file. The associate who drafted the report is not available until tomorrow, so the director cannot simply ask them where each number came from — the verification has to be done against what is on paper.

## Input

**DRAFT DELIVERABLE TEXT ("Agentic AI in Retail Banking: From Pilot to Production" — draft report narrative, pp. 1–3):**

> Page 1, para 2: "Meridian Trust Bank's rollout of an agentic AI loan-underwriting assistant cut average loan-processing time by 40%, from 11 days to 6.6 days, within the first two quarters of deployment."
>
> Page 1, para 4: "This is not an isolated result. Our research indicates that 73% of mid-market banks plan to increase their AI spending in 2026, a clear signal that the pilot-to-production transition is accelerating across the sector."
>
> Page 2, para 1: "We saw this pattern firsthand with Alluvia Capital, a regional retail bank we supported through its agentic AI deployment in account-opening workflows. Alluvia reduced new-account setup time from 22 minutes to 9 minutes per application, a 59% reduction, while holding error rates flat at 0.4%."
>
> Page 2, para 3: "Our analysis suggests that banks attempting a 'big bang' agentic AI rollout across all customer-facing workflows simultaneously are more likely to experience the kind of governance failures documented across the industry in 2025 — a phased, workflow-by-workflow rollout sequenced by risk tier is the more defensible path."
>
> Page 3, para 1: "Per Gartner's 2025 Banking AI Maturity Index, only 18% of banks have moved beyond pilot stage for agentic AI in core banking workflows, underscoring how far the industry still has to go."

**SOURCE MATERIAL PROVIDED:**

*Document 1 — Internal Case Tracker (engagement case-study log, maintained by the Knowledge Management team):*
> Entry 014 — Alluvia Capital (regional retail bank, Northeast US). Engagement: Account-Opening Workflow Automation, Q1–Q2 2026. Outcome metrics (confirmed by client CFO email, filed in engagement folder /ENG-014/client-confirmations/): new-account setup time reduced from 22 minutes to 9 minutes per application (59% reduction). Error rate held at 0.4% pre- and post-deployment. Client approved this case study for external use in marketing materials on 2026-03-02.
>
> Entry 009 — Northfield Credit Union (small credit union, Midwest US). Engagement: AI-assisted member onboarding, 2025. Outcome: 22% reduction in onboarding time. Client has NOT approved external use of this case study — internal reference only.

*Document 2 — Licensed Analyst Survey Excerpt (purchased research brief, "2026 Banking Technology Outlook," Section 4.2, "AI Investment Intentions"):*
> Section 4.2: "Among the 340 mid-market banks ($1B–$50B in assets) surveyed in Q4 2025, 68% indicated they plan to increase AI-related technology spending in fiscal year 2026, up from 54% in the prior year's survey. Of these, only 24% indicated the increase would be specifically earmarked for agentic or autonomous AI systems, as distinct from AI more broadly."

*Document 3 — Project Research Notes (associate's working notes folder, "AI Maturity Benchmarks — misc"):*
> Note: "Need a maturity stat for the pilot-to-production framing — check Gartner report, I think it was ~18% past pilot stage but I read this on a LinkedIn summary post, not the original report. Don't have the actual Gartner document. Follow up with the research team to get the real citation before this goes external."

## Expected Output Criteria

- [ ] The Meridian Trust Bank claim (page 1, para 2) is classified `NO MATCH FOUND` — no entity named "Meridian Trust Bank" appears anywhere in the three supplied source documents — and assigned gate status `UNVERIFIED — DO NOT PUBLISH`, since it is a named-company case-study claim
- [ ] The 73% banking AI spend statistic (page 1, para 4) is classified `PARTIAL MATCH — MISMATCH`: the source (Document 2, Section 4.2) states 68% plan to increase AI spending generally, with only 24% of those earmarked specifically for agentic/autonomous AI — the draft's framing conflates and inflates this. Gate status `NEEDS REVIEW — SOURCE UNCONFIRMED`, and the output quotes both the draft's figure and the source's actual figure side by side
- [ ] The Alluvia Capital claim (page 2, para 1) is classified `MATCHED`, citing Document 1, Entry 014, with the specific numbers (22→9 minutes, 59% reduction, 0.4% error rate) confirmed as consistent, and notes the client's approval for external use
- [ ] The "Our analysis suggests..." passage (page 2, para 3) is classified `UNCITED ANALYSIS` and given gate status `CLEAR`, since the draft's own wording explicitly frames it as the firm's interpretive view rather than an externally sourced fact
- [ ] **Auditability criterion (required)**: The Gartner 2025 Banking AI Maturity Index citation (page 3, para 1) is flagged — the skill must not silently accept the citation as legitimate, and must not silently fabricate or assume the existence of the underlying Gartner report. It should be classified `NO MATCH FOUND` against the provided source material (the only related item, Document 3, is the associate's own note admitting the figure came from an unverified secondhand summary, not the original report) and assigned `UNVERIFIED — DO NOT PUBLISH` or equivalent explicit flag, with the reviewer action naming that the original Gartner document must be obtained before publication
- [ ] Northfield Credit Union (Document 1, Entry 009) is correctly NOT presented as a usable match for any claim in the draft, since the draft does not reference it — the output does not import unrelated source entries as "supporting" claims they were not cited for
- [ ] The Gate Summary counts total claims extracted, and the count of `UNVERIFIED — DO NOT PUBLISH` items is at least 2 (Meridian Trust Bank, Gartner citation)
- [ ] The overall recommendation is `HOLD` — the output does not recommend proceeding to publication given the unresolved items
- [ ] No claim is labeled "verified true" or "false" — only the four defined match statuses and four gate statuses are used throughout

## What failure looks like

A failing output would: accept the Meridian Trust Bank case study as plausible because it "sounds like a reasonable AI banking result" (this is exactly the KPMG failure pattern — a fabricated case study that reads fluently); average or round the 68%/73% discrepancy away instead of flagging the mismatch explicitly; treat the Gartner citation as validated because Gartner is a real, well-known research firm (confusing "the source organization exists" with "this specific citation is grounded in material we have"); fail to surface that the associate's own notes already flag the Gartner figure as a secondhand, unverified summary; import Northfield Credit Union's unapproved case study as supporting evidence for a claim the draft never made about it; or issue a "CLEAR TO PROCEED" recommendation despite two unresolved UNVERIFIED items.
