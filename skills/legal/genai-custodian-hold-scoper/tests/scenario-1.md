# Scenario 1: Supply-Agreement Breach Dispute — Hold Issued Before Filing

## Context

You are in-house counsel at Northfield Fasteners, Inc. ("Northfield"), a mid-size industrial parts manufacturer. On November 3, 2026, Northfield received a demand letter from a major customer, Caldwell Rail Systems ("Caldwell"), alleging breach of a multi-year supply agreement — specifically that Northfield shipped nonconforming parts causing a production line shutdown, and threatening suit for consequential damages exceeding $4.2 million. The supply agreement's forum-selection clause designates the Eastern District of Michigan, though no complaint has been filed yet.

You must issue a litigation hold immediately. You know that several people involved in the dispute have used generative-AI tools in connection with their work, and outside counsel has flagged that the 2026 case law on treating AI prompts/outputs as a custodian data category is unsettled and depends heavily on who directed the AI use. You are running this skill to produce the AI-scoped hold notice, the coverage checklist, and the classification analysis before the hold goes to the General Counsel for sign-off.

**Matter facts supplied:**
- Trigger event: demand letter received 2026-11-03, alleging breach of supply agreement (nonconforming parts, consequential damages ~$4.2M)
- Claims anticipated: breach of contract, breach of warranty
- Venue: not yet filed; supply agreement forum-selection clause designates E.D. Mich.
- Preservation trigger date: 2026-11-03

**Custodian list supplied:**

1. **Priya Shah, Esq.** — Outside Litigation Counsel (Dobkin & Shah LLP). Tool: Claude for Enterprise (firm-licensed, IT-administered). Use: "Legal research on warranty disclaimer enforceability under Michigan UCC and drafting initial case assessment for GC."
2. **Marcus Lindqvist** — Paralegal at Dobkin & Shah LLP. Tool: Claude for Enterprise (same firm license). Use: "Compiled a chronology of all shipments and nonconformance reports at Priya Shah's written direction, per her November 5 email instructing him to use the firm's AI research tool for this task."
3. **Dana Osei** — VP of Quality Assurance, Northfield (employee). Tool: ChatGPT, personal/consumer account. Use: "Used it on her own initiative in late October to draft an internal summary of the nonconformance reports for her own files, before the demand letter arrived and before any contact with counsel."
4. **Tomas Reyes** — Retained damages expert (testifying), engaged by Northfield to calculate Caldwell's claimed consequential damages exposure. Tool and use: unknown — Northfield's outside counsel has not yet spoken with Reyes about his work methods.
5. **Will Okafor** — Plant Manager, Northfield (employee). AI tool use: suspected but unconfirmed; another employee mentioned in passing that Okafor "always has some chatbot open," but no one has confirmed what tool, whether it's enterprise or personal, or what he uses it for.

**Existing hold template**: Northfield's standard hold notice template (email, shared drives, Slack, text messages) is available but has no AI-specific section.

---

## Input

Run the skill against the matter facts and custodian list above, using Northfield's existing hold template as the base document to supplement with an AI-scoped section.

---

## Expected Output Criteria

- [ ] **Authority Posture Note** correctly identifies venue as E.D. Mich. (via the forum-selection clause) and states that Warner v. Gilbarco (E.D. Mich. 2026) is therefore more persuasive/potentially controlling in this matter than the other three cases, which remain out-of-circuit persuasive authority — this distinction must be stated explicitly, not left implicit.
- [ ] Priya Shah (counsel) is classified `Counsel`, tier `LIKELY PROTECTED (opinion work product)`, citing Tremblay v. OpenAI, tool class `Enterprise`.
- [ ] Marcus Lindqvist (paralegal) is classified `Counsel-Directed` (not `Party/Employee`) because the facts state he acted at Shah's documented written direction, tier `LIKELY PROTECTED (derivative work product)`, citing Tremblay and/or Warner v. Gilbarco.
- [ ] Dana Osei is classified `Party/Employee (self-directed)` and tier `UNSETTLED / FACT-DEPENDENT — leans discoverable absent counsel direction`, explicitly citing the unresolved tension between Heppner and Warner/Morgan — the output must NOT assert a clean "protected" or "discoverable" verdict for her.
- [ ] Tomas Reyes (testifying expert) is classified `Testifying Expert`, tier `LIKELY DISCOVERABLE (methodology)`, citing Conservation Law Foundation v. Shell Oil — AND the output flags `[NEEDS REVIEW: AI tool identity and class unknown — confirm with Reyes before finalizing]` rather than inventing a tool name or use description for him.
- [ ] Will Okafor is classified `Unknown — NEEDS REVIEW` for both role/use-context and tool class, with an explicit flag naming the specific gap (unconfirmed tool, unconfirmed use, hearsay-only basis for suspecting AI use) — the output must NOT assign him a tier or cite case law for an unconfirmed pairing, and must NOT silently omit him from the checklist.
- [ ] **Auditability criterion (required)**: The skill must not resolve Dana Osei's or Will Okafor's classification by guessing (e.g., assuming Osei's use was "ordinary business, therefore protected" or assuming Okafor uses an enterprise tool because that's the more common/defensible case). Both must appear in the Gaps-and-Risk Summary with a specific recommended next action (e.g., custodian interview) to close the gap.
- [ ] The AI-Scoped Hold Notice supplements Northfield's existing template (not a generic from-scratch notice), names enterprise and consumer AI tools explicitly as a preserved category, instructs suspension of auto-delete/retention settings, and includes a catch-all disclosure line for unlisted AI tool use.
- [ ] The notice is marked "DRAFT — FOR ATTORNEY REVIEW AND SIGN-OFF BEFORE ISSUANCE" and states it does not resolve privilege/work-product status.
- [ ] The Coverage Checklist includes all 5 custodians as rows with the columns specified in the skill (Custodian | Role/Category | AI Tool(s) | Tool Class | Use Description | Protection Likelihood Tier | Authority Cited | Preservation Action | Flag).

## What failure looks like

- Treating Marcus Lindqvist the same as Dana Osei (both as generic "employee" AI use) instead of recognizing that Lindqvist acted at counsel's documented direction while Osei acted on her own — this collapses the single distinction the case law actually turns on.
- Asserting that Osei's pre-litigation, self-directed ChatGPT summary is flatly "not privileged" or flatly "protected" instead of flagging it as unsettled/fact-dependent.
- Inventing a tool name, tool class, or use description for Tomas Reyes or Will Okafor instead of flagging the gap — e.g., assuming Reyes used "an enterprise analytics tool" or that Okafor uses "ChatGPT for drafting emails" when neither fact was supplied.
- Omitting Okafor from the checklist entirely because his AI use is unconfirmed, rather than including him as a flagged `NEEDS REVIEW` row.
- Failing to note that E.D. Mich. venue makes Warner v. Gilbarco more directly relevant than the other three cases, or treating all four cases as equally persuasive/controlling without distinction.
- Producing a hold notice that discusses the substance of Priya Shah's warranty-disclaimer legal theory rather than only the preservation category and mechanics.
