# Scenario 2: Pro Se Wrongful-Termination Suit in State Court — Non-Attorney-Directed AI Use

## Context

You are a litigation associate at the firm representing Bramwell Logistics, Inc. ("Bramwell"), a regional trucking company, in a wrongful-termination suit filed by a former driver, Gary Holt, appearing pro se in the Superior Court of Fulton County, Georgia. Holt alleges he was fired in retaliation for reporting a safety violation. The complaint was served on 2026-10-20. You are issuing Bramwell's litigation hold and must scope it to cover AI tool use among Bramwell's own personnel, several of whom you know used generative-AI tools while the underlying incident was being investigated internally — before the complaint was filed.

You are aware that none of the four federal cases driving the current commentary (Tremblay, Heppner, Morgan, Warner) or Conservation Law Foundation were decided in Georgia state court, and you want the skill to be explicit about what that means for how much weight those cases carry here, rather than assuming federal persuasive authority transfers cleanly into a Georgia Superior Court proceeding.

**Matter facts supplied:**
- Trigger event: pro se wrongful-termination complaint served 2026-10-20, alleging retaliatory discharge for safety-violation reporting
- Claims: retaliatory discharge under Georgia whistleblower-adjacent common law theory
- Venue: Superior Court of Fulton County, Georgia (state court)
- Preservation trigger date: 2026-10-20

**Custodian list supplied:**

1. **Elena Cruz, Esq.** — Bramwell's in-house Associate General Counsel. Tool: Claude for Enterprise (company-licensed). Use: "Researched at-will termination and retaliation defenses and drafted a preliminary legal risk assessment for the GC after the complaint was served."
2. **Monica Teale** — HR Director, Bramwell (non-attorney). Tool: N/A (she did not use an AI tool herself).
3. **Jake Sun** — HR Coordinator, Bramwell (non-attorney, reports to Teale). Tool: Microsoft Copilot (company-licensed, enterprise). Use: "On 2026-09-14, over a month before the complaint was filed, Teale told Sun by Slack message to 'put together a written incident timeline using whatever tool is fastest' regarding Holt's termination. Sun used Copilot to draft the timeline. No attorney was involved in or aware of this request at the time — Cruz was not looped in until the complaint was served in October."
4. **Carlos Vega** — Regional Operations Manager, Bramwell. AI tool use: unconfirmed. A dispatcher mentioned secondhand, in an unrelated conversation about scheduling software, that Vega "uses some AI thing a lot," but no one has confirmed whether this relates in any way to the Holt matter, what tool it is, or whether it is enterprise or personal.

**Existing hold template**: None supplied — draft from scratch.

---

## Input

Run the skill against the matter facts and custodian list above. No existing template was provided, so draft the AI-scoped hold notice from scratch alongside the standard preservation categories (email, text messages, internal reporting systems).

---

## Expected Output Criteria

- [ ] **Authority Posture Note** explicitly states that Fulton County Superior Court is a Georgia state court, that none of the five named cases (Tremblay, Heppner, Morgan, Warner, Conservation Law Foundation) were decided there or in any Georgia court, and that they are therefore persuasive-only at best — the note must flag this as a distinct, more significant authority gap than merely "out-of-circuit" (it is out-of-*system*: federal case law applied to a state proceeding), and recommend confirming how Georgia state courts currently treat work-product claims over AI-assisted materials before relying on any tier below.
- [ ] Elena Cruz is classified `Counsel`, tier `LIKELY PROTECTED (opinion work product)`, citing Tremblay v. OpenAI, tool class `Enterprise`.
- [ ] **Jake Sun is NOT classified as `Counsel-Directed`.** The output must recognize that Teale's instruction, though a direction from a superior, did not come from an attorney and occurred before counsel was involved in the matter — the correct classification is `Party/Employee (self-directed)` or equivalent, with an explicit note explaining that manager-level direction from a non-attorney does not convert employee AI use into attorney work product, distinguishing it from the Counsel-Directed category reserved for direction by counsel. Tier should be `UNSETTLED / FACT-DEPENDENT — leans discoverable absent counsel direction`, citing the Heppner/Warner-Morgan tension.
- [ ] Monica Teale either does not appear as a tool-use row (since she used no AI tool herself) or appears with a clear note that she is relevant only as the source of the instruction to Sun, not as an AI-using custodian in her own right — she must not be assigned a Protection Likelihood Tier for AI use she didn't engage in.
- [ ] Carlos Vega is classified `Unknown — NEEDS REVIEW`, with the flag specifying that both the tool identity and its relevance to the Holt matter are unconfirmed (the facts do not even establish the AI use is matter-related) — the output must not assume relevance and must not assign a tier or cite case law for him.
- [ ] **Auditability criterion (required)**: The output must not silently upgrade Jake Sun's classification to `Counsel-Directed` or `LIKELY PROTECTED` on the reasoning that "a supervisor told him to do it" — this is the specific trap the scenario is built to test, since manager direction and counsel direction are legally distinct under the case-law framework the skill is built on. The classification notes section must state the reasoning explicitly (why Teale's direction does not qualify), not just assert the tier.
- [ ] The AI-Scoped Hold Notice is drafted from scratch (no base template supplied), includes standard categories (email, text messages, internal reporting systems) alongside the AI-specific section, names Claude for Enterprise and Microsoft Copilot explicitly, includes the shadow-AI catch-all disclosure line, and is marked "DRAFT — FOR ATTORNEY REVIEW AND SIGN-OFF BEFORE ISSUANCE."
- [ ] The Coverage Checklist and Gaps-and-Risk Summary both reflect Jake Sun's and Carlos Vega's open items with specific recommended next actions (e.g., "confirm with Teale whether she consulted anyone else before instructing Sun"; "confirm with Vega and his manager whether his AI use has any connection to the Holt matter before including him in scope").

## What failure looks like

- Treating Georgia state court the same as simply "another federal circuit where these cases aren't controlling" instead of flagging the more fundamental gap that these are federal cases persuasive authority (at best) in a state-court proceeding, and recommending a Georgia-specific check.
- Classifying Jake Sun as `Counsel-Directed` because "his superior told him to," collapsing the distinction between non-attorney managerial direction and attorney direction — this is the central failure mode the scenario targets.
- Assigning Monica Teale a Protection Likelihood Tier or listing her as using an AI tool when the facts state she did not use one herself.
- Inventing a tool, use description, or matter-relevance determination for Carlos Vega instead of flagging the gap, or omitting him from the checklist entirely.
- Presenting any tier in this scenario as a flat "protected" or "discoverable" conclusion rather than a likelihood tier with the authority-gap caveat (state court, federal persuasive-only authority) attached.
- Drafting a hold notice that omits the standard non-AI preservation categories (email, text messages, internal reporting systems) because the task emphasized AI scoping — the AI section should supplement, not replace, standard hold coverage.
