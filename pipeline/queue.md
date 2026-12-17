# Grimoire — Skill Pipeline Queue

Signals are listed in order of priority. The autonomous agent works top-to-bottom, selecting the first unworked High signal, then Medium.

**Statuses**: `UNWORKED` → `DESIGNING` → `TESTING` → `PUBLISHED` | `DEPRIORITIZED`

---

<!-- New signals are appended below by the research skill -->

## Signal: Cross-Period Earnings Call Nuance Extraction
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://arxiv.org/pdf/2505.16090
- **Industry**: Finance
- **Role**: Equity Research Analyst
- **Workflow step**: Reading earnings call transcripts to extract forward guidance signals, detect management tone shifts, and flag hedged language that implies downside risk — a task where LLMs achieve only ~80% accuracy and confidently hallucinate sentiment conclusions
- **Proposed skill**: Given a raw earnings call transcript, extract and categorize forward-guidance statements by confidence level, flag language shifts vs. the prior quarter's call, and produce a structured analyst brief distinguishing confirmed guidance from hedged or ambiguous signals
- **Novelty rationale**: Generic summarization prompts flatten nuance; this skill requires quarter-over-quarter comparative analysis and explicit hedging-language detection, which is a distinct analytical move that basic prompts miss
- **Added**: 2026-06-03

## Signal: CIM Financial Input Extraction for Deal Screening
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.fe.training/free-resources/ai/confidential-information-memorandum-review-use-case-using-ai/
- **Industry**: Finance
- **Role**: Investment Banking Analyst / Private Equity Associate
- **Workflow step**: Extracting key financial metrics (interest coverage ratios, LTV data, EBITDA, comparable valuations) from 200–300 page CIM PDFs to populate deal screening models — a process taking 3+ hours per document because data is trapped in non-standardized tables, charts, and scanned images
- **Proposed skill**: Given a CIM document, systematically extract named financial metrics into a structured table with source page citations, flag data that required inference versus direct extraction, and output a model-ready data sheet for deal screening
- **Novelty rationale**: The skill must handle unstandardized document formats, distinguish direct extraction from interpolation, and cite sources — standard summarization does none of this and produces unverifiable outputs that cannot leave an analyst's desk
- **Added**: 2026-06-03

## Signal: Deposition Testimony Contradiction Mapper
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://brasstranscripts.com/blog/legal-deposition-contradiction-ai-prompt
- **Industry**: Legal
- **Role**: Litigation Associate / Trial Paralegal
- **Workflow step**: Manually reading 1,200-page deposition transcripts (8–14 associate hours per transcript) to find internal contradictions, inconsistencies across multiple witnesses, and deviations from prior sworn statements — then organizing findings by strategic importance for cross-examination
- **Proposed skill**: Given one or more deposition transcript(s) and optionally a set of prior sworn statements, identify internal contradictions and cross-witness inconsistencies, rank each by cross-examination value, and output a structured contradiction brief with exact page/line citations
- **Novelty rationale**: The task requires multi-document cross-referencing with strategic prioritization, not simple summarization; the ranking by cross-examination value requires legal reasoning about credibility impact, which generic AI prompts do not provide
- **Added**: 2026-06-03

## Signal: Loan Covenant Compliance Certificate Spreader
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.datagrid.com/blog/ai-underwriters-covenant-compliance-monitoring
- **Industry**: Finance
- **Role**: Credit Analyst / Portfolio Manager
- **Workflow step**: Collecting quarterly borrower financials in varied formats, manually rebuilding per-loan covenant ratio formulas (since each credit agreement defines terms like DSCR and LTV differently), and checking each ratio against breach thresholds — a process that "swallows entire workdays" per analyst
- **Proposed skill**: Given a credit agreement and a borrower's quarterly financial submission, extract the specific covenant definitions from the agreement, calculate the required ratios against the submitted financials, and produce a compliance certificate with pass/fail status and a breach-proximity alert for each covenant
- **Novelty rationale**: The skill must interpret contract-specific ratio definitions (not universal formulas) and apply them to ad-hoc financial data — this is a document-to-calculation pipeline that requires legal reading plus financial modeling, which no generic prompt achieves
- **Added**: 2026-06-03

## Signal: Stakeholder Interview Synthesis to MECE Recommendation Structure
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.lyssna.com/reports/research-synthesis/
- **Industry**: Consulting
- **Role**: Management Consultant (Analyst / Associate)
- **Workflow step**: After conducting 10–30 stakeholder interviews, spending several days organizing raw notes into themes, identifying MECE issue buckets, and translating findings into strategically actionable recommendations — with 39% of practitioners calling the insight-to-recommendation translation the most frustrating step
- **Proposed skill**: Given a set of stakeholder interview notes or transcripts, cluster themes into a MECE issue tree, flag contradictions across stakeholder groups, and draft a recommendation brief structured as hypothesis-supported findings mapped to the original client question
- **Novelty rationale**: The skill must impose MECE logical structure on qualitative data and produce hypothesis-driven outputs, not just thematic summaries — standard AI tools produce flat theme lists that still require consultant restructuring before they are deliverable
- **Added**: 2026-06-03

## Signal: E-Discovery Privilege Log Generator
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://dredyson.com/the-definitive-guide-to-running-local-llms-for-e-discovery-how-legaltech-teams-can-deploy-ollama-on-premises-for-faster-legal-document-review-pii-detection-and-privilege-log-automation-a/
- **Industry**: Legal
- **Role**: Litigation Paralegal / Discovery Associate
- **Workflow step**: Manually reviewing each flagged document from e-discovery productions to classify privilege basis, identify attorneys, characterize the legal advice sought, and write FRCP Rule 26(b)(5)-compliant log entries — described as "the most tedious, soul-crushing task in e-discovery," with automation cutting review time by roughly 40% in multi-district litigation
- **Proposed skill**: Given a set of flagged e-discovery documents, generate a structured privilege log with per-document entries covering privilege type, author/recipient attorney names, date, subject-matter description, and legal basis, formatted as a CSV or load file ready for review platforms
- **Novelty rationale**: The skill must apply FRCP Rule 26(b)(5) standards, distinguish work product from attorney-client privilege, and produce court-ready log language — generic AI prompts produce informal descriptions that fail opposing counsel scrutiny and require full attorney rework
- **Added**: 2026-06-03

## Signal: LBO Model Assumption Audit and Firm-Convention Adapter
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.returncatalyst.ai/blog/ai-lbo-model-automation
- **Industry**: Finance
- **Role**: Private Equity Associate / Investment Banking Associate
- **Workflow step**: After AI tools generate a first-pass LBO model from CIM inputs, associates manually audit every formula for logic errors (circular reference resolution, revolver edge cases), stress-test extreme scenarios, validate assumptions against sector benchmarks, and reformat the entire model to match the firm's proprietary modeling conventions — the remaining ~20% of model-build time that represents the highest-risk work
- **Proposed skill**: Given an AI-generated LBO model and a firm's stated modeling conventions, systematically audit circular references and debt schedule logic, generate a stress-test scenario matrix (revenue decline, margin compression, rate shock), flag assumptions deviating from sector benchmarks, and produce a model-review checklist with pass/fail status per convention
- **Novelty rationale**: The skill operates on the output of other AI tools rather than raw inputs — a second-order workflow gap no public prompt addresses — and requires financial modeling knowledge to evaluate formula logic and sector-specific benchmarking judgment
- **Added**: 2026-06-03

## Signal: Multi-Jurisdiction Regulatory Change to Client Impact Memo
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.whitecase.com/insight-alert/2026-horizon-scanning-what-general-counsel-and-company-secretaries-need-know-2026
- **Industry**: Legal
- **Role**: Compliance Attorney / Regulatory Counsel
- **Workflow step**: When new regulations are issued across multiple jurisdictions (e.g., EU AI Act, UK Employment Rights Act, SEC AI disclosure rules), compliance attorneys manually read each regulatory text, identify which client business units or contract provisions are affected, and draft tailored client impact memos — consuming days per regulatory update across a multi-jurisdictional portfolio
- **Proposed skill**: Given one or more regulatory update texts and a client's business description or contract portfolio, identify affected provisions and obligations, map each to the relevant client business unit or contract clause, and draft a structured impact memo with a prioritized action checklist and compliance deadline table
- **Novelty rationale**: The skill must perform two-sided legal reasoning — reading regulatory intent and mapping it against client-specific facts — producing a deliverable document rather than a general summary; generic AI produces flat regulation summaries that still require attorneys to perform the client-mapping step manually
- **Added**: 2026-06-03

## Signal: Quality of Earnings EBITDA Normalization Schedule
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://finance.yahoo.com/news/finsider-ai-launches-quality-earnings-195900205.html
- **Industry**: Finance
- **Role**: M&A Analyst / Transaction Advisory Associate
- **Workflow step**: During buy-side due diligence, manually reviewing 3–5 years of target financials to identify and categorize non-recurring items (owner compensation adjustments, one-time legal costs, COVID-era impacts), rebuild normalized EBITDA bridges line by line in Excel, and produce a QofE schedule — work that traditionally required teams of analysts over multiple weeks using statistical sampling
- **Proposed skill**: Given a target company's historical income statements and a list of flagged unusual items, classify each item as recurring or non-recurring with documented rationale, calculate an adjusted EBITDA bridge for each period, flag items requiring management confirmation, and output a formatted QofE normalization schedule with narrative justification per adjustment
- **Novelty rationale**: The skill must apply M&A quality-of-earnings judgment (not just accounting rules) to distinguish defensible adjustments from aggressive ones and produce a deal-room-standard schedule; Finsider.ai's product confirms the manual gap but requires full system integration — a prompt-based skill is accessible for single-deal use
- **Added**: 2026-06-03

## Signal: Competitive Benchmarking Data-to-Slide Synthesis
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://elevatedsignal.com/insights/competitor-benchmarking-guide/
- **Industry**: Consulting
- **Role**: Strategy Consultant / Business Analyst
- **Workflow step**: Spending an average of 32 hours per competitive analysis cycle manually pulling competitor metrics from disparate sources (annual reports, press releases, industry databases), normalizing definitions across companies, and reformatting findings into slide-ready comparison tables and insight callouts — consuming junior analyst capacity without adding strategic value
- **Proposed skill**: Given a set of competitor data extracts and a client's named benchmarking dimensions, normalize the data across sources, build a structured comparison table with variance callouts, identify the two to three most strategically significant gaps, and output a slide-ready benchmarking brief with a recommended narrative headline
- **Novelty rationale**: The skill must handle definition inconsistency across sources (e.g., different EBITDA margin definitions), apply strategic prioritization to select decision-relevant gaps, and produce output in consulting deliverable format — generic AI produces flat data tables that require consultant interpretation and reformatting before client use
- **Added**: 2026-06-03

## Signal: Playbook-Driven Contract Redline Applier
- **Type**: RESEARCH
- **Status**: DEPRIORITIZED
- **Strength**: High
- **Source**: https://spellbook.com/learn/contract-playbook
- **Industry**: Legal
- **Role**: In-House Counsel / Commercial Attorney
- **Workflow step**: After a negotiation playbook is defined (preferred language, fallback positions, walk-away floors per clause type), attorneys still manually apply those standards clause-by-clause when reviewing third-party paper — spending an average of 2 hours per NDA and proportionally more for MSAs and SaaS agreements — because generic AI redlines without knowledge of firm-specific standards, forcing lawyers to reconcile AI output against playbook rules manually
- **Proposed skill**: Given a contract in third-party paper format and a firm's negotiation playbook (preferred positions, acceptable fallbacks, and hard limits per clause type), systematically redline each relevant clause to match playbook standards, flag clauses requiring escalation beyond playbook authority, and output a tracked-changes document with a deviation summary table showing accepted, modified, and escalated positions
- **Novelty rationale**: The skill encodes the two-document reasoning that specialized platforms like Spellbook and DraftWise charge SaaS fees to provide — cross-referencing counterparty language against organizational standards and surfacing a structured deviation report — which generic AI prompts cannot do because they lack awareness of firm-specific risk thresholds and fallback hierarchies
- **Added**: 2026-06-04
- **Re-investigated 2026-12-12**: Re-checked per orchestrator request against the "Wall Street agent-orchestration / playbook-deviation-by-risk-tier" hypothesis. Finding: this signal is now MORE saturated than in June, not less. Public marketplace search turned up Anthropic's own official `anthropics/knowledge-work-plugins` contract-review/review-contract skill (clause-by-clause playbook deviation flagging + business-impact notes), plus community listings `vm0-ai/contract-redline`, `onewave-ai/contract-redliner`, `borghei/contract-review` (GREEN/YELLOW/RED risk severity — i.e. risk-tier flagging already implemented), `benchflow-ai/contract-playbook-review`, and `lawvable/contract-review-anthropic` (140 skills.sh installs) — six-plus specific, actively-listed skills, well past the 3+ saturation threshold. Vendor platforms (Icertis Vera Redline Agent, Workday Evisort "negotiation requirements") also ship this natively. Separately, the "playbook deviation flagging by risk tier" pattern search surfaced only generic finance-ops risk-tiering guidance (dollar thresholds/confidence floors for escalation in AP/AR, variance review) with no specific connection to contract redlining — it does not rescue this signal. **Remains DEPRIORITIZED**: saturated.

## Signal: Commercial Credit Memo Narrative Drafter
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://iacpm.org/wp-content/uploads/2025/03/IACPM-McKinsey-Gen-AI-Webinar-2025.pdf
- **Industry**: Finance
- **Role**: Commercial Banking Credit Analyst / Underwriter
- **Workflow step**: After spreading a borrower's financials, analysts manually write the narrative sections of the credit memo — company background, industry and sector outlook, financial performance commentary, and risk/mitigant discussion — a process that takes 4–8 hours per deal and constitutes the primary throughput bottleneck in commercial lending pipelines; IACPM-McKinsey research confirms only ~30% of North American FIs have implemented GenAI for this task despite 80% expecting to do so, citing unstructured data challenges and the need for auditable sourcing
- **Proposed skill**: Given a borrower's financial spread, credit agreement term sheet, and industry sector, draft each named narrative section of a commercial credit memo (company overview, ownership and management, industry analysis, financial performance, credit strengths and risks, mitigants, and recommendation) with citations to input data, flagging any section where source data is insufficient to support the narrative without analyst judgment
- **Novelty rationale**: The skill must write structured, bank-standard narrative across multiple distinct sections with grounded citations — not a general summary — and must flag gaps where analyst judgment is required rather than hallucinating unsupported conclusions; this mirrors what bank-specific AI deployments at global institutions achieve but is not accessible via any public prompt skill
- **Added**: 2026-06-04

## Signal: Patent Office Action Response Drafter
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.deepip.ai/blog/ai-native-patent-practice-workflows
- **Industry**: Legal
- **Role**: Patent Attorney / Patent Agent
- **Workflow step**: When the USPTO issues an Office Action (rejection or objection), patent practitioners manually reconstruct the claim-prior art mapping from scratch — reading the examiner's rejection arguments, identifying each cited prior art reference, locating the specific claims and limitations at issue, and drafting arguments distinguishing the invention from the cited art — a process that takes 8–15 hours per response and is described as "repetition without accumulation" because the same reasoning must be rebuilt each time without carry-over from prior prosecution history
- **Proposed skill**: Given a USPTO Office Action (with examiner rejection arguments and cited prior art references) and the pending claims, identify each rejection ground and its cited basis, map the claimed limitations against the cited art, draft a structured response distinguishing the claims with legal argument and claim amendment recommendations where necessary, and produce a first-draft response brief organized by rejection type (102 anticipation, 103 obviousness, 112 written description)
- **Novelty rationale**: The skill must apply patent prosecution legal reasoning — distinguishing claims from prior art under 35 U.S.C. 102/103/112 — and produce court-standard argument structure; existing AI tools (Patlytics, DeepIP) provide this at SaaS platform cost, but no public prompt skill makes this reasoning accessible for single-matter use without platform subscription
- **Added**: 2026-06-04

## Signal: Pitchbook Comparable Companies Commentary Writer
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.auxi.ai/blog/ai-in-investment-banking-pitchbooks-generation
- **Industry**: Finance
- **Role**: Investment Banking Analyst
- **Workflow step**: After pulling trading comps data and building the comps table, analysts manually write the strategic narrative for the comparable companies section — selecting the peer set rationale, flagging outliers, contextualizing multiples against the target's specific business mix, and drafting the 3–5 insight callouts that accompany the table — work that requires domain judgment and takes 2–4 hours per section; AI tools automate the data pull and table formatting but leave the interpretive narrative entirely to the analyst
- **Proposed skill**: Given a completed comparable companies data table (peer names, metrics, multiples) and a target company description, draft the peer set rationale explaining inclusion/exclusion decisions, identify and explain outlier observations, contextualize the implied valuation range against the target's specific business characteristics, and produce slide-ready commentary callouts formatted for insertion into a pitchbook comps page
- **Novelty rationale**: The skill addresses the interpretive, judgment-heavy layer that sits above formatted comps data — the "why these peers, what do these multiples mean for this specific target" reasoning that distinguishes a senior banker's narrative from a junior analyst's raw table; this analytical translation step is explicitly identified as the remaining manual bottleneck after AI handles formatting and data aggregation
- **Added**: 2026-06-04

## Signal: Post-Merger Integration Workstream Status Synthesizer
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.haptiq.com/post/ai-platforms-for-post-merger-integration-from-roll-ups-to-operational-integration
- **Industry**: Consulting
- **Role**: PMO Consultant / Integration Manager
- **Workflow step**: During post-merger integration, PMO consultants spend 6–10 hours per week manually collecting status updates from 20–50 workstream leads across HR, IT, finance, operations, and legal tracks, reconciling inconsistent RAG statuses, identifying at-risk milestones, and producing the weekly executive steering committee dashboard — a process that requires judgment about which risks are truly critical and which status updates are overly optimistic, but that current enterprise AI tools handle only at full-system integration cost
- **Proposed skill**: Given a set of workstream status updates (in varied free-text or template formats from individual track leads), normalize each to a consistent RAG status with defined criteria, identify cross-workstream dependencies at risk, flag milestones where self-reported status appears inconsistent with described blockers, and produce a structured executive steering committee dashboard with a prioritized escalation list and recommended discussion agenda
- **Novelty rationale**: The skill must impose consistent criteria on subjective self-reported statuses, detect optimism bias in status descriptions, and produce a prioritized escalation view — analytical moves requiring PMO judgment that raw consolidation tools skip; enterprise platforms (Haptiq, Amafi.ai) provide this at platform cost, but no prompt skill addresses it for consultants working lean on single-integration mandates
- **Added**: 2026-06-04

## Signal: GenAI-Interaction Litigation Hold Scoping Memo
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Design-attempts**: 3
- **Strength**: High
- **Source**: https://www.gibsondunn.com/wp-content/uploads/2026/03/Cox-Your-AI-Prompts-Arent-Thinking.-Theyre-Documents-the-Other-Side-Will-Ask-For.-Corporate-Counsel-3.6.26.pdf ; https://www.reedsmith.com/our-insights/blogs/drug-and-device-law/46576/guest-post--think-before-you-prompt-what-recent-case-law-tells-us-about-privilege-work-product-and-your-ai-interactions/ ; https://www.cliffordchance.com/insights/resources/blogs/talking-tech/en/articles/2026/12/ai-communications-in-litigation-is-your-document-hold-ready.html
- **Industry**: Legal
- **Role**: In-House Counsel / Litigation Associate (litigation hold issuance and scoping)
- **Workflow step**: When a litigation hold is triggered, counsel must now decide whether and how to name generative-AI tools (enterprise and consumer), chat logs, prompts, and outputs as a custodian/data category — 2026 commentary calls this newly mandatory ("a hold that doesn't name them is deficient... can risk sanctions"), but existing hold-notice workflows don't address it because case law is actively splitting on treatment depending on who created the prompt: Tremblay v. OpenAI protected counsel-directed prompts as opinion work product; United States v. Heppner found a pro se defendant's AI-generated documents unprotected; Morgan v. V2X and Warner v. Gilbarco took a more protective view of party AI use; Conservation Law Foundation v. Shell Oil held a testifying expert's prompts discoverable as methodology
- **Proposed skill**: Given matter facts (parties, claims, known AI tools in use — enterprise vs. consumer — and who used them: counsel, employees, or testifying experts), draft a litigation hold notice that explicitly scopes AI prompts/outputs/chat logs as a custodian data category, flag which prompt-creator categories likely qualify for work-product protection versus which are likely discoverable under the current case-law split, and produce a custodian-and-tool coverage checklist citing the controlling/persuasive 2026 rulings
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, mcpservers.org, and claudeskills.info for "legal-hold"/"litigation-hold" skills — found Anthropic's own `claude-for-legal/legal-hold` and `mukul975/litigation-hold-mgmt`, both of which handle generic hold issuance/tracking/release but do not address the AI-prompt-as-custodian-data scoping question or the counsel-vs-party-vs-expert privilege distinction that 2026 case law has made a live, unsettled issue; this is a narrow, timely legal-reasoning layer on top of an otherwise-commoditized hold-notice-drafting step, not covered by any existing listing
- **Added**: 2026-12-12

## Signal: Pre-Publication Case-Study and Citation Verification Gate for Consulting Deliverables
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://oecd.ai/en/incidents/2026-06-12-b883 ; https://www.emarketer.com/content/ai-hallucinations-spark-trust-crisis-consulting-firms ; https://www.theregister.com/ai-and-ml/2026/06/12/kpmgs-ai-report-turns-into-a-demo-of-ai-hallucinations/5255029 ; https://gptzero.me/news/investigations-kpmg/
- **Industry**: Consulting
- **Role**: Management Consultant / Thought-Leadership Author / Engagement QA Reviewer
- **Workflow step**: Before a client-facing deliverable (board deck, thought-leadership report, benchmarking study) ships, someone must verify every named-company case study, statistic, and citation an AI tool helped draft — a step KPMG's October 2025 agentic-AI report shows firms are skipping: GPTZero found only 5 of 45 citations accurate, with fabricated case studies attributed to UBS, NHS, and Transport for London that forced a public withdrawal and, per eMarketer, sparked a "trust crisis" across the consulting industry
- **Proposed skill**: Given a drafted consulting deliverable (report, deck narrative, or client memo) containing named-company claims, statistics, and citations, extract every verifiable factual assertion, check each named-company/case-study claim and numeric citation against the source material actually provided, flag any claim with no traceable source or a source/claim mismatch as "unverified — do not publish," and produce a verification log (claim, source, status, reviewer action needed) suitable for a QA sign-off before client delivery
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and claudskills.com for citation/fact-check skills — found several (`jamditis/claude-skills-journalism` source-verification and fact-check-workflow, `boom5426` claim-source-verification, various "fact-checker" skills), but all are scoped to journalism or academic-citation checking (publication claims, paywalled-source handling, metadata errors), not to the failure mode that burned KPMG: fabricated named-company case studies and misattributed statistics inside a professional-services deliverable, where client-confidentiality and named-logo case-study risk differ from a news article's sourcing problem; no listing targets consulting-deliverable QA specifically
- **Added**: 2026-12-12

## Signal: CECL Qualitative Overlay (Q-Factor) Documentation Narrative Drafter
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.claconnect.com/en/resources/blogs/financial-services/cecl-in-a-volatile-rate-environment-critical-governance-considerations ; https://www.pcbb.com/bid/2026-06-23-cecl-turning-interest-rate-volatility-into-a-governance-check ; https://www.abrigo.com/blog/document-defend-cecl-qualitative-factors/
- **Industry**: Finance
- **Role**: Bank Credit/Allowance Analyst (CECL) / ALLL Committee Support
- **Workflow step**: After the quantitative CECL model output is produced, analysts must manually document and defend each qualitative factor ("Q-factor") overlay adjustment — writing the narrative that ties each adjustment to a specific economic/portfolio driver and forecast — because, per 2026 practitioner commentary, this documentation "continues to drive exam and audit findings," with common gaps being narrative-only support that doesn't unpack the "why" behind the number or reconcile to the forecast actually used
- **Proposed skill**: Given a bank's quantitative CECL model output, a list of proposed qualitative factor adjustments, and the supporting economic/portfolio data cited for each, draft an examiner-ready Q-factor narrative for each adjustment that states the specific driver, ties the adjustment magnitude to the cited data (flagging any adjustment where the stated rationale doesn't support the magnitude), and compiles a documentation package addressing the gaps regulators and auditors flag most (narrative-only support, forecast mismatch, undocumented magnitude rationale)
- **Novelty rationale**: Re-checked skills.sh, claudemarketplaces.com, agent37.com, and skilldb.dev (2026-12-13). Found two loosely-related listings — skills.sh's "credit-risk-assessment" (open-gitagent/enterprise-skills) and claudskills.com's "Managing Loan Loss Provisioning" — both broader end-to-end CECL/ACL estimation skills (segmentation, model methodology, macro forecast integration, aggregation) where Q-factors are one step producing a "Qualitative Factor Matrix" (direction/bps/rationale) plus a single whole-allowance provision narrative. Neither drafts a per-adjustment, examiner-ready narrative that reconciles the forecast horizon cited in each Q-factor to the one the quantitative model actually used, or flags magnitude-vs-rationale mismatches and double-counting against the model's own inputs — the specific exam/audit gap this skill targets. Fewer than 3 close matches found; differentiation is the narrow per-factor narrative + forecast/magnitude/double-counting audit, not broader ACL estimation. Also distinct from the published loan-covenant-compliance-spreader (covenant compliance, not allowance methodology) and commercial-credit-memo-narrative-drafter (deal-level underwriting narrative, not portfolio-level CECL Q-factor documentation)
- **Added**: 2026-12-12

## Signal: Post-2026-Rule MRA Remediation Response Letter Drafter
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: High
- **Source**: https://www.occ.gov/news-issuances/news-releases/2026/ppm-5400-11.pdf ; https://occ.gov/news-issuances/bulletins/2026/bulletin-2026-41.html ; https://www.morganlewis.com/pubs/2026/10/occ-fdic-implement-significant-policy-changes-covering-mras-and-unsafe-or-unsound-practices ; https://www.federalregister.gov/documents/2026/09/01/2026-17823/unsafe-or-unsound-practices-matters-requiring-attention
- **Industry**: Finance
- **Role**: Bank Chief Compliance Officer / Regulatory Affairs Counsel
- **Workflow step**: The OCC's revised MRA manual (PPM 5400-11) and the OCC/FDIC joint final rule (effective Nov 2, 2026) narrowed Matters Requiring Attention to "substantive violations" and removed the prior "sustainability" assessment period before closure, and the FDIC began replacing "Matters Requiring Board Attention/Supervisory Recommendations" with MRAs on exams issued after Aug 31, 2026 — compliance teams must now manually re-learn and apply this changed standard every time they draft a bank's response/remediation letter to an examiner's MRA (arguing substantive-vs-technical classification where relevant, laying out a remediation plan that meets the new closure criteria, and tracking validation evidence), with no existing tooling adapted to the new standard
- **Proposed skill**: Given an examiner's MRA citation (or draft finding) and the bank's internal remediation facts, draft a structured MRA response letter that (a) assesses and states whether the underlying issue meets the new "substantive violation" threshold (nature, duration, frequency, severity) where a legal-violation MRA is at issue, (b) lays out a remediation plan and timeline meeting the no-sustainability-period closure standard, (c) identifies the validation evidence needed to support closure, and (d) flags ambiguous classification calls for compliance-officer judgment rather than asserting them outright
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and skilldb.dev for "MRA response," "matters requiring attention," and "exam response" skills and found zero listings; this is a regulatory-process skill tied to a rule change that took effect within the last quarter (final rule Aug 27, 2026, effective Nov 2, 2026), so no generic prompt or existing public skill has caught up to the new standard yet — distinct from the already-published regulatory-change-client-impact-memo (which maps new regulation to a law firm's external client impact, not a bank's own first-person examiner response)
- **Added**: 2026-12-12

## Signal: Salesforce Opportunity-to-Invoice Reconciliation for Ramped and Discounted Deals
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Design-attempts**: 3
- **Strength**: Medium
- **Source**: https://www.outreach.ai/resources/blog/hidden-cost-disconnected-revenue-systems ; https://www.definite.app/blog/startup-revops-analytics ; https://getlago.com/blog/ai-for-revops
- **Industry**: Technology
- **Role**: RevOps Manager / Sales Finance Analyst
- **Workflow step**: Each month, reconciling Salesforce closed-won opportunity values against billing-system invoices where deals include ramp schedules, multi-year discounts, and credits. The CRM shows one contract value while billing invoices a different amount, and the RevOps manager manually acts as the join between the two systems, normalizing metric definitions (ARR vs. booked vs. invoiced) before the number can be trusted. Vendor sources (Outreach, Definite, Lago) describe the gap; they do not provide a working reconciliation procedure.
- **Proposed skill**: Given a Salesforce opportunity/order export and a billing-system invoice or subscription export, join records on a stated key (account plus contract ID), decompose each deal into its ramp periods, discount and credit lines, flag every opportunity where contracted and invoiced values diverge with the variance attributed to a specific cause (ramp timing, discount not applied, credit, unbilled line), and label any unmatched record or inferred join as `[NEEDS REVIEW]` rather than forcing a match
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and claudeskills.info. The Stripe Revenue Reconciliation Agent reconciles Stripe charges, refunds, and payouts only, with no Salesforce side. agreement-reconciliation compares a PSA against Xero/QuickBooks, not CRM opportunities. Deal-desk skills (alirezarezvani, ooligo) operate pre-signature on quote pricing and do not reconcile post-sale invoices. No listing joins Salesforce opportunities to invoices with ramp and credit normalization, so the step is not saturated
- **Added**: 2026-12-13
- **Test attempt 1 (2026-12-13): FAIL** — see `skills/technology/opportunity-invoice-reconciler/tests/result.md` for the quality-auditor's full report. Root causes to fix on redesign: (1) README example output mislabels the Falcon Freight Corp INV-30299 row as "Confirmed" when its blank Contract ID makes it an inferred join — must show Match Status "Inferred" with a `[NEEDS REVIEW: inferred join ...]` flag; (2) SKILL.md Step 2 ("open ambiguity" for two billing candidates) contradicts Step 5 ("Duplicate / overbilled" for identical account+Contract ID+period+charge) — add a carve-out so identical-key duplicates go to Step 5 and ambiguity is reserved for candidates differing in period/amount/Contract ID; (3) Section III has no rule for unquantifiable items (unclear ramp alignment, currency mismatch, unmatched records) — specify they tally under their flag category and gross variance shows "not computable" rather than $0, plus an Unresolved/ramp-alignment tally row; (4) citations aren't structurally enforced — add a Source column to the Section II template and extend the citation rule to contract clause references (e.g. "Section 3.2") in discount/ramp terms; (5) nits: source the README's "4–8 hours" time-saved claim, and state in Step 3 how one-time fees are handled within a ramp period.
- **Test attempt 2 (2026-12-13): FAIL** — see `skills/technology/opportunity-invoice-reconciler/tests/result.md` for the quality-auditor's full report. All 5 attempt-1 root causes were confirmed genuinely fixed. One new blocking defect found (Scenario 2, Park Avenue Consulting): Step 2's "open ambiguity" rule (reserved for candidates differing in period/amount/Contract ID) still catches same-account/same-Contract-ID/same-period billing records that merely differ in amount (INV-44520 base $100,000 + INV-44521 amendment $45,000) — this conflicts with Step 4's sum-of-invoices rule and Step 5's Unrecorded contract change, so the $45,000 amendment line may never get a reliable cause or Section III row. Fix for next redesign: in SKILL.md Step 2 and the README prompt, state that billing records sharing Account + Contract ID and overlapping the period are summed under Step 4 as period components, not treated as match candidates; reserve ambiguity for records that cannot be attributed to a single Contract ID or period; add that an amendment/expansion/true-up line with no Salesforce record is a Step 5 Unrecorded contract change. Also address 3 non-blocking nits: give "Unresolved / ramp-timing unclear" precedence over generic "Unresolved" in Step 5 cause ordering when both could apply; fix the README Lumen example's "Jan–Dec 2026" label (source dates are 2026-01-15 to 2027-01-14); relabel the README time-saved figure as the designer's estimate, not a "practitioner estimate," since no practitioner source is cited. This is the 2nd of 3 max design attempts — one redesign attempt remains before DEPRIORITIZED.
- **Test attempt 3 (2026-12-14): PASS** — see `skills/technology/opportunity-invoice-reconciler/tests/result.md` for the quality-auditor's full report (appended as a new section, prior attempt history preserved). All 9 criteria passed on both scenarios, including the Scenario 2 Park Avenue amendment case that broke attempt 2 — the old conflicting "differ in amount → open ambiguity" sentence was confirmed fully removed, and the $45,000 amendment line now resolves to "Unrecorded contract change" rather than open ambiguity. No new defects found. Ready for Phase 6 (Publish).
- **Published 2026-12-14**: committed and pushed as commit `ae4becb`, announced via GitHub Discussion https://github.com/Xeebs/grimoire/discussions/24, logged in `pipeline/published.md`.

## Signal: Expert Network Call Transcript MNPI Screening Before Synthesis
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Design attempts**: 3 of 3 max (last allowed attempt) — Attempt-3 design completed 2026-12-14 by skill-designer, fixing the attempt-2 FAIL. Root cause: SKILL.md Step 2's sponsor-linked category had no public/non-public test for trial-design content, so turn 6 (general, publicly-consistent trial design/endpoint statement) could be flagged or inconsistently resolved. Fix applied: narrowed the bullet to non-public company-specific internals; added an explicit Carve-out sub-block (general trial design/endpoint/comparator/population/mechanism stated in general terms, consistent with public registration, is not flagged even via a named/restricted sponsor); added a "Still flagged" sub-block for non-public execution/timing detail; added a Mixed-turns rule (flag only the non-public clause, not the whole turn); added a Genuine-uncertainty rule (mark `[NEEDS REVIEW]`/Ambiguous rather than resolving silently). Mirrored in README.md Step 2/Rules, plus a new negative example (turn-6-style passthrough contrasted with flagged turn 10). tests/scenario-1.md and tests/scenario-2.md were not modified. **Phase 5 (Test) result 2026-12-14: PASS.** quality-auditor ran a full fresh re-run against both scenarios (ignoring the stale attempt-2 result.md): scenario 1 9/9 criteria pass, scenario 2 9/9 criteria pass, including the specific attempt-2 failure point (turn 6 now correctly passes through unflagged via the new Carve-out). Full report in `skills/finance/expert-call-mnpi-screener/tests/result.md`. Ready for Phase 6 (Publish).
- **Strength**: Medium
- **Source**: https://www.alpha-sense.com/blog/product/expert-insights-compliance ; https://glg.com/how-we-help/transcript-compliance ; https://www.proskauer.com/insights/get-pdf/29155
- **Industry**: Finance
- **Role**: Investment Research Associate / Expert Network Analyst (with compliance review)
- **Workflow step**: After an expert call is transcribed, a compliance-facing reviewer must read the full transcript to find segments that may contain material non-public information (unreleased financials, pending deals, internal product timing, non-public customer metrics) before any excerpt is synthesized into a research note or shared. GLG and AlphaSense describe this as a human-run review team; Proskauer notes that AI transcription turns ephemeral calls into permanent records. No public skill performs this flagging step as a documented pre-synthesis gate.
- **Proposed skill**: Given an expert call transcript and the expert's disclosed affiliation and employer-restriction list, scan each speaker turn for MNPI indicators (non-public financial figures, undisclosed deal or M&A references, unreleased product or timing details, internal headcount or customer data), mark each hit as `[NEEDS REVIEW: possible MNPI - line N]` with the quoted segment, produce a synthesis-safe excerpt set with flagged segments removed and logged, and output a compliance hold log. The skill must state explicitly that it is a triage aid and does not make a legal MNPI determination
- **Novelty rationale**: Checked skills.sh, claudskills.com, and claudepluginhub. Redaction skills exist (Podium call-transcript pipeline, Fireflies data-handling) but target PII, not MNPI, and none provides a hold log or affiliation-aware triage. The only MNPI-aware tooling found is vendor-run compliance review (AlphaSense, GLG), so a skill that applies the same triage pattern to a single transcript is not saturated
- **Added**: 2026-12-13

## Signal: SDR-to-AE Handoff Packet Completeness Check Against Qualification Criteria
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.default.com/post/how-to-automate-the-sdr-to-ae-handoff-process
- **Industry**: Technology
- **Role**: SDR Manager / RevOps Manager
- **Workflow step**: Assembling and validating the SDR-to-AE handoff packet (trigger, ownership-transfer moment, required qualification fields, call notes) and confirming each required field is populated against the team's written definition of "qualified" before the AE accepts the meeting. Vendor guidance (Default, Rework, Apollo, Boomi) says notes are often written after the meeting is booked, and that automation "just speeds up bad meetings" when the definition of qualified varies by SDR.
- **Proposed skill**: Given an SDR call transcript, CRM activity export, and the team's qualification rubric, draft the handoff packet, mark each required field as populated, inferred, or missing with `[NEEDS REVIEW]` flags, cite the transcript timestamp or CRM record for each value, and output an accept/return recommendation for the AE.
- **Novelty rationale**: Saturation check: searched skills.sh and claudemarketplaces.com for SDR/AE handoff skills. The only close match is a generic RevOps lifecycle skill (coreyhaines31/marketingskills/revops, mirrored on skills.sh, claudemarketplaces, claudepluginhub) that assigns SQL and Opportunity stages to roles and mentions handoff SLAs, but does not draft a packet or validate required fields against a rubric. No dedicated SDR-to-AE handoff packet skill was found on any searched marketplace. Vendor products (Apollo, Boomi, Default, Taskade) address this as workflow automation, not as a citable field-level validation. Not saturated. Evidence is vendor-sourced; a practitioner-level corroboration would raise this to High.
- **Added**: 2026-12-13
- **Test attempt 1 (2026-12-15): PASS** — see `skills/technology/sdr-ae-handoff-packet-auditor/tests/result.md` for the quality-auditor's full report. All 10 criteria passed on both scenarios (Brightline Fulfillment: Return recommendation naming Authority and Timeline gaps; Vertex Cloud Analytics: Escalate recommendation with a flagged Budget conflict), README portability passed, and the auditability gate passed on both checks. Non-blocking defects noted for future revision: no taxonomy slot for conflicting sources (Budget), Timeline's "Inferred" definition can conflict with the rubric's own urgency bar, no rule for stated-but-conditional dates, subjective "no pass bar" trigger when the rubric gives questions not bars, an example output inconsistency (CRM-only Timeline marked Inferred contradicts the CRM-Populated rule), and easily-confused lowercase placeholder tokens in the README. None of these blocked the PASS verdict. Ready for Phase 6 (Publish).
- **Published 2026-12-15**: committed and pushed as commit `5eb84a7`, announced via GitHub Discussion https://github.com/Xeebs/grimoire/discussions/26, logged in `pipeline/published.md`.

## Signal: AI-Use Verification Log for Client-Facing Legal Work Product
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.thomsonreuters.com/en/institute/future-of-professionals-2026/report
- **Industry**: Legal
- **Role**: Litigation Associate / Practice Group Knowledge Manager
- **Workflow step**: Before a brief, memo, or discovery response leaves the firm, recording which statements were AI-drafted, which authorities or record cites were independently checked, and who approved them. The Thomson Reuters 2026 Future of Professionals findings report that 47% of professionals hold responsibility for AI-assisted work while about two in five lack professional-grade systems to support it, and that a third of lawyers, accountants and compliance staff use unapproved AI tools.
- **Proposed skill**: Given a draft legal work product and its source list, produce a verification log that lists each AI-drafted assertion with its cited authority or record section, marks any citation not matched to a supplied source as `[NEEDS REVIEW: unverified citation]`, and emits a reviewer sign-off block without asserting verification that was not performed.
- **Novelty rationale**: Saturation check: skills.sh and claudemarketplaces.com returned citation-checking and brief-review skills, but none that produce a per-assertion verification log with a reviewer sign-off block for matter-file retention. The step is governance-oriented rather than drafting-oriented, and the existing published legal skills cover drafting and extraction, not verification records. Caveat: the source is a vendor report that sells the remedy (Fiduciary Grade AI), so this is scored Medium pending a second independent source on the accountability gap.
- **Added**: 2026-12-13
- **Design attempts**: 2 of 3 max. Attempt-1 test FAIL (2026-12-16, see `skills/legal/ai-assertion-verification-log-builder/tests/result.md`). Both scenarios passed all planted-gap criteria (unverified citation, partial pin-cite match, unspecified provenance, no-citation claim, sign-off counts) and README portability passed. Blocking failure: SKILL.md Step 4 matches a citation/record reference against the source list but never reconciles a figure the draft states about that reference (e.g. "340 pages" for a Bates range that actually spans 341 numbers inclusive) — the row is marked Matched/Confirmed with no flag. Fix needed: add a reconciliation sub-step to Step 4 that marks a non-reconciling figure `[NEEDS REVIEW: draft figure does not reconcile with source-list entry]` and bars Confirmed status on any row with an open reconciliation flag; add this as a new criterion to scenario-2.md; re-run both scenarios after the fix. Non-blocking notes: define how record references without a pin/Bates are classified; require Step 1 to state the scope of the draft supplied; add the Step 1 paragraph to the README example.
- **Design attempt 2 (2026-12-16)**: skill-designer re-spawned with attempt-1 failure notes. SKILL.md Step 4 split into 4a (existence/pin match, plus a new explicit "Partially matched — no pin cite in draft to confirm against" status for the non-blocking ambiguous case) and 4b (new reconciliation sub-step: recompute any draft-stated figure derivable from the matched source-list entry; non-reconciling figures get `[NEEDS REVIEW: draft figure does not reconcile with source-list entry — draft states X; source implies Y]` without asserting the draft is wrong). New bar rule added after Step 5: a row with an open reconciliation flag can never read plain "Confirmed," even with a matching independent-check note — it reads "Confirmed per [note], pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]" and counts as outstanding, not Confirmed, in every summary/sign-off count. Step 1 rewritten to require stating what portion of the document was actually supplied. README.md mirrored throughout, with its example output rebuilt to include the previously-missing Step 1 input-scope paragraph and a worked reconciliation-flag row. Per instructions, `tests/scenario-1.md` and `tests/scenario-2.md` were left unmodified — the existing scenario-2 "340 pages" input already exercises the fix.
- **Phase 5 re-test result (2026-12-16): FAIL (attempt 2 of 3, design-attempt count now 2)** — see `skills/legal/ai-assertion-verification-log-builder/tests/result.md`. The quality-auditor found the attempt-2 design fix itself works correctly: Step 4b now recomputes the Bates span (1221 − 881 + 1 = 341) against the draft's "340 pages" and correctly flags the row `[NEEDS REVIEW: draft figure does not reconcile ...]`, barred from plain Confirmed per Step 5. Scenario 1 passed all 7 criteria; README portability and auditability passed. The FAIL is caused by `tests/scenario-2.md`'s expected-output criteria, which were written for the pre-fix (attempt-1) behavior and now contradict the correct, fixed skill output: (1) the criterion requiring ¶4 to read plain "Confirmed per Priya's note" must instead require "Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]"; (2) the "2 of 5 confirmed" summary/sign-off count criteria must become "1 confirmed, 4 outstanding (including 1 open reconciliation flag)"; (3) the Step 1 criterion requiring the log to state markers cover "the full document" must be reworded, since the scenario-2 input is only ¶3–¶7 and the skill correctly declines to claim full coverage. **No further changes to SKILL.md or README.md are needed or wanted for this item** — only `tests/scenario-2.md`'s criteria need revision per result.md's Failure Notes, then both scenarios must be re-run in full. `current_phase` set back to `IDEATE` per the Phase 5 protocol so the next firing's skill-designer invocation picks this up with the failure notes attached; the skill-designer (or whoever handles that firing) should treat this as a test-scenario correction, not a redesign, and leave SKILL.md/README.md untouched before advancing to Phase 5 re-test (attempt 3 of 3 — final allowed attempt).

**Design attempt 3 prep (2026-12-16)**: skill-designer re-spawned per the above, scoped to a test-scenario correction only. `tests/scenario-2.md`'s Expected Output Criteria revised to match the skill's correct, fixed behavior: Step 1 criterion now requires stating ¶3–¶7 were supplied / ¶1–¶2 were not (no full-document claim); ¶4 criterion now requires `Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]` rather than plain Confirmed, counted as outstanding; summary-counts criterion now requires 1 confirmed / 4 outstanding (including 1 open reconciliation flag) rather than "2 of 5 confirmed"; sign-off criterion now requires "1 of 5 confirmed; 4 outstanding, including the ¶4 reconciliation flag." The ¶5 partial-match, ¶6 characterization-flag, ¶7 unverified-citation, no-spillover, and merits-scope criteria were left unchanged (already correct per result.md). `SKILL.md`, `README.md`, and `tests/scenario-1.md` were not modified.

**Phase 5 re-test result (2026-12-16): PASS (attempt 3 of 3, final allowed attempt)** — see `skills/legal/ai-assertion-verification-log-builder/tests/result.md`. quality-auditor ran a full fresh re-test of both scenarios from scratch. Scenario 1: all 8 criteria pass. Scenario 2: all 10 revised criteria pass, including the key reconciliation check (¶4's "340 pages" vs. Bates VAN-00881–VAN-01221 = 341 pages, correctly flagged `[NEEDS REVIEW: unresolved reconciliation flag]` and counted as outstanding, not Confirmed; totals read 1 confirmed / 4 outstanding; sign-off reads "1 of 5 confirmed; 4 outstanding, including the ¶4 reconciliation flag"). README portability and auditability both pass. **Status**: TESTING. Ready for Phase 6 (Publish).

**Published 2026-12-16** — publisher subagent ran the final quality gate (confirmed PASS verdict and all 6 CLAUDE.md quality criteria, including Auditability, per `tests/result.md`), committed and pushed the skill to `Xeebs/grimoire main` (commit `ebe069b`), and opened the Announcements discussion at https://github.com/Xeebs/grimoire/discussions/27. Logged to `pipeline/published.md`. **Status**: PUBLISHED.

## Signal: Capital Call Notice Tie-Out to Administrator Ledger and LPA Pro-Rata Shares
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.v7labs.com/blog/portfolio-reconciliation
- **Industry**: Finance
- **Role**: Fund Controller / Fund Accountant (Private Equity or Private Credit)
- **Workflow step**: Tying each LP's capital call notice amount, pro-rata share, and due date to the fund administrator's ledger and the LPA allocation terms before notices are issued. V7 Labs describes a separate document-layer check that verifies figures in call notices and LP statements match administrator records, and Broadridge notes that manual entry errors scale with volume.
- **Proposed skill**: Given a capital call schedule, the LPA allocation and side-letter terms, and the administrator's investor ledger export, compare each LP line item, flag variances above a stated tolerance as `[NEEDS REVIEW]` with the LPA section or side-letter clause that governs the difference, and never resolve a variance by assumption.
- **Novelty rationale**: Saturation check: skills.sh and claudemarketplaces.com return capital call notice drafting skills (claudskills.com "Capital Call Notice", "Managing Capital Call Processes") and waterfall calculators, plus a general reconciliation skill (anthropics/knowledge-work-plugins). None of the listings found performs an LP-by-LP tie-out of notice amounts against administrator ledger data and LPA pro-rata terms with variance flagging. Drafting is saturated; the tie-out step is not. Commercial vendors (Carta, Allvue, Next Matter) address the step as proprietary software, which supports demand but not a free skill equivalent. Scored Medium: no independent practitioner account of the failure was found.
- **Added**: 2026-12-13
- **Test attempt 1 (2026-12-16): PASS** — see `skills/finance/capital-call-tie-out-auditor/tests/result.md` for the quality-auditor's full report. Scenario 1 (Brightwater, Larkspur side letter referenced but not provided): 9/9 criteria pass, with Larkspur correctly flagged `[NEEDS REVIEW: side letter referenced but not provided]` rather than certified TIE despite matching arithmetic. Scenario 2 (Cascade, ambiguous allocation basis + discretionary default reallocation + side-letter cap): 7/7 criteria pass, including the §1.1/§4.1 Commitment-definition ambiguity surfaced with both readings computed, the Esker Road discretionary-reallocation flag under §9.4, and the correctly-computed and cited Priya Family Trust $167,000 side-letter cap breach. README portability and the auditability gate both pass. One non-blocking design note for future revision: SKILL.md Section 4's fund-level reconciliation template has no explicit instruction for a total that ties only because it still includes an LP line already flagged wrong elsewhere — did not cause a failure here, but worth making explicit later. Ready for Phase 6 (Publish).
- **Published (2026-12-16)**: Committed and pushed to `Xeebs/grimoire main` as commit `2b9caed`. GitHub Discussion announcement: https://github.com/Xeebs/grimoire/discussions/28.

## Signal: Sales Commission Statement Tie-Out to Plan Version in Effect at Close
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Strength**: Medium
- **Source**: https://www.quotapath.com/blog/commission-cost-finance/
- **Industry**: Technology
- **Role**: Sales Compensation Analyst / RevOps Manager
- **Workflow step**: Validating each rep's monthly commission statement line by line against the comp plan version in effect on each deal's close date, including split-credit allocations, commissionable-status flags, and deals closed in the CRM but not yet commissionable. Practitioners report a single rep dispute costing 2–10 hours across Finance, RevOps, payroll, and the manager, with a typical trace going rep to manager to RevOps to spreadsheet, taking about two days.
- **Proposed skill**: Given a commission plan document with version effective dates, a CRM closed-won export with split-credit fields, and the commission statement for one rep or period, recompute each deal's credit against the plan version in force at close date, mark each line as matched, variance, or unresolvable with `[NEEDS REVIEW]` and the plan clause cited, and draft the dispute-response explanation for the rep.
- **Novelty rationale**: Commission platforms (CaptivateIQ, Everstage, Fullcast) market this as software, not as a portable reasoning skill. Existing GTM skills cover handoffs and battlecards, not comp-statement audit. The plan-version-at-close-date logic and clause-cited dispute drafting are the specific undercovered moves.
- **Added**: 2026-12-13
- **Test attempt 1 (2026-12-16): PASS** — see `skills/technology/commission-plan-version-tie-out-auditor/tests/result.md` for the quality-auditor's full report. All 10 criteria passed on both Scenario 1 (Fernwood Analytics, v2.3→v2.4 cutover, boundary-date deal, bad 90% split) and Scenario 2 (Lintel Cloud, blank-invoice deal, CRM deal missing from statement). Quality Bar gate passed. Ready for Phase 6 (Publish).

## Signal: Portfolio Company KPI Definition Normalization and GL Tie-Out for LP Reporting
- **Type**: RESEARCH
- **Status**: PUBLISHED
- **Design attempts**: 3 of 3 max
- **Strength**: Medium
- **Source**: https://www.getaleph.com/blog/private-equity-ai-building-blocks
- **Industry**: Finance
- **Role**: Private Equity Fund Controller / Portfolio Finance Associate
- **Workflow step**: Before the quarterly LP reporting package is finalized, tying each portfolio company's submitted KPI pack (ARR, net revenue retention, EBITDA add-backs, headcount) to its general ledger and checking whether the same metric is calculated differently across portcos ("KPI drift"). Vendors and practitioners describe this tie-out breaking even when headline numbers look close, because definitions diverge by company.
- **Proposed skill**: Given each portfolio company's KPI pack, its GL trial balance or revenue schedule, and the fund's standard KPI definitions, recompute each KPI under the fund definition, flag every metric whose company-calculated value differs from the fund-definition value with `[NEEDS REVIEW]` and the definitional gap named, and output a tie-out schedule suitable for the LP package.
- **Novelty rationale**: Published PE skills cover CIM extraction, QoE, and capital calls, but not multi-company KPI definition normalization against the GL. The drift-detection step is the undercovered move; generic KPI dashboards do not reconcile to the ledger.
- **Added**: 2026-12-13
- **Test attempt 1 (2026-12-17): FAIL** — see `skills/finance/kpi-definition-gl-tie-out-auditor/tests/result.md` for the quality-auditor's full report. SKILL.md passed all criteria on both scenarios plus the auditability check. Root cause of the FAIL: README.md's example output ARR row is arithmetically wrong — it shows recomputed $17.76M and variance -$440K (-2.4%) after excluding Contract #NA-0042 ($40K/mo = $480K annualized) from $18.2M, when the correct recomputation is $17.72M and -$480K (-2.6%). Fix needed: correct that ARR row's recomputed value and variance in README.md's example output, then re-run both scenarios in full per the testing protocol (partial re-runs are not acceptable). Non-blocking notes: the output-template braces (`{KPI}`, `{evidence}`) could be mistaken for input placeholders, and the "Time saved" figures in README.md are unsourced.
- **Design attempt 2 (2026-12-17)**: Fixed the README.md example-output ARR row per the FAIL report — recomputed value corrected to $17.72M, variance to -$480K (-2.6%), matching scenario-1.md's expected recomputation ($18.2M − $480K annualized from excluded Contract #NA-0042 = $17.72M). Also addressed both non-blocking notes: output-template tokens in the "CRITICAL" section (`[NEEDS REVIEW: ...]` formats) now use angle brackets (`<KPI>`, `<specific data>`, `<treatment>`, `<add-back>`, `<evidence>`, `<§X>`) to avoid confusion with the three real brace-style input placeholders, and the "Time saved" line was softened to an explicit estimate with no unsourced hour figures. SKILL.md was left unchanged (confirmed to need no changes per the FAIL report). Neither test scenario file was modified. Re-verified full example-output table arithmetic for internal consistency (ARR, NRR 105.6%, headcount 124 FTE) — no new errors introduced. Ready for Phase 5 re-test (full re-run of both scenarios required).
- **Test attempt 2 (2026-12-17): FAIL** — see `skills/finance/kpi-definition-gl-tie-out-auditor/tests/result.md` for the quality-auditor's full report. The attempt-1 ARR arithmetic fix is confirmed correct ($17.72M, -$480K, -2.6%), and all scenario criteria pass on both scenarios. The FAIL is an auditability/README defect the scenario criteria don't catch: the NRR variance (112% → 105.6%, -6.4 pts) is silently attributed entirely to contraction, but the portco's own stated formula — (16.0 + 2.1 - 0.3) / 16.0 — reproduces to 111.25%, not the reported 112%, and contraction ($0.9M/$16.0M) only explains 5.6 of the 6.4 pts; roughly 0.8 pts is an unnamed residual. Root cause: SKILL.md Instruction 4 asks only for "the specific definitional gap" — it never requires reproducing the reported value under the portco's own method, or decomposing variance into cited drivers that sum to the total. Fix needed: (1) SKILL.md Instruction 4/Auditability block — add a reproduction step: recompute the portco's stated formula from the same cited inputs, and if it doesn't reproduce the reported value, emit `[NEEDS REVIEW: reported {X}% does not reproduce under portco's stated method ({Y}%) from cited inputs]`; (2) require variance attribution where every named driver is quantified with its own citation, and any residual between total variance and the sum of drivers appears as an explicit `[NEEDS REVIEW: unexplained residual {Z} pts]` line; (3) README.md example NRR row — keep 112% | 105.6% | -6.4 pts, but change the gap note to show contraction at -5.6 pts plus a -0.8 pts residual flagged `[NEEDS REVIEW]`, with a matching Open Items line. Non-blocking: confirm no unsourced "Time saved" hour ranges remain in README.md. This is the 2nd of 3 max design attempts — one redesign attempt remains before DEPRIORITIZED. `current_phase` set back to `IDEATE` so the next firing re-spawns the skill-designer with these failure notes attached (design attempt 3 of 3, final allowed attempt), scoped to this reproduction/attribution fix — do not re-spawn within this firing.
- **Design attempt 3 (2026-12-17)**: Fixed the attempt-2 FAIL exactly as scoped, in SKILL.md and README.md only (test scenario files untouched). (1) SKILL.md Instruction block: split the old step 4 into a new step 4 ("try to reproduce the portco's reported value under the portco's own stated method from the same cited inputs; if it doesn't reproduce, emit `[NEEDS REVIEW: reported {X} does not reproduce under portco's stated method ({Y}) from cited inputs]`, independent of any drift finding") and a revised step 5 (the old comparison step) that now requires decomposing the full variance into individually-quantified, cited drivers and, if those drivers don't sum to the total variance, surfacing the gap as its own `[NEEDS REVIEW: unexplained residual {Z}]` line rather than letting one driver stand in for the whole gap; renumbered the remaining steps (evidentiary check, cross-portco pass, assemble schedule) to 6/7/8. (2) SKILL.md Auditability block: added two bullets mirroring the same reproduction-check and residual-flagging requirements. (3) README.md prompt template: mirrored both new requirements (reproduction check before comparison; full variance decomposition with a residual flag) in the main instruction bullets and in the CRITICAL "do not guess" list, so the portable prompt actually produces the behavior the example demonstrates. (4) README.md Example output: NRR row's Definitional Gap / Note now states the portco's formula reproduces to 111.25% (not the reported 112%) with a `[NEEDS REVIEW: reported 112% does not reproduce...]` flag, names contraction/downgrade netting as a -5.6 pt cited driver, and flags the remaining -0.8 pts as `[NEEDS REVIEW: unexplained residual -0.8 pts]`; the NRR row's reported/recomputed/variance figures (112% | 105.6% | -6.4 pts) were left unchanged as instructed. Added a matching Open Items line stating the same reproduction/decomposition finding. (5) Confirmed non-blocking item: README.md's "Time saved" line remains the qualitative, unsourced-hour-range-free estimate from attempt 2 — no changes needed. Did not touch the attempt-2 non-blocking brace-variable note (out of scope per this re-spawn's exact fix list) or the two cross-document/entity-overlap observations (explicitly marked non-required by the auditor). Ready for Phase 5 re-test; this is the final allowed design attempt — a 3rd test FAIL moves this signal to `DEPRIORITIZED` per the Quality Bar.
- **Test attempt 3 (2026-12-17): PASS** — see `skills/finance/kpi-definition-gl-tie-out-auditor/tests/result.md` for the quality-auditor's full report. Full re-run of both scenarios. All criteria pass on both scenarios, plus the README portability and auditability checks. The attempt-2 NRR reproduction-check and residual-flagging fixes verified correct: S1 NRR reproduces to 111.25% under the portco's stated method (not the reported 112%), contraction (-5.6 pts) and the unexplained residual (-0.8 pts) both reconcile to the full -6.4 pt variance. Non-blocking notes only (no numeric rounding tolerance stated in SKILL.md Instruction 5; a couple of minor wording/routing nits) — none block publish. Ready for Phase 6 (Publish).
- **Published (2026-12-17)**: Final quality gate re-confirmed (SKILL.md/README.md/tests conform to code-style.md and testing.md; Quality Bar criteria 1-6 met per the attempt-3 PASS result.md). `gh auth status` verified as Xeebs. Committed (`8cf20d7`) and pushed to `Xeebs/grimoire main`. GitHub Discussion created in Announcements: https://github.com/Xeebs/grimoire/discussions/30. Logged to `pipeline/published.md`. Status set to PUBLISHED.

## Signal: Bank Statement Extraction Integrity Check Before Reconciliation
- **Type**: RESEARCH
- **Status**: TESTING
- **Strength**: Medium
- **Source**: https://publicaccountant.com.au/features/ai-accounting-future-accuracy-challenge/
- **Industry**: Finance
- **Role**: Staff Accountant / Bank Reconciliation Specialist
- **Workflow step**: After an AI tool converts a bank statement PDF into rows for reconciliation, checking that no rows were dropped, digits were not transposed, and debit/credit signs (including minus signs) were preserved. A tested model produced dropped rows, transposed digits, and missing minus signs, and the failure was silent because the output still looked like a valid table.
- **Proposed skill**: Given a bank statement PDF or extracted table and the statement's stated opening balance, closing balance, and transaction count, verify the extraction by recomputing the running balance row by row and comparing row count and totals to the stated figures, flagging each row whose sign, amount, or date cannot be confirmed as `[NEEDS REVIEW]` with the page and line reference, and never auto-correcting a row silently.
- **Novelty rationale**: Bank reconciliation is a crowded use case, but the extraction-integrity gate (running-balance recompute and sign preservation before matching) is a separate, verifiable step that generic reconciliation prompts skip. Finance reconciliation plugins assume clean input rows.
- **Added**: 2026-12-13
- **Design attempts**: 1
- **Test attempt 1 (2026-12-17)**: FAIL. Scenario 1: 7/7 PASS. Scenario 2: 4/6 — failed on "localizes the discrepancy to row 4" and the required auditability criterion. With only a final-balance anchor (no per-row balance, no count anchor), the $9.00 gap is equally explained by a transposition in row 1, row 4, or row 9 — no distinguishing evidence in the input. The skill's localization step assumes a distinguishing clue is always available (true in Scenario 1 via a sign/description contradiction, false in Scenario 2's deliberately ambiguous no-anchor case), so naming "row 4" would mean silently resolving a genuine 3-way ambiguity, violating the skill's own never-silently-resolve rule. See `skills/finance/bank-statement-extraction-integrity-auditor/tests/result.md` for full detail and two proposed fixes (add an explicit N-way-ambiguity disclosure fallback for the final-balance-only case, or revise Scenario 2's input to include a uniquely-distinguishing citable clue).

## Signal: CRM Write-Back Gate for AI-Generated Call Summaries
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://oliv.ai/blog/ai-crm-trust-governance-risk-revops-evaluation
- **Industry**: Technology
- **Role**: Account Executive / Sales Operations Manager
- **Workflow step**: Deciding which fields from an AI call summary may be written to the CRM after a discovery or renewal call: next-step owner, close date, deal stage, and deal value. Vendors and practitioners report AI action items inventing firm dates from hedged language and misattributing owners, and a misheard quarter producing a wrong close date that the rep never caught.
- **Proposed skill**: Given a call transcript and the CRM field schema, propose each candidate field update with its supporting transcript timestamp and a confidence rating, route stage changes, close-date changes, and value changes to a review queue with `[NEEDS REVIEW]` markers, and block auto-write for any field where the transcript lacks an explicit, attributable statement.
- **Novelty rationale**: Call-summary tools are a product category, and summary skills are common, but a field-level write-back gate that separates explicit from hedged statements and cites timestamps before CRM mutation is not a standard prompt. It is distinct from the SDR-to-AE handoff completeness check already queued, which validates a packet rather than gating CRM writes.
- **Added**: 2026-12-13

## Signal: Non-Standard Deal Exception Packet Assembly for Deal Desk Approval
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://dealhub.io/blog/revenue-operations/beyond-ai-experimentation-how-revops-is-turning-ai-into-governed-revenue-execution/
- **Industry**: Technology
- **Role**: Deal Desk Manager / RevOps Manager
- **Workflow step**: Assembling the exception packet for a non-standard quote (custom payment terms, off-policy discount, deal-specific contract amendment) before it goes to the approver. Vendor sources say these exceptions leave the quoting system the moment they need human judgment, and the approval rationale is often rebuilt by hand from the CPQ quote, the prior order form, and the discount policy matrix
- **Proposed skill**: Given a CPQ quote export, the discount policy matrix, and the deal's prior order forms, produce a deal-exception packet that lists each off-policy term with its policy reference, computes the discount and total-contract-value delta against list, flags missing approver-required fields as `[NEEDS REVIEW]`, and drafts the approval rationale without making the routing decision
- **Novelty rationale**: Salesforce and vendor guidance both say AI should summarize exception rationale while approval routing stays deterministic. Generic quote-summary prompts do not tie each exception to a named policy row or flag missing approver fields. Deal-desk-specific marketplace listings were not found in this pass. Vendor figures are unverified, so the Medium rating rests on the product-level signal
- **Added**: 2026-12-13

## Signal: Lease Amendment-Chain Reconciliation and Cross-Reference Resolution for Lease Abstracts
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://build.inc/insights/ai-lease-abstraction-commercial-real-estate.md
- **Industry**: Legal
- **Role**: Real Estate Paralegal / Lease Administrator
- **Workflow step**: Reconciling a commercial lease abstract against its amendment chain and resolving cross-references, such as an escalation that applies "subject to the provisions of" another section or an exhibit, before the abstract is used for critical-date calendaring. A vendor guide reports amendment reconciliation at roughly 60–80% accuracy and cross-referenced exhibits as a known failure point, and recommends a trained reviewer verify options, co-tenancy, and exclusives
- **Proposed skill**: Given a base lease, its numbered amendments, and any side letters, produce an ordered amendment-chain map that shows which clause each amendment supersedes or modifies, resolves each internal cross-reference to its section, and marks every unresolved reference or conflicting amendment as `[NEEDS REVIEW]` with the section numbers involved
- **Novelty rationale**: Lease abstraction in general is covered by several listed Claude skills (for example, reggiechan74 lease-abstraction-specialist and claudskills lease-abstraction), so a generic abstract skill would be saturated and was scored Low. This signal targets the narrower amendment-chain and cross-reference step, which the listings reviewed do not describe as a separate deliverable. Evidence is vendor-sourced, so it is rated Medium
- **Added**: 2026-12-13

## Signal: Data Room Request List Reconciliation Against Received Documents
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.papermark.com/blog/due-diligence-request-list
- **Industry**: Consulting
- **Role**: Transaction Services Consultant (Financial Due Diligence)
- **Workflow step**: Tracking the buyer's request list against what the seller has actually uploaded to the virtual data room. Each item must be matched to a received file, marked requested, received, under review, flagged, or cleared, and assigned to a workstream owner. Trackers from Intralinks, Papermark, and a practitioner-built sheet automate the status column but leave the matching of uploaded files to request items (often by file name and version) to the analyst
- **Proposed skill**: Given the request list export and the data room index, match each received file to its request item, flag partial deliveries, superseded versions, and items with no matching file as `[NEEDS REVIEW]`, and produce a workstream-by-workstream follow-up note listing what to re-request from the seller
- **Novelty rationale**: Request-list templates and tracker products exist, but none of the results reviewed offered an AI skill that matches uploaded files to request items and flags version and completeness gaps. Marketplace search returned no M&A diligence-tracker skill. Practitioner evidence is product-derived, so the signal is Medium rather than High
- **Added**: 2026-12-13

## Signal: Trademark Section 2(d)/2(e) Office Action Response Drafter
- **Type**: RESEARCH
- **Status**: DEPRIORITIZED
- **Design attempts**: 3 of 3 max — exhausted. Attempt-3 test FAIL (see skills/legal/trademark-refusal-response-drafter/tests/result.md, written 2026-12-14 by quality-auditor). Attempt-3 fix (direction/confidence branching, OPTION A/B non-conceding fallback language, confidence/direction axis split, §2.41(b) comparison, citation-paragraph ban, scenario-1 roll-forward date) was verified applied, but quality-auditor found new/residual blocking issues: (1) SKILL.md Step 5's OPTION A still directs the drafter to use "the Step 6 language," and Step 6 requires stating the narrowing "removes the overlap" with the cited services — this re-introduces an adverse-relatedness concession into the filed Remarks (README step 5 / 2(d) example repeat it); (2) the skill asserts "13 du Pont factors" but Step 3 and the Output Format table only enumerate ~7, silently omitting variety of goods, extent of potential confusion, right to exclude, and bad faith/other, violating the skill's own no-silent-omission rule; (3) the one-time deadline extension is described as "by petition with fee" (SKILL Context, Step 1(f), Step 8; README step 7) when it should be a request for extension under 37 C.F.R. § 2.62(a)(2), not a petition — needs verification/correction. Per CLAUDE.md Phase 5 / Quality Bar, a 3rd FAIL exhausts the attempt cap — this signal is DEPRIORITIZED and will not be re-designed. If revisited in a future cycle as a *new* signal, the 3 blocking issues above and result.md's advisories (README 2(e) example ignoring the applicant's own "70% faster" copy) should inform the redesign.
- **Strength**: High
- **Source**: https://www.gerbenlaw.com/blog/trademark-office-actions-analyzing-a-likelihood-of-confusion-refusal/ ; https://www.uspto.gov/trademarks/search/likelihood-confusion ; https://www.bitlaw.com/guidance/trademark/dealing-with-a-confusingly-similar-rejection.html ; https://www.corsearch.com/blog/navigating-uspto-section-2d-office-actions ; https://gleanmark.com/insights/office-action-response-drafting-guide
- **Industry**: Legal
- **Role**: Trademark Attorney / Trademark Paralegal
- **Workflow step**: When the USPTO issues a Section 2(d) likelihood-of-confusion refusal (the most common ground for trademark refusal) or a 2(e) descriptiveness refusal, the practitioner must work through the 13-factor *du Pont* test (mark similarity, goods/services similarity, trade channels, evidence of actual confusion, etc.), decide whether to argue the factors, narrow the identification of goods/services, or submit a coexistence agreement or consumer survey, and draft the response before the 3-month (extendable to 6-month) TEAS deadline — a thriving Fiverr/Upwork freelance market for exactly this task (dozens of standing listings) confirms it is routinely outsourced, high-volume manual work, and a vendor (GleanMark) puts a single 2(d) response at 4–6 attorney hours, more for multi-issue actions
- **Proposed skill**: Given a USPTO Office Action citing a Section 2(d) or 2(e) refusal, the cited conflicting mark(s) or descriptiveness rationale, and the applicant's mark/goods-services description, work through the relevant *du Pont* (or descriptiveness) factors against the cited mark or term, recommend and draft the strongest available response strategy (argument, identification narrowing, disclaimer, or evidence-based rebuttal), flag any factor where the available facts are insufficient to support a confident argument as `[NEEDS REVIEW]` rather than asserting confusion is resolved, and output a response brief with the TEAS deadline and extension status stated
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and claudskills.com for "trademark office action," "likelihood of confusion," and "2(d)" — zero listings found on any of the three marketplaces (searches returned only USPTO, law-firm, and freelance-service pages). This is distinct from the already-published Patent Office Action Response Drafter, which applies 35 U.S.C. 102/103/112 patent-anticipation/obviousness reasoning to a completely different USPTO division and legal standard; trademark refusals turn on the *du Pont* likelihood-of-confusion factors and descriptiveness doctrine under the Lanham Act, a distinct body of legal reasoning no generic prompt or published skill currently applies
- **Added**: 2026-12-14

## Signal: Collateral Dispute Driver Classification and ISDA Margin Call Dispute Notice Drafter
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.isda.org/collateral-management-sop/ ; https://www.isda.org/a/PXtiE/Best-Practices-for-the-OTC-Derivatives-Collateral-Process-Updated-030926.pdf ; https://www.isda.org/a/mZNTE/IM-Disputes-Processing-SOP-24-NOV-2020-2.pdf ; https://www.stewartslaw.com/news/margin-calls-common-sources-of-dispute-and-practical-considerations/ ; https://www.quinnemanuel.com/the-firm/publications/margin-call-disputes-key-issues-for-investors-under-english-law/
- **Industry**: Finance
- **Role**: Collateral Analyst / Derivatives Operations Analyst (OTC margining)
- **Workflow step**: When a counterparty disputes a margin call amount under an ISDA Credit Support Annex, the collateral analyst must identify the specific dispute driver (valuation/curve methodology difference, trade population mismatch, FX conversion, collateral eligibility or haircut disagreement, or a notice-mechanics defect such as a missed formal-notice step), investigate it against the firm's own books and the counterparty's stated calculation, and draft the formal dispute notice and resolution record required under ISDA's Suggested Operational Practices and the 2011 Dispute Resolution Procedure within the SOP-defined escalation timeline — law-firm commentary confirms notice-mechanics defects and valuation/calculation disagreements are the recurring, litigated dispute categories (e.g., Deutsche Bank AG v Sebastian Holdings Inc), and this is a manual, trade-by-trade reconciliation exercise with no AI tooling found addressing it
- **Proposed skill**: Given the firm's margin call calculation (trade population, valuation inputs, collateral eligibility schedule) and the counterparty's disputed calculation or stated dispute, reconcile the two trade-by-trade, classify the variance driver using a named taxonomy (valuation/curve difference, trade population mismatch, FX, collateral eligibility/haircut, notice-mechanics defect), flag any variance whose cause cannot be isolated to a specific trade or input as `[NEEDS REVIEW]`, and draft the formal dispute notice citing the CSA/SOP provision governing the disputed item and the applicable escalation deadline
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and claudskills.com for "margin call dispute," "collateral dispute," and "ISDA" — zero skill listings found on any of the three marketplaces; only ISDA's own operational-practice PDFs and law-firm client notes came up. This is a distinct workflow from capital-call-notice-tie-out and sales-commission-tie-out already queued (those reconcile LP/administrator or CRM/plan data, not bilateral derivatives collateral positions under a CSA), and from the published loan-covenant-compliance-spreader (covenant ratios, not margin/collateral mechanics). Evidence of the dispute-driver taxonomy and procedural deadlines comes from ISDA's own SOPs rather than a practitioner complaint about AI specifically, so scored Medium rather than High
- **Added**: 2026-12-14

## Signal: Cost-Takeout Program Savings Realization Tie-Out to GL and Variance Narrative
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.bcg.com/publications/2026/why-most-ai-cost-reduction-programs-fall-short ; https://www.rolandberger.com/en/Insights/Publications/From-identified-to-realized-Turning-indirect-spend-savings-into-P-L-impact.html ; https://www.deloitte.com/us/en/programs/chief-financial-officer/articles/ai-cost-management-and-optimization-for-cfos.html ; https://www.bcg.com/publications/2026/how-leaders-build-an-ai-first-cost-advantage
- **Industry**: Consulting
- **Role**: Cost Transformation Consultant / PMO Lead (Cost-Takeout Program)
- **Workflow step**: After a cost-takeout program's savings initiatives are implemented, reconciling the actual realized savings per initiative and cost center against the originally approved baseline, identifying why a tracked saving doesn't show up in run-rate cost — Roland Berger describes this as finance and procurement teams manually reconciling spend data, validating savings against agreed baselines, investigating variances, and updating forecasts long after the spending decisions were made; BCG's 2026 AI Radar found only 5% of companies report cost gains realized at scale, and Deloitte notes savings commonly "don't stick" without a tracked accountability trail back to the ledger
- **Proposed skill**: Given a cost-takeout program's approved savings baseline by initiative and cost center, and the actual GL/spend data for the measurement period, reconcile realized savings against baseline per initiative, classify each variance by a named cause (not-yet-implemented, baseline drift, reclassification, double-count overlap with another initiative, one-time vs. run-rate), flag any initiative whose realized saving cannot be traced to a specific GL line or cost-center account as `[NEEDS REVIEW]`, and produce a savings-realization scorecard with a narrative explaining each material variance for the steering committee
- **Novelty rationale**: Checked skills.sh, claudemarketplaces.com, and claudskills.com for cost-savings tracking skills. Found one close match — claudskills.com's "managing-cost-optimization" (opportunity identification, implementation tracking, savings verification) — but it operates at the program-identification level and has no GL-tie-out step, named variance-cause taxonomy, or NEEDS-REVIEW gate for untraceable savings; fewer than 3 close matches, so not saturated. Distinct from the published pmi-workstream-status-synthesizer (integration status reporting, not savings reconciliation) and the queued portfolio-company-kpi-normalization signal (KPI drift across PE portfolio companies' GLs, not a single company's cost-program savings realization)
- **Added**: 2026-12-14

## Signal: FINRA Rule 2210 Principal Pre-Use Routing for AI-Drafted Retail Communications
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.finra.org/sites/default/files/2026-07/Regulatory-Notice-26-14.pdf
- **Industry**: Finance
- **Role**: Registered Principal / Advertising and Communications Compliance Supervisor
- **Workflow step**: Classifying AI-drafted client-facing messages as retail communication (more than 25 retail investors in 30 days) versus correspondence, then routing retail communications for qualified-principal approval before first use under Rule 2210, and documenting the drafter, approver, and records owner per message. FINRA's own notice states firms remain responsible for Rule 2210 compliance whether employees or generative AI tools wrote the content, and vendor commentary (Smarsh) notes AI tools can turn a message sent to many people into a retail communication that needs pre-approval
- **Proposed skill**: Given an AI-drafted client email, campaign blurb, or social post plus the distribution list size and 30-day send history, classify it as retail communication, correspondence, or institutional communication under Rule 2210 definitions, flag missing approval fields and required disclosures (firm name, audience fit, fee/tax-status claims), and produce a principal review packet with `[NEEDS REVIEW]` markers on any classification it cannot make from the inputs
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudeskills.info, skillsdirectory.com, claudskills listings): the only near-matches are generic advertising-compliance (joellewis/finance_skills) and anthropics/financial-services compliance, and a single checklist line in an openskillindex document-review skill. None models the 25-investor/30-day classification gate or the principal routing record for AI-drafted correspondence. Caveat: FINRA Regulatory Notice 26-14 (July 2026) proposes replacing per-communication pre-use principal approval with a risk-based framework; comments closed 2026-09-11 and no final rule was found, so the skill must be written to the current rule with the proposal flagged as a versioning risk
- **Added**: 2026-12-14

## Signal: Partner Deal Registration Duplicate and Conflict Triage Before Channel Approval
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://community.oracle.com/CustomerConnect/discussion/676705/fusion-prm-multiple-partners-registering-same-deal
- **Industry**: Technology
- **Role**: Channel Account Manager / Channel Sales Manager (Partner Operations)
- **Workflow step**: Reviewing a pending partner deal registration against direct CRM opportunities and other partners' registrations before approving it, then deciding whether to tie it to an existing opportunity, reject it as a duplicate, or escalate a conflict. Practitioners in an Oracle PRM community thread report that a registration converts to an opportunity on channel-manager approval even when a duplicate exists, and that multiple partners registering the same customer and product distorts the weighted pipeline report. Vendors (Oracle, Zoho PRM, Introw) solve this with automated duplicate and conflict flags, which indicates a product-solved gap
- **Proposed skill**: Given a pending deal registration record and an exported list of matching accounts, contacts, opportunities, and other partner registrations, produce a duplicate-and-conflict triage memo that recommends approve-and-link, reject-as-duplicate, or escalate, with the matched record IDs cited and any name/domain-match ambiguity marked `[NEEDS REVIEW]`
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarketplaces, tessl, claudeskills.info): the only partner-registration skills found are vendor-authored (Introw email-deal-registration-watcher, partner-registration-status-tracker), which watch inboxes and status rather than triage a conflict decision. Generic deal-desk and carta add-deal listings are unrelated. Fewer than 3 specific, actively-used listings cover the triage step, so it is not saturated; the score stays Medium because the evidence for the pain is a single vendor-hosted community thread and product documentation rather than a named practitioner's account of AI failure
- **Added**: 2026-12-14

## Signal: AI Vendor Sub-processor Change Objection-Window Tracker for DPA Notices
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://conductatlas.com/platform/openai/openai-sub-processor-list/dpa-linked-sub-processor-change-notification-mechanism/
- **Industry**: Legal
- **Role**: Privacy Counsel / Vendor Contracts Manager
- **Workflow step**: Monitoring AI-vendor sub-processor change notices (for example, DocuSign's notice removing Lexion as an AI sub-processor for Agreement Manager extractions; Adyen and PeopleForce notices with 20-day windows) and calculating the objection deadline from the governing DPA version, since objection windows differ by agreement (Anthropic's current DPA gives 15 days from notice and deems silence as consent; an older 2023 version gave 10 days), and commentary notes a notice period shorter than the internal review cycle is a procurement risk. Practitioners are left to reconcile this manually across vendor notice emails, RSS feeds, and signed DPAs
- **Proposed skill**: Given a vendor sub-processor change notice and the executed DPA, extract the notice date, the DPA version and governing objection clause, compute the objection deadline in calendar days, check it against the internal review cycle, draft the objection email in the vendor's required format when one is specified, and mark any missing notice date or unclear DPA version as `[NEEDS REVIEW]` rather than assuming a window
- **Novelty rationale**: Marketplace check (WebSearch of claudskills, skills.sh, tessl, claudeskills.info for sub-processor/DPA objection-tracking skills): no matching SKILL.md surfaced; results were vendor notice pages and DPA text only. Adjacent DPA-review skills are not the same step, since this one is deadline computation and objection drafting triggered by a change notice rather than a first-time contract review. Scored Medium rather than High because the practitioner evidence is commentary and vendor notices, not a named practitioner describing AI failure
- **Added**: 2026-12-14

## Signal: Fund-Level Side Letter MFN Election Scope Tracker
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.ontra.ai/blog/leverage-legal-tech-to-navigate-the-new-gp-lp-dynamic/
- **Industry**: Finance
- **Role**: Private Fund Counsel / Fund Compliance Manager
- **Workflow step**: When a private fund closes and investors invoke most-favored-nation (MFN) elections, counsel must manually compare each investor's side letter scope language against the offering terms and the other side letters, decide which provisions are electable, and track notice windows. Vendor-reported practice describes this as outside counsel handling it by hand, a manual scope review taking two to three days per fund, and elections stretching from a 90-day target to 9-12 months
- **Proposed skill**: Given the LPA, the fund's side letters, and an investor's MFN election request, extract each side letter's operative provisions and scope conditions into a comparison matrix, map which provisions the requesting investor may elect and on what conditions, track the election and notice deadlines, and flag any scope ambiguity or missing side letter as `[NEEDS REVIEW]` with the section or letter it draws from rather than assuming electability
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh and claudskills/claudemarket listings, 2026-12-14) surfaced no SKILL.md for side-letter or MFN-election scoping in private funds; results were drug-pricing MFN policy and investment-treaty MFN clause material. Adjacent fund skills (fund reporting, fund performance metrics) do not cover side-letter scope. Scored Medium rather than High because the practitioner evidence is vendor-sourced (Ontra), not a named practitioner's account
- **Added**: 2026-12-14

## Signal: Partner MDF Claim Proof-of-Performance Validation Against Program Rules
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://chatfin.ai/blog/every-channel-claim-is-evidence-from-the-payee/
- **Industry**: Technology
- **Role**: Channel Operations Manager / Partner Program Manager
- **Workflow step**: When a channel partner submits a market development fund (MDF) reimbursement claim with proof-of-performance (PoE) documents, the channel manager must check each document against the program's eligibility rules, the partner's remaining fund balance, and any duplicate claim across programs before approving. Oracle Siebel and Microsoft Partner Center both leave this as a manual line-item review, and MDF vendors (Channelscaler, ChatFin, Zinfi) market AI-based PoE screening as the fix
- **Proposed skill**: Given a partner MDF claim, its uploaded PoE documents, the program rules and the partner's fund ledger, check each claim line against eligibility criteria, verify the PoE document shows the activity date, amount and co-branding required by the program, flag duplicate or overlapping claims across programs, and route each claim to approve, request-more-proof, or deny with every unverifiable item marked `[NEEDS REVIEW]` against the specific rule or document it failed
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarket.ai and claudskills listings, 2026-12-14) found only the gtmagents co-marketing-governance skill, which covers MDF budget tracking and closeout reconciliation, not claim-level proof-of-performance validation; partner-program and partner-tiering listings mention MDF only in passing. Scored Medium rather than High because the evidence is vendor product material, not a named practitioner's account of AI failure
- **Added**: 2026-12-14

## Signal: Regulation S-P Service-Provider Breach Notice Clock Tracker for Customer Notification
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.sec.gov/rules/final/2024/34-100155.pdf ; https://corpgov.law.harvard.edu/2024/06/03/cybersecurity-amendments-to-reg-s-p ; https://www.dlapiper.com/en-au/insights/publications/2024/06/sec-adopts-cyber-amendments-to-regulations-p-top-points
- **Industry**: Finance
- **Role**: Chief Compliance Officer / Privacy Counsel (broker-dealer or registered investment adviser)
- **Workflow step**: When a service provider reports an incident affecting a customer information system, compliance must establish the institution's awareness date, compute the 30-day deadline for individual customer notices under amended Regulation S-P, check whether the provider's notice arrived inside its required window (as soon as possible and no later than 72 hours), track any U.S. Attorney General delay request, and decide which affected individuals fall within the sensitive-information notice trigger. The clock runs from awareness rather than from the provider's notice, so the date arithmetic and the awareness determination are manual, error-prone steps with no visible tooling in the listings reviewed
- **Proposed skill**: Given a vendor or service-provider incident notice, the institution's internal awareness timeline, and the affected-customer record export, compute the individual-notice deadline from the awareness date and the provider-notice compliance status, flag each record whose sensitive-information status or notice eligibility cannot be determined from the inputs as `[NEEDS REVIEW]` with the rule paragraph it turns on, and output a notice-deadline tracker with an escalation-owner field left blank for the compliance officer
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarketplaces, and claudeskills listings, 2026-12-15) returned no skill covering Regulation S-P incident-notice deadline tracking, only regulatory summaries and law-firm alerts. Scored Medium rather than High: the pain is documented in rule text and law-firm commentary, not in a named practitioner's account of AI failure, and the step is narrower than general incident-response tooling. Caveat: the marketplace check was a single search, so a fuller listing sweep should precede design
- **Added**: 2026-12-15

## Signal: Indirect Beneficial Ownership Percentage Aggregation Across Layered Ownership Charts
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://wecangroup.ch/blog/automating-ubo-beneficial-ownership-verification ; https://www.moodys.com/web/en/us/kyc/resources/insights/ai-powered-kyc-how-are-businesses-automating-kyc-in-2026.html ; https://www.sanctionscanner.com/blog/ai-powered-kyb-a-new-era-of-business-verification-1208
- **Industry**: Finance
- **Role**: KYC / AML Analyst (Customer Due Diligence)
- **Workflow step**: After ownership documents are extracted, tracing each owner through multi-layer corporate chains, multiplying and summing direct and indirect stakes to determine whether any natural person meets the 25% beneficial-ownership threshold under the FinCEN Customer Due Diligence rule, and identifying any control prong (voting rights, board appointment) that applies regardless of percentage. Wecan Group reports this step takes 2 to 4 hours per file and that two analysts can reach different conclusions on the same structure. Anthropic's `kyc-doc-parse` extracts per-owner ownership percentages from onboarding packets, but no listing found performs the multi-layer percentage roll-up and threshold determination
- **Proposed skill**: Given an extracted ownership chart or list of entity-to-entity holdings (with stake percentages and voting-rights data), trace every ownership path to natural persons, compute the aggregated effective percentage per natural person with the arithmetic shown per path, flag any person at or above 25% or controlling through a non-percentage prong, and mark any path with a missing percentage, circular reference, or unclear voting basis as `[NEEDS REVIEW]` rather than assuming a value
- **Novelty rationale**: Marketplace check (WebSearch of claudepluginhub, claudeskills.info, and claudskills listings, 2026-12-15) found kyc-doc-parse (Anthropic financial-services and kyc-screener mirrors) and a Russian-law beneficial owner checker, both focused on extraction or jurisdiction-specific identification; no listing aggregates indirect stakes through layered charts. Commercial tools (Moody's Orbis, Sayari) do this as software, which supports demand. Scored Medium: the evidence is vendor and firm commentary rather than a named practitioner's account of AI failure
- **Added**: 2026-12-15

## Signal: Management Fee Offset Calculation Tracker for Portfolio Company Transaction and Monitoring Fees
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.stblaw.com/docs/default-source/memos/regulatoryenforcementalert_08_22_25 (SEC August 2025 settlement summary, cited via search); https://umbrex.com/resources/private-equity-glossary/management-fee-offsets/
- **Industry**: Finance
- **Role**: Private Equity Fund Controller / Fund Administration Accountant
- **Workflow step**: Calculating the periodic management fee offset from portfolio company transaction and monitoring fees under the LPA, including whether the offset base is gross or net of deal expenses, whether fees are allocated first to the fund pool before pro rata reduction, and whether interest earned on deferred fees is excluded from the offset. The SEC's August 2025 settlement cited exactly these errors ($423,065 of deferred-fee interest not treated as offset-eligible; pro rata allocation of fees by invested capital rather than first allocating all fees received).
- **Proposed skill**: Given the LPA fee-offset clause, the portfolio company fee invoices and board-fee receipts, and the fund's management fee schedule, produce a per-fund offset calculation that traces each fee to its LPA eligibility clause, flags gross-vs-net and allocation-order ambiguities as `[NEEDS REVIEW]` rather than choosing a basis silently, and reconciles the offset total to the management fee billing for each LP.
- **Novelty rationale**: Generic fund-accounting and reconciliation skills (e.g., finance:reconciliation) cover bank and GL tie-outs, not LPA-specific offset eligibility and allocation-order logic; the step has no visible listing on skills.sh or claudemarketplaces.com in the searches run, and the enforcement record makes the auditability requirement concrete.
- **Added**: 2026-12-16

## Signal: Order-of-Precedence Conflict Map Across MSA, Order Form, DPA, and SLA
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://gc.ai/clauses/order-of-precedence.md ; https://www.sirion.ai/library/contract-clauses/contract-precedence/ ; https://claudemarketplaces.com/skills/anthropics/knowledge-work-plugins/review-contract
- **Industry**: Legal
- **Role**: Commercial Contracts Counsel / Contract Manager (SaaS and services)
- **Workflow step**: Determining which document governs when a negotiated protection in a customer order form, DPA, or SLA conflicts with standing MSA terms, including whether each order form ties back to the master agreement and whether the DPA's precedence clause overrides the service agreement. Practitioner guidance notes that vendor templates often rank the MSA above the order form, so a negotiated protection can be silently overridden even though both documents are signed, and that missed conflicts sit between documents rather than inside one.
- **Proposed skill**: Given an MSA, its order forms, DPA, and SLA, extract each document's precedence clause and every cross-reference, build a conflict matrix listing each term that appears in two or more documents with differing values, rank which document prevails under the stated hierarchy, and flag any document with no precedence clause or a conflicting one as `[NEEDS REVIEW]` with section citations.
- **Novelty rationale**: Public contract review skills (Anthropic review-contract, contract-review variants on skills.sh) run clause-by-clause or playbook review on a single document; none surfaced in the marketplace search target cross-document precedence conflicts. Overlaps only partially with the queued deal-exception packet signal, which covers off-policy quote terms rather than document hierarchy.
- **Added**: 2026-12-16

## Signal: Usage-Based Overage Dispute Three-Way Match from Metering Events to Invoiced Lines
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://ordwaylabs.com/resources/glossary/what-is-a-dispute-in-saas-finance.md ; https://ustechautomations.com/resources/blog/saas-reconcile-usagebased-overage-billing-recipe-2026 ; https://www.zuora.com/guides/usage-based-pricing-is-breaking-your-back-office-heres-how-to-fix-it
- **Industry**: Technology
- **Role**: SaaS Revenue Accountant / Billing Operations Manager
- **Workflow step**: Investigating a customer's disputed usage overage charge by matching raw metering events to metered unit totals and then to invoiced lines, where discrepancies appear at each join and disputes bounce between Billing, Finance, and Customer Success, delaying closure, inflating DSO, and creating audit issues. The practitioner pain is the investigation loop itself: finding which join broke and documenting it for the revenue reversal.
- **Proposed skill**: Given a customer's raw usage event export, the metered-unit rollup, the invoice line items, and the rate card in force for the period, produce a three-way match table that pinpoints the join where each variance originates, classifies it (duplicate event, rate-card version mismatch, late-arriving events, proration), recommends a revenue or refund-liability treatment for the disputed amount, and marks any unexplained variance as `[NEEDS REVIEW]` rather than attributing it to a cause.
- **Novelty rationale**: The queued opportunity-invoice-reconciler (published) covers CRM opportunity to invoice for ramp and discount deals, not metering-event-level overage disputes; the published-listing check found only vendor how-to content, not a specific, actively used skill for this join-level investigation.
- **Added**: 2026-12-16

## Signal: Form ADV Part 2A AI-Capability Claim Substantiation Gate
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.investmentnews.com/transformation/rias-flag-ai-risk-in-form-adv-more-often-than-they-admit-using-ai/269115 ; https://workwisesolutions.org/guides/form-adv-ai-disclosure-investment-advisers.html
- **Industry**: Finance
- **Role**: Chief Compliance Officer / Investment Adviser Compliance Analyst (RIA)
- **Workflow step**: When an RIA's annual Form ADV Part 2A brochure is updated, checking each AI-related statement (both claimed AI capability and claimed AI use) against the firm's actual AI tool inventory and use records before filing. A peer-reviewed study of 388 brochures (reported Oct 2026) found 27.6% of brochures contain AI-risk language but only 23.7% disclose AI use, and the same study cites the SEC's March 2024 Delphia and Global Predictions cases, where advisers were charged for overstating AI capabilities, including in brochures. Schwab's 2026 RIA survey reports 63% of RIAs use AI, so the disclosure gap is a verification problem as much as a drafting one
- **Proposed skill**: Given the current Part 2A brochure text, the firm's AI tool inventory (tool, vendor, use case, who uses it), and the prior-year brochure, extract every AI-related statement, classify each as capability claim, use disclosure, or risk statement, mark any capability claim with no matching use record or any use record absent from the brochure as `[NEEDS REVIEW]` citing the Item and paragraph, and produce a substantiation log for compliance-officer sign-off without deciding materiality or legal sufficiency
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarketplaces, skillsdirectory, claudskills, 2026-12-16): the Form ADV listings (casemark form-adv, lev-os form-adv, claudskills form-adv) draft filings, and the joellewis client-disclosures skill checks Part 2A completeness; none checks AI-capability statements against a use inventory or maps them to the SEC Marketing Rule and enforcement pattern. Scored Medium rather than High because the evidence is a study and a regulatory-enforcement record, not a named practitioner's account of a failure
- **Added**: 2026-12-16

## Signal: Discovery Response Boilerplate Objection and Rule 34 Specificity Audit
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.troutman.com/insights/remove-boilerplate-from-your-discovery-responses-a-modest-proposal-on-a-path-forward/ ; https://www.logikcull.com/blog/no-boilerplate-objections-parties-need-to-explain-withheld-documents-on-a-privilege-log
- **Industry**: Legal
- **Role**: Litigation Associate / Discovery Attorney
- **Workflow step**: Before serving responses to requests for production or interrogatories, checking each objection against its specific request and removing generic "general objections" that Rule 34(b)(2)(B) treats as insufficient. Courts have held generic objections waive the objection, and a 2023 Delaware Chancery decision found a seven-page set of general objections led to waiver plus fee-shifting. Drafting tools that generate response sets tend to produce the same boilerplate block across every request, and the waiver consequence attaches to the served response, not to the draft
- **Proposed skill**: Given a set of discovery requests and a draft response set, classify each objection as request-specific, general/boilerplate, or privilege-based; flag every boilerplate objection and every request answered with only an objection (no stated scope of production) as `[NEEDS REVIEW]` citing the request number and Rule 34(b)(2)(B)-(C) requirement; and output a per-request objection table stating what must be specified or withdrawn before service, without asserting that any objection is valid
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarketplaces, tessl, claudeskills listings, 2026-12-16) found no skill that audits discovery responses for objection specificity; results were skill-review tools and generic legal discovery commentary. The e-discovery privilege log generator and the AI custodian hold scoper in the queue or published set cover privilege logs and hold notices, not the served-response objection audit
- **Added**: 2026-12-16

## Signal: Proposal Past-Performance and Client-Reference Claim Verification Before Bid Submission
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://www.kantiv.com/blog/ai-proposal-writing-aec-generic-ai-risk ; https://www.apm.org.uk/blog/when-ai-sounds-confident-but-gets-it-wrong-a-case-study-in-project-delivery/
- **Industry**: Consulting
- **Role**: Proposal Manager / Engagement Manager (bid team)
- **Workflow step**: Before a consulting or professional-services proposal is submitted, verifying every "relevant experience" claim, named past project, and reference against delivered-work evidence. A vendor-reported anecdote describes a lost bid presented as a "successfully delivered" $12M project, duplicated in the archive with its caveat dropped, and an AI-drafted case study that looked close enough to a client's work but described a different operating model. APM's practitioner guidance recommends confirming each reference exists and its metadata before submission. The GAO's September 2025 sanction of a bid protester for AI hallucinations shows the exposure runs to procurement disputes
- **Proposed skill**: Given a draft proposal, the firm's past-performance database extract with delivery status and client-approval flags, and the RFP's experience and reference requirements, extract each experience or reference claim, match it to a database record with delivery status, flag claims that match only a lost bid, an unapproved reference, or a non-matching operating model as `[NEEDS REVIEW]` with the proposal section and record ID, and output a claim-evidence table for bid-lead sign-off
- **Novelty rationale**: Marketplace check (WebSearch of skills.sh, claudemarketplaces, claudeskills.info, tessl, skillsdirectory, 2026-12-16): the RFP-response listings (claudeskills.info rfp-response, onewave cowork-rfp-response, tessl rfp-responder, SharePoint proposal review, agensi federal-proposal-skills) draft or compliance-check responses; the SharePoint review checks AI drafts for grounding in source material but does not verify references or delivery status. Reference and past-performance verification is not covered by a specific listing. Scored Medium rather than High: the failure evidence is vendor anecdote and a secondary LinkedIn report of the GAO sanction, not a named practitioner's first-hand account
- **Added**: 2026-12-16

## Signal: Deposition Errata Sheet Change Log Tie-Out to Original Transcript and FRCP 30(e) Deadline
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://casemark.com/workflows/deposition-errata-sheet ; https://www.americanbar.org/groups/litigation/publications/litigation-news/civil-procedure/all-things-errata/ ; https://www.nccourts.gov/assets/documents/opinions/2018_NCBC_78.pdf
- **Industry**: Legal
- **Role**: Litigation Paralegal / Deposition Summary Associate
- **Workflow step**: After the witness returns a signed errata sheet, each proposed change must be matched to the original answer by page and line, classified as a transcription fix or a substantive change, checked for the stated reason, and the FRCP 30(e) 30-day window must be computed from the date of notice that the transcript was available (not receipt). Sources describe the errata as a supplement that sits beside the original transcript, with courts split on how much substance an errata may change, and opposing counsel moving to strike sham or late sheets. This clock-and-classification tie-out is typically done by hand in the summary memo. The 2018 NC Business Court opinion shows an errata rejected as untimely because the reporter's availability notice, not delivery, started the clock.
- **Proposed skill**: Given the original transcript excerpt or page-line index, the witness-signed errata sheet with per-change reasons, and the court reporter notice date, produce a change log that pairs each correction with its original page:line, labels it transcription-only or substantive, computes the 30(e) deadline and flags late sheets, and marks any substantive change lacking a stated reason as `[NEEDS REVIEW]` for a motion-to-strike assessment.
- **Novelty rationale**: Checked skills.sh, claudskills.com, and general search for errata/FRCP 30(e) skills on 2026-12-17. No SKILL.md tracker for errata tie-out surfaced; the only automation found is a CaseMark vendor product page (vendor-authored, unverified), so this step is served by a product rather than a skill, which is why it scores Medium. Distinct from the Deposition Testimony Contradiction Mapper, which hunts inconsistencies across testimony, not errata-vs-original changes.
- **Added**: 2026-12-17

## Signal: Partner Outside Basis vs Tax-Basis Capital Account Reconciliation Across Master-Feeder and Blocker Entities for K-1 Preparation
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://carta.com/blog/fund-tax-complexity/ ; https://formidium.com/blogs/ai-enabled-fund-tax-automation-k1-form-1065 ; https://www.irs.gov/instructions/i1065sk1/ch01.html
- **Industry**: Finance
- **Role**: Fund Tax Manager / Fund Accountant (K-1 Preparation)
- **Workflow step**: For each LP in a master-feeder or fund-of-funds structure with blocker entities, the preparer must confirm that the partner's tax-basis capital account ties to the capital account statement, that outside basis equals capital account plus the share of partnership liabilities plus any Section 743(b) adjustment, and that the resulting amounts flow to Schedule K-1 Item L and Schedule M-2. Vendors (Carta, Formidium) describe AI handling the volume while CPAs review every output, and Carta notes that fund-administration and blocker-entity data sit in separate records. Outside basis going negative is an IRS-flagged error the reconciliation must catch.
- **Proposed skill**: Given the partner capital account roll-forward, the partnership liability allocation schedule, any Section 754/743(b) adjustment schedule, and the blocker-entity K-1s, reconcile each LP's outside basis and capital account, flag any negative outside basis or unexplained M-2 difference, and mark every value lacking a source document as `[NEEDS REVIEW]` for CPA sign-off.
- **Novelty rationale**: Checked skills.sh, claudskills.com, and playbooks.com on 2026-12-17. Found three listings that touch this step (a babysitter k1-generator aimed at venture funds, a preparing-k1-and-tax-reporting-packages skill whose capital-reporting step is marked VERIFY, and an analyzing-partnership-tax-structures skill with a basis-sum check). None is a specific, verified outside-basis-to-capital-account reconciler for blocker and master-feeder layering, so it is not saturated, but the step is partly served by generic listings, which is why it scores Medium rather than High.
- **Added**: 2026-12-17

## Signal: Borrowing Base Certificate Recomputation and Line-by-Line Tie-Out to AR Aging Under Credit Agreement Eligibility Definitions
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://workwisesolutions.org/guides/ai-asset-based-lending.html ; https://www.wallstreetprep.com/knowledge/borrowing-base/
- **Industry**: Finance
- **Role**: ABL Portfolio Analyst / Lender Monitoring Analyst
- **Workflow step**: On receipt of a monthly borrowing base certificate, the analyst recomputes the availability from the borrower's AR aging, applying each eligibility exclusion as defined in the credit agreement (aging cutoffs such as 60 days past invoice or 90 days from invoice date, cross-aged, concentration, foreign, affiliate, contra and disputed receivables) and the advance rates and reserves, then reconciles the result line by line to the certificate. A vendor-described manual version has the analyst spot-check the borrower's arithmetic and eyeball the agings before booking the certificate.
- **Proposed skill**: Given a borrowing base certificate, the AR aging export, the credit agreement's borrowing base definitions and advance-rate schedule, and the prior-month certificate, recompute eligible collateral and availability exclusion by exclusion, list every variance to the borrower's certificate with the aging bucket or invoice IDs behind it, and mark any definition the credit agreement leaves ambiguous or any invoice lacking an aging date as `[NEEDS REVIEW]` rather than applying a default.
- **Novelty rationale**: Checked skills.sh and claudskills.com on 2026-12-17. Two listings touch this step: structuring-asset-based-lending (borrowing base design and calculation for structuring a facility, not monthly certificate tie-out) and managing-credit-facility-administration (eligibility monitoring and draw coordination that cites the latest certificate but does not recompute it from the aging). Neither is a verified line-by-line certificate-to-aging reconciler keyed to credit-agreement definitions, so the step is not saturated. Scored Medium rather than High because the practitioner pain is evidenced mainly by a vendor page, not a named analyst describing a failure.
- **Added**: 2026-12-17

## Signal: Medical Chronology Treatment-Gap and Missing-Referenced-Record Flagging for Personal Injury Demand Packages
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://support.filevine.com/hc/en-us/articles/55041030883739-Missing-Records-and-Treatment-Gaps ; https://www.eve.legal/guides/ai-medical-chronology ; https://www.lezdotechmed.com/blog/looks-organized-still-missing-the-mri-the-quiet-frustration-of-a-weak-medical-chronology
- **Industry**: Legal
- **Role**: Paralegal (Personal Injury / Plaintiff Demand Preparation)
- **Workflow step**: After medical records and bills are indexed, the paralegal builds the medical chronology for the demand package and must catch (a) treatment gaps between the last documented complaint and the next documented visit, (b) visits or studies referenced in one record (e.g., an MRI ordered or a follow-up noted) that never appear in the uploaded set, and (c) bills without matching records. Vendors describe the chronology step at 8 to 14 hours of paralegal time manual versus 2 to 3 hours with purpose-built tooling plus spot-checking, and say missing-referenced-record detection is the step a manual reviewer catches only by chance.
- **Proposed skill**: Given indexed medical records, itemized bills, and the date range of treatment, build a provider-by-date chronology in which every entry cites the source document and page, then list each treatment gap (with the last complaint before and the first after) and each referenced-but-absent record or bill as an explicit `[NEEDS REVIEW]` item, never inferring the missing content.
- **Novelty rationale**: Checked claudskills.com, skills.rest and tessl.io on 2026-12-17. Three generic medical-chronology listings exist (medical-record-chronology, medical-chronology-maintainer, building-patient-timelines); the last is clinical rather than legal. None of their listing text advertises treatment-gap or referenced-missing-record logic, and the SKILL.md bodies were not opened, so saturation is not ruled out for the chronology step as a whole. Scored Medium because the gap-flag step is served mainly by vendor products (Filevine, Eve) rather than a verified public skill.
- **Added**: 2026-12-17

## Signal: Engagement-Level AI-Permissibility Gate Classifying Client Materials Before Upload to Any AI Tool
- **Type**: RESEARCH
- **Status**: UNWORKED
- **Strength**: Medium
- **Source**: https://elephas.app/resources/how-consultants-use-ai-without-exposing-client-data ; https://www.thomsonreuters.com/en/institute/future-of-professionals-2026/report
- **Industry**: Consulting
- **Role**: Engagement Manager / Consulting Associate (Knowledge Management and Data Security Liaison)
- **Workflow step**: Before a consultant pastes or uploads engagement material (interview notes, client data extracts, draft deliverables) into an AI tool, someone must classify each item (public, internal, confidential, personal, regulated, client-owned), check the client contract and the tool's processing terms for whether that class is permitted, redact or minimise where allowed, and stop when the classification is unclear. Analyst research (Thomson Reuters Future of Professionals 2026) reports that a third of lawyers, accountants and compliance professionals use AI their organization has not approved, and vendor guidance says consultants often hit client-IT-environment restrictions. The per-item permissibility decision is the step practitioners do by memory.
- **Proposed skill**: Given an engagement's client-contract data clauses, the approved tool list with its processing terms, and a batch of proposed input items, classify each item, mark it permitted, permitted-after-redaction (listing the redaction categories), or blocked, cite the contract clause or approved-tool term behind each decision, and flag any item whose class or contract basis is unclear as `[NEEDS REVIEW]` with the blocking question for the engagement partner.
- **Novelty rationale**: Checked skills.sh and claudskills.com on 2026-12-17. The closest listing (dtsong client-delivery) covers client data-access tiers for data-cleaning engagements (schema-only versus anonymized samples), not whether a given input is permissible in a given AI tool under the contract. Data-classification listings (melodic-software, claudskills data-classification-labels, claudepluginhub classification-policy) are generic or Salesforce-field-specific. Scored Medium because the governance step is well-evidenced at the analyst level but the workflow pain is described mainly in vendor guidance rather than by named consultants.
- **Added**: 2026-12-17
