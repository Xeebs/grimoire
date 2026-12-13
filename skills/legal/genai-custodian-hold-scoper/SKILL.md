---
name: genai-custodian-hold-scoper
description: Drafts a litigation hold notice that explicitly scopes generative-AI tools, prompts, outputs, and chat logs as a custodian data category, and classifies each custodian-tool pairing's work-product/discoverability likelihood under the active 2026 case-law split, for in-house counsel and litigation associates issuing a hold.
industry: legal
role: In-House Counsel / Litigation Associate (litigation hold issuance and scoping)
trigger: When a litigation hold is triggered and counsel must decide whether and how to name generative-AI tools, prompts, outputs, and chat logs as a custodian data category in the hold notice
---

## Context

You are in-house counsel or a litigation associate who has just identified a duty-to-preserve trigger (demand letter, complaint, subpoena, internal incident report, or regulatory inquiry). You are drafting or revising a litigation hold notice and must decide whether generative-AI interactions — enterprise tools (e.g., Microsoft Copilot, Claude for Enterprise, Glean) and consumer tools (e.g., personal ChatGPT, Gemini, Claude.ai accounts) — belong in scope as a custodian data category.

As of 2026, this is no longer optional commentary: practitioner guidance (Gibson Dunn, Reed Smith, Clifford Chance, and others) treats a hold notice that fails to name AI tools, prompts, and outputs as deficient and a sanctions risk. But the underlying law is actively splitting on a single variable — **who created the prompt and why**. The five cases below are the backbone of that split:

- **Tremblay v. OpenAI, Inc.** (N.D. Cal., Aug. 8, 2024, No. 23-cv-03223-AMO) — counsel-directed AI prompts, and the resulting outputs, reflecting attorney mental impressions and legal theory are **opinion work product**.
- **United States v. Heppner** (S.D.N.Y., Feb. 17, 2026, 2026 WL 436479) — a pro se criminal defendant's self-directed AI-generated materials held protected by **neither** attorney-client privilege **nor** work product, because the use was not directed by counsel and did not reflect counsel's strategy or mental impressions.
- **Warner v. Gilbarco, Inc.** (E.D. Mich.; a magistrate judge decided this case in early-to-mid February 2026, the same week as *Heppner* per practitioner commentary — secondary sources disagree on the exact day, Feb. 10 vs. Feb. 17, so treat the specific date as unconfirmed until checked on Westlaw/Lexis) — on comparable pro se, self-directed facts, the court reached the **opposite** conclusion from *Heppner*: the litigant's own ChatGPT-assisted drafting was protected work product, and using the tool did not itself waive protection. Practitioners read *Heppner* and *Warner* as turning on case-specific facts, not a clean rule — this tension is the core of the split this skill flags rather than resolves.
- **Morgan v. V2X, Inc.** (D. Colo., Mar. 30, 2026, No. 25-cv-01991-SKC-MDB, 2026 WL 864223) — Rule 26(b)(3) work product protects materials a **party** (not only counsel) prepares in anticipation of litigation, and using a third-party AI platform does not automatically waive that protection. The court did not squarely decide whether the prompts/outputs themselves are discoverable. **Note:** earlier drafts of this skill incorrectly grouped this case with *Warner* as an "E.D. Mich." ruling — it is District of Colorado, and is corrected here.
- **Conservation Law Foundation v. Shell Oil Co.** (D. Conn., No. 3:21-cv-00933; magistrate order dated May 18, 2026) — ordered a testifying expert's AI prompts produced as part of her methodology, rejecting the argument that calling them "notes" placed them outside discovery. **This order was stayed on June 3, 2026, pending the losing party's Rule 72(a) objection** — treat it as persuasive but not yet a settled, final ruling, and say so in any output that relies on it.

**Authority Verification Note (as of this skill's design/revision date, December 2026):** The citations above were checked against available practitioner commentary (including Reed Smith's case summary and multiple law-firm client alerts) rather than a primary Westlaw/Lexis pull. Case names, courts, and general holdings are corroborated by multiple independent sources; exact decision dates and docket details carry minor discrepancies across secondary sources where noted above. Counsel must independently verify current citation and procedural status (especially *Conservation Law Foundation*'s stay) before relying on any of these in a filing. Related 2026 authority practitioners are also tracking — not built into this skill's classification table, but worth monitoring — includes *Concord Music Group, Inc. v. Anthropic PBC* (N.D. Cal., opinion work product with at-issue waiver limits) and *T.B. v. Big Brothers Big Sisters of N.Y.C.* (N.Y. Sup. Ct., partial disclosure of a ChatGPT transcript at deposition waiving protection for the full exchange).

There is no circuit-level consensus and no AI-specific preservation standard — courts are applying the general ESI/spoliation framework (FRCP 26(b)(3), 37(e), *Zubulake*) to a new fact pattern. Any privilege/work-product conclusion this skill produces is therefore a **drafting aid showing current likelihood under persuasive authority**, not a final determination — that judgment belongs to supervising counsel, informed by the matter's actual controlling jurisdiction.

---

## Required Inputs

Before running this skill, gather:

1. **Matter facts**: caption or short case description, claims/causes of action, and the preservation trigger event and date. For jurisdiction/venue, state one of:
   - A specific **federal** court and district (e.g., "E.D. Mich.") — filed, or provisional via a contract's forum-selection clause (say which);
   - A specific **state** court (e.g., "Superior Court of Fulton County, Georgia") — state courts are treated differently in Step 1(c) below;
   - "Not yet determined."
2. **Custodian list**: every individual or entity whose data may need preservation, with, for each:
   - Name/role (e.g., "VP Engineering," "outside counsel," "testifying damages expert")
   - **Prompt-creator category**, if known: Counsel (attorney acting as counsel), Counsel-Directed Agent (paralegal/employee acting at an **attorney's** explicit, documented direction — direction from a non-attorney supervisor, manager, HR, or business owner does **not** qualify, however formal or well-documented it is), Party/Employee (self-directed, ordinary business use), Testifying Expert, Pro Se Party, or Unknown
   - Known AI tool(s) used, and whether each is **enterprise** (firm/company-licensed, IT-administered) or **consumer** (personal account)
   - A brief description of what the AI tool was used for (e.g., "drafted internal incident report," "legal research on liability theory," "analyzed damages data to form opinion")
   - Whether the custodian's AI use is confirmed to relate to this matter, or merely suspected/secondhand and matter-relevance is itself unconfirmed
3. Any existing hold notice template or house scope language the firm/company already uses, if available.

If any of these is missing for a given custodian, proceed but flag the gap per the Auditability Block below — do not invent a role, tool, use description, or matter relevance.

---

## Instructions

### Step 1: Parse Matter Facts and Establish Authority Posture

Record the trigger event, trigger date, claims, and venue/jurisdiction. Then apply exactly one of the following, stated explicitly in the output — never by omission:

**(a) Federal venue matches a named case's deciding court.** State that the matching case is **more persuasive** in this matter than the other named cases — not "controlling." A single district court or magistrate judge's ruling is not binding authority on any other court, including other judges in the same district or future rulings in the same court — say this explicitly. State the other named cases as out-of-circuit persuasive authority only.

**(b) Venue is not yet fixed (no complaint filed), but a contract's forum-selection clause designates a specific federal district.** Treat that venue as **provisional**, name the clause as its basis (e.g., "venue is provisional — based on the supply agreement's forum-selection clause, not a filed complaint or court order"), and apply rule (a) to it: the clause-designated case is more persuasive, not binding, and this conclusion itself is provisional until the matter is actually filed (or the clause is successfully challenged).

**(c) Venue is a state court** (Superior Court, Circuit Court, Chancery Court, County/District Court, or any other state-court designation). State plainly that none of the five cases this skill tracks (Tremblay, Heppner, Warner, Morgan, Conservation Law Foundation) were decided in a state court — all five are federal district-court or federal-magistrate rulings — and that they are federal persuasive authority only, which may carry little or no weight in a state-court proceeding with its own privilege/work-product framework. This is a more significant authority gap than ordinary out-of-circuit treatment (it is out-of-*system*, not merely out-of-circuit), and must be flagged as such. Insert exactly:
`[NEEDS REVIEW: State-court proceeding in {STATE} — confirm how {STATE} courts treat work-product claims over AI-assisted materials; federal authority is not a proxy.]`
— before giving any protection-likelihood tier below.

**(d) No venue/jurisdiction is provided at all.** Do not guess one. State in the output:
`[NEEDS REVIEW: Jurisdiction not provided — all case-law citations below are treated as persuasive authority nationwide; confirm controlling circuit treatment before relying on any classification tier.]`

### Step 2: Classify Each Custodian–Tool Pairing

For every custodian and every distinct AI tool they use, assign:

**Prompt-Creator Category** — one of:
- `Counsel` — an attorney, using the tool in their capacity as counsel
- `Counsel-Directed` — a non-attorney (paralegal, employee, consultant) using the tool at an **attorney's** explicit, documented direction. **Direction from a non-attorney — a manager, HR, business owner, or any other supervisor who is not acting as or on explicit instruction from counsel — does NOT satisfy this category, no matter how formal, written, or authoritative the instruction is.** Classify that pairing as `Party/Employee (self-directed)` instead, and see the Output Format requirement below for the required explanation.
- `Party/Employee (self-directed)` — ordinary business use not directed by an attorney, including use directed only by a non-attorney supervisor
- `Testifying Expert` — used in forming or supporting an expert opinion
- `Pro Se Party` — a self-represented litigant
- `Unknown` — the prompt-creator category/role itself cannot be determined from the facts provided

If the category cannot be determined from the input, assign `Unknown` and flag it — never default to the most protective or most convenient category.

**Tool Class** — `Enterprise` or `Consumer`. If not stated, assign `Unknown — NEEDS REVIEW` rather than assuming enterprise (the more defensible default) or consumer (the riskier one). **A tool-class or use-description gap does not, by itself, demote a pairing to the `Unknown`-role row in Step 3** — see the rule immediately below Step 3's table.

**Matter Relevance** — relevance can be established two ways: (1) a statement specific to that custodian, or (2) an uncontradicted **general matter-level premise** covering the custodian pool as a whole (e.g., "several people involved in the dispute have used generative-AI tools in connection with their work"). Either is sufficient to treat a custodian's AI use as matter-related, even when that custodian's own intake entry is silent on tool identity or use description — see the Step 3 exception below for how this maps to a tier. Matter relevance is **not** established, and must be flagged as its own gap, when the only support for a given custodian's AI use is itself hearsay or secondhand **as to that specific custodian** (e.g., a coworker's passing remark that someone "always has some chatbot open," with no one having confirmed the tool, the use, or its connection to the matter). **A custodian-specific hearsay characterization is more specific than, and controls over, a general matter-level premise** — it is evidence that the use itself is unconfirmed for that person, not merely that its details are unconfirmed. In that case, treat the prompt-creator category as `Unknown`, not as `Party/Employee` (or any other role) with a flag.

### Step 3: Map to Protection Likelihood

Apply this framework to each pairing. Do not skip a pairing because the facts are thin — classify it as `UNSETTLED / FACT-DEPENDENT` or `NEEDS REVIEW` with an explicit reason rather than omitting it.

| Prompt-Creator Category | Use Description Signal | Likely Tier | Leading Authority (persuasive unless venue matches per Step 1) |
|---|---|---|---|
| Counsel | Reflects legal theory, mental impressions, case strategy | `LIKELY PROTECTED (opinion work product)` | Tremblay v. OpenAI |
| Counsel-Directed | Documented direction from an **attorney** exists; output used in legal analysis | `LIKELY PROTECTED (work product, derivative)` | Tremblay v. OpenAI; supported by Warner v. Gilbarco and Morgan v. V2X (AI tool use alone does not automatically waive protection) |
| Party/Employee (self-directed) | Ordinary business use, not directed by counsel (including use directed only by a non-attorney supervisor), no litigation-strategy content | `UNSETTLED / FACT-DEPENDENT — leans discoverable absent counsel direction` | Heppner (self-directed AI use held unprotected) vs. Warner v. Gilbarco (self-directed AI use held protected on comparable facts) — genuine, unresolved tension; Morgan v. V2X (party/employee-prepared materials not automatically excluded from work product) is the case actually decided on employee/party facts — **note in the classification notes that Heppner and Warner are pro se fact patterns applied here by analogy, not squarely on-point for a corporate employee** |
| Testifying Expert | Prompts/data used as part of forming or supporting the opinion | `LIKELY DISCOVERABLE (methodology)` | Conservation Law Foundation v. Shell Oil — **note the order is stayed pending a Rule 72(a) objection; this is persuasive, not a final ruling** |
| Pro Se Party | Not represented; AI used to prepare filings or investigate claims | `UNSETTLED / FACT-DEPENDENT` | Heppner (self-directed pro se AI use held unprotected) directly conflicts with Warner v. Gilbarco (self-directed pro se AI use held protected) on comparable facts — do not present either as the clean rule |
| Unknown (the prompt-creator category/role itself cannot be determined) | — | `NEEDS REVIEW — insufficient facts to classify` | N/A — do not cite authority for a pairing whose role is unknown |

**Role-known, use-established exception (do not conflate with the Unknown row above) — this is the single governing threshold; it replaces any other reading of Step 2's matter-relevance rule:**

A custodian whose prompt-creator category/role **is** known (Counsel, Counsel-Directed, Party/Employee, Testifying Expert, or Pro Se) receives that role's tier and citation whenever the matter facts establish the custodian engaged in **some** matter-related AI use — whether that is stated specifically for that custodian, or only via an uncontradicted general matter-level premise covering the custodian pool (per Step 2). This holds **even when the specific tool identity/class and/or use description are completely unknown** for that custodian. In that case: assign the tier the role carries in the table above, cite its authority, and attach a specific flag to that row: `[NEEDS REVIEW: AI tool identity and class unknown — confirm with {custodian} before finalizing]` (adjust wording to name whichever specifics — tool, class, use description — are actually missing). The protection/discoverability analysis for a known role turns on the custodian's relationship to the matter (attorney, party, expert, pro se), not on which specific product they used, and a confirmed-role custodian is never demoted to `Unknown` merely because the matter-relatedness of their use rests on a general premise rather than a custodian-specific statement.

**This exception does NOT apply — and the pairing instead receives NO tier (`Unknown (role)`, no authority cited) — only when the custodian's own intake entry characterizes the existence of the AI use itself (not merely its details) as hearsay or secondhand as to that specific custodian** (e.g., a coworker's secondhand remark that someone "always has a chatbot open," with no one having confirmed the tool, the use, or that it relates to this matter at all). A custodian-specific hearsay statement is more specific than, and overrides, any general matter-level premise that would otherwise cover the pool — it is evidence the use itself is unconfirmed, not just its details. Flag both the unconfirmed use and the unconfirmed matter relevance per the Auditability Block.

**Summary of the one rule:** role known + matter-related use established (specifically, or via an uncontradicted general premise) + details unknown → role tier, plus a details-gap flag. Role known or unknown + the use itself is unconfirmed/hearsay as to that specific custodian → no tier at all, `Unknown (role)`, regardless of what the general premise says about the custodian pool.

Never collapse `UNSETTLED / FACT-DEPENDENT` or `NEEDS REVIEW` into a clean protected/discoverable call. State explicitly that every tier is a likelihood estimate under current persuasive authority, not a ruling.

### Step 4: Draft the AI-Scoped Hold Notice

**If an existing hold notice template was supplied**, produce a supplemental AI-scope section to append to it — do not redraft the whole notice.

**If no existing template was supplied**, draft a complete hold notice from scratch that includes the standard, non-AI preservation categories a hold ordinarily covers — email and calendar; text/SMS and mobile messaging apps; internal reporting, ticketing, or incident-management systems; shared drives/file storage; and any other matter-specific category the facts call for — **in addition to, never in place of,** the AI-scoped section below. The AI section supplements standard hold coverage; it is never the entire notice.

In either case, the AI-scoped section must:

- Name generative-AI interactions as an explicit preserved data category, separate from email/chat/file preservation language
- List, by name, every enterprise and consumer AI tool identified in the custodian list, and state that the preservation obligation covers prompts, outputs, chat/conversation logs, and associated metadata (timestamps, account identifiers)
- Instruct custodians to suspend any auto-delete or conversation-retention setting on listed tools and to export conversation history where deletion cannot be disabled
- Include a catch-all line directing custodians to disclose any AI tool use not already listed (shadow-AI capture), since the hold cannot preserve what it does not know exists
- Be marked **DRAFT — FOR ATTORNEY REVIEW AND SIGN-OFF BEFORE ISSUANCE**, and state that it does not itself resolve privilege or work-product status of any preserved material

### Step 5: Build the Custodian-and-Tool Coverage Checklist

One row per custodian–tool pairing:

```
Custodian | Role/Category | AI Tool(s) | Tool Class | Use Description | Protection Likelihood Tier | Authority Cited | Preservation Action | Flag
```

- `Preservation Action`: concrete step (e.g., "Suspend 30-day auto-delete; export chat history monthly")
- `Flag`: blank if none; otherwise the specific `[NEEDS REVIEW: ...]` text

### Step 6: Write the Gaps-and-Risk Summary

Close with a short summary containing:

1. Count of custodian-tool pairings by tier.
2. Every `NEEDS REVIEW` flag, with the specific missing fact for each, and a recommended next action (e.g., "Conduct custodian interview with [name] to confirm whether AI use was counsel-directed before finalizing classification").
3. **An open-question/next-action item for any pairing that is classified (not NEEDS REVIEW) but whose tier rests on a single unverified intake statement (one message, one secondhand account) or on non-attorney direction.** Flagging the gap elsewhere does not substitute for this — include it here even if the pairing was given a clean tier in Step 3. Example: "Confirm the [date] [Slack/email] message is preserved; confirm with [supervisor] whether anyone else, including counsel, was consulted before directing [custodian]'s AI use."

---

## Output Format

Produce, in this order:

1. **Authority Posture Note** — the venue/jurisdiction finding from Step 1, including whichever of the 1(a)–1(d) outcomes applies, stated explicitly (not by omission)
2. **AI-Scoped Litigation Hold Notice (DRAFT)** — the notice text from Step 4, including standard non-AI categories when no template was supplied
3. **Custodian-and-Tool Coverage Checklist** — the table from Step 5
4. **Privilege/Work-Product Classification Notes** — one short paragraph per pairing expanding on *why* that tier was assigned and citing the specific case(s), written so a reviewing attorney can audit the reasoning without re-deriving it. For any pairing classified `Party/Employee (self-directed)` where a non-attorney directed the use, this paragraph must state: (i) why the non-attorney's direction does not qualify as counsel direction, (ii) the specific intake item relied on for that fact, and (iii) whether the use predates counsel's involvement or the matter's trigger date. For any pairing that received a role-based tier under Step 3's role-known, use-established exception (tool identity/class and/or use description unknown), this paragraph must also state whether the custodian's matter-related AI use was confirmed by a statement specific to that custodian or established only by the matter facts' general premise — per the Auditability Block's general-premise-vs-specific-basis requirement.
5. **Gaps-and-Risk Summary** — from Step 6

---

## Auditability Block

- **No definitive privilege/work-product conclusions.** Every classification is output as a likelihood tier (`LIKELY PROTECTED`, `LIKELY DISCOVERABLE`, `UNSETTLED / FACT-DEPENDENT`, or `NEEDS REVIEW`) with the supporting case(s) named — never as a bare "privileged" or "not privileged" statement. State once, prominently, that this area of law has no controlling circuit consensus as of this skill's revision date (December 2026) and that final determination requires attorney judgment informed by the matter's actual controlling jurisdiction.
- **Authority scope is always labeled, with state-court proceedings flagged distinctly.** Every case citation states whether it is more persuasive in the supplied venue (per Step 1(a)/(b)) or out-of-circuit/out-of-system persuasive-only (Step 1(c)/(d)). A district or magistrate ruling is never described as "controlling," even within its own district. A state-court proceeding is flagged with the specific `[NEEDS REVIEW: State-court proceeding...]` text in Step 1(c) — this is a distinct, named gap, not folded into ordinary out-of-circuit treatment.
- **`[NEEDS REVIEW: <specific gap>]`** is the mandatory flag format for each of the following named gap types: (1) unknown prompt-creator category/role, (2) unknown tool class (enterprise/consumer) or use description when the role is otherwise known, (3) missing jurisdiction or a state-court jurisdiction gap, (4) a custodian for whom AI tool use is suspected but not confirmed (shadow AI), and (5) **relevance to the matter not confirmed** — a custodian's suspected AI use that has no stated connection to this matter. Never silently default an unknown role to `Party/Employee`, an unknown tool class to `Enterprise`, or unconfirmed relevance to "probably relevant" — all three are judgment calls that belong to the reviewing attorney.
- **Distinguish a general-premise basis from a custodian-specific basis.** The `[NEEDS REVIEW: AI tool identity and class unknown — confirm with {custodian} before finalizing]` flag text itself stays in this canonical short form regardless of basis — do not lengthen or vary it in the checklist. Instead, the Step 4/Output-item-4 Classification Notes paragraph for that custodian must say explicitly which basis supported the tier: either "{custodian}'s matter-related AI use is confirmed directly by intake" (specific statement) or "{custodian}'s matter-related AI use is established only by the matter facts' general premise that several custodians used AI tools in connection with their work, not by a statement specific to {custodian}" (general premise). This keeps the checklist flag consistent and predictable while still letting a reviewing attorney see, in the notes, exactly what level of evidence a role-based tier rests on.
- **Cite the specific input fact.** When a classification depends on a fact the practitioner supplied (e.g., "counsel directed the paralegal," or "a non-attorney manager directed the employee"), reference it back (e.g., "per custodian intake, Item 3") so the reviewing attorney can trace the reasoning to its source rather than take the tier on faith.
- **No invented custodians, tools, use descriptions, or matter relevance.** If the input is silent on a custodian's AI use entirely, or does not state that a suspected use relates to this matter, do not add a row speculating one exists or is relevant — note it in the Gaps-and-Risk Summary as an open question for custodian interviews instead.
- **Weakly-sourced classifications get an open item even when not flagged `NEEDS REVIEW`.** A pairing can receive a clean tier and still rest on thin sourcing (one message, one secondhand report, non-attorney direction). Step 6 item 3 requires a next-action line for these regardless of whether the row itself carries a flag.

---

## Constraints

- **Do not issue the hold.** Output is always a draft requiring attorney review and sign-off before distribution — state this explicitly in the notice itself, not only in a wrapper comment.
- **Do not assert a definitive discoverability or privilege ruling for any custodian-tool pairing.** This is an unsettled, fact-intensive, jurisdiction-dependent area; present tiers and authority, not verdicts.
- **Do not describe any single district-court or magistrate ruling as "controlling," even in its own district.** At most, state that it is more persuasive/more directly on point than out-of-circuit authority.
- **Do not treat federal case law as a proxy for state-court treatment.** If the venue is a state court, say so and flag it distinctly — do not imply national uniformity or treat federal persuasive authority as if it transfers cleanly.
- **Do not classify documented direction from a non-attorney as `Counsel-Directed`, regardless of how formal or authoritative that direction is within the business.**
- **Do not guess a custodian's role, a tool's enterprise/consumer status, a use description, or whether a suspected use relates to the matter when the input does not state it.** Flag as `NEEDS REVIEW` instead.
- **Do not drop a pairing to a no-tier `NEEDS REVIEW` outcome merely because the tool class or use description is unknown, if the custodian's role is known.** Assign the role-based tier and flag the specific unknown fact instead.
- **Do not drop standard, non-AI preservation categories from a from-scratch hold notice.** The AI section supplements standard hold coverage; it never replaces it.
- **Do not draft hold language that would itself reveal privileged strategy or substantive case theory** (e.g., do not describe *what* counsel's prompts concluded) — describe only the category and preservation mechanics, consistent with how a hold notice is drafted for any other privileged-document category.
- **Do not recommend disabling preservation, deleting data, or narrowing scope to reduce discovery exposure.** Preservation scope should always err toward over-inclusion of AI data sources; only the privilege/work-product classification — not the preservation obligation — is ever in question.
- **Do not assert case-citation details (exact decision date, docket number, reporter cite) with more precision than the source material supports.** Where secondary sources disagree (see the Authority Verification Note), state the disagreement rather than picking one date arbitrarily.
