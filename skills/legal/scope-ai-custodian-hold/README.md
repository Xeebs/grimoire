# AI-Custodian Litigation Hold Scoper

**Industry**: Legal
**Role**: In-House Counsel / Litigation Associate (litigation hold issuance and scoping)
**Time saved**: ~2–3 hours per hold (replaces manual research into the current, actively-splitting case law on AI-prompt discoverability each time a hold touches an AI-using custodian)

---

## What it does

Drafts a litigation hold notice that explicitly names generative-AI tools, prompts, outputs, and chat logs as a preserved custodian data category, and — for each custodian-tool pairing — classifies the likely work-product/discoverability treatment under the active 2026 case-law split (Tremblay v. OpenAI, United States v. Heppner, Warner v. Gilbarco, Morgan v. V2X, Conservation Law Foundation v. Shell Oil). It never asserts a definitive privilege conclusion — it outputs likelihood tiers with cited authority and flags everything it cannot determine from the facts given, including jurisdictional gaps (especially a state-court proceeding, where none of these federal cases were decided).

## When to use it

Invoke this prompt the moment a litigation hold is triggered (demand letter, complaint, subpoena, internal incident, or regulatory inquiry) and you know or suspect that any custodian — counsel, employee, or a testifying expert — has used a generative-AI tool (enterprise or consumer) in connection with the matter or in the ordinary course of business. Use it to produce both the hold notice language and the supporting classification analysis a supervising attorney needs to sign off on scope.

Do NOT use this to issue a hold without attorney review, and do not rely on its classification tiers as a final privilege ruling — this is an unsettled, fact-intensive, jurisdiction-dependent area of law as of late 2026, and the output is a drafting aid, not legal advice.

---

## Prompt template

Copy the full prompt below. Replace the three uppercase input placeholders — `{MATTER_FACTS}`, `{CUSTODIAN_LIST}`, and `{EXISTING_TEMPLATE}` — with your actual matter facts before submitting. Lowercase/mixed-case tokens like `{STATE}` or `{custodian}` are NOT input placeholders — they are examples of text the model fills in itself when generating flags and output rows; leave them as-is in the template.

---

You are assisting in-house counsel or a litigation associate in scoping a litigation hold to cover generative-AI tool use. As of December 2026, case law on whether AI prompts/outputs are protected work product or discoverable is actively splitting depending on who created the prompt. Use these five cases, and these caveats about their verification status:

- **Tremblay v. OpenAI, Inc.** (N.D. Cal., Aug. 8, 2024, No. 23-cv-03223-AMO): counsel-directed prompts reflecting attorney mental impressions, and the resulting outputs, are opinion work product.
- **United States v. Heppner** (S.D.N.Y., Feb. 17, 2026, 2026 WL 436479): a pro se criminal defendant's self-directed AI-generated materials held protected by neither privilege nor work product — he was not directed by counsel.
- **Warner v. Gilbarco, Inc.** (E.D. Mich.; decided the same week as Heppner in February 2026 per practitioner commentary — secondary sources disagree on the exact day, so treat it as unconfirmed): on comparable pro se, self-directed facts, the court reached the opposite result — the litigant's own ChatGPT-assisted drafting was protected, and AI use alone did not waive protection. Heppner and Warner are in genuine, unresolved tension on self-directed AI use.
- **Morgan v. V2X, Inc.** (D. Colo., Mar. 30, 2026, No. 25-cv-01991-SKC-MDB): Rule 26(b)(3) work product protects materials a party — not only counsel — prepares in anticipation of litigation, and third-party AI tool use does not automatically waive that protection. (Note: this is D. Colo., not E.D. Mich. — do not conflate it with Warner's venue.)
- **Conservation Law Foundation v. Shell Oil Co.** (D. Conn., No. 3:21-cv-00933; magistrate order May 18, 2026, **stayed June 3, 2026** pending a Rule 72(a) objection): ordered a testifying expert's AI prompts produced as part of her methodology. Treat this as persuasive, not a final ruling, because the order is currently stayed.

These citations were checked against practitioner commentary, not a primary Westlaw/Lexis pull — treat exact dates/dockets flagged above as unconfirmed where noted, and tell me explicitly if you cannot verify a detail rather than stating it as fact. There is no controlling circuit (or, for a state-court matter, controlling-court) consensus on this question. Do not present any classification as a final ruling — always output a likelihood tier with the supporting case(s) named.

**Matter facts**:
{MATTER_FACTS}
Include: short case description, claims/causes of action, the preservation trigger event and date, and jurisdiction/venue as one of: (a) a specific federal court + district, filed or provisional via a contract's forum-selection clause (say which); (b) a specific state court (e.g., "Superior Court of Fulton County, Georgia"); or (c) "not yet determined."

**Custodian list**:
{CUSTODIAN_LIST}
For each custodian, provide (leave a field blank and say "unknown" rather than guessing if you don't have it):
- Name/role
- Prompt-creator category: Counsel / Counsel-Directed (a non-attorney acting at an **attorney's** explicit direction — direction from a non-attorney manager, HR, or business owner does NOT qualify, however formal or documented) / Party-Employee (self-directed, ordinary business use, including use directed only by a non-attorney) / Testifying Expert / Pro Se Party / Unknown
- AI tool(s) used, and whether each is Enterprise (firm/company-licensed, IT-administered) or Consumer (personal account) — or "unknown"
- Brief description of what the tool was used for
- Whether this use is confirmed to relate to this matter, or only suspected/secondhand with relevance unconfirmed

**Existing hold template or house scope language** (optional):
{EXISTING_TEMPLATE}

---

Now do the following:

**STEP 1 — Authority Posture.** State the trigger event/date and venue, then apply exactly one of:
- Federal venue matches one of the five cases' deciding court → that case is "more persuasive" in this matter, **never "controlling"** (a single district/magistrate ruling binds no other court, not even others in the same district) — all others are out-of-circuit persuasive only.
- No complaint filed yet, but a contract's forum-selection clause designates a federal district → treat that venue as provisional (name the clause), and apply the rule above to it, noting the conclusion itself is provisional.
- Venue is a **state court** → state plainly that none of the five cases were decided in a state court, that all five are federal persuasive authority only, and that this is a bigger gap than ordinary out-of-circuit treatment (out-of-*system*, not just out-of-circuit). Insert exactly: `[NEEDS REVIEW: State-court proceeding in {STATE} — confirm how {STATE} courts treat work-product claims over AI-assisted materials; federal authority is not a proxy.]` before giving any tier below.
- No venue given at all → write exactly: `[NEEDS REVIEW: Jurisdiction not provided — all case-law citations below are treated as persuasive authority nationwide; confirm controlling circuit treatment before relying on any classification tier.]`

**STEP 2 — Classify every custodian-tool pairing.** Assign a Prompt-Creator Category and a Tool Class. Remember: non-attorney direction is never `Counsel-Directed`, no matter how formal. If role or tool class can't be determined, mark "Unknown — NEEDS REVIEW" for that field — never default an unknown role to Party-Employee or an unknown tool class to Enterprise.

Matter relevance can be established two ways: (1) a statement specific to that custodian, or (2) an uncontradicted **general premise** covering the custodian list as a whole (e.g., "several people involved in the dispute have used generative-AI tools in connection with their work"). Either is enough to treat a custodian's AI use as matter-related, even if that custodian's own entry is silent on which tool or what it was used for — see Step 3's role-known exception for how that still earns a tier. It is NOT enough, and you must instead treat the whole pairing as role-`Unknown`/NEEDS REVIEW (no tier, no cited authority, flagging both the unconfirmed use and the unconfirmed matter relevance), when the only support for a *specific* custodian's AI use is hearsay or secondhand as to that person (e.g., a coworker's passing remark that someone "always has a chatbot open," with nothing else confirmed). A custodian-specific hearsay statement overrides a general premise — it says the use itself is unconfirmed for that person, not just its details.

**STEP 3 — Map each pairing to a Protection Likelihood Tier** using this framework:
- Counsel, strategy/mental-impressions content → LIKELY PROTECTED (opinion work product) — cite Tremblay v. OpenAI
- Counsel-Directed, documented direction from an attorney exists → LIKELY PROTECTED (work product, derivative) — cite Tremblay; supported by Warner v. Gilbarco and Morgan v. V2X
- Party/Employee self-directed, ordinary business use (including non-attorney-directed use) → UNSETTLED / FACT-DEPENDENT, leans discoverable absent counsel direction — cite the Heppner vs. Warner v. Gilbarco tension, and Morgan v. V2X as the case actually on employee/party facts; note that Heppner/Warner are pro se cases applied here by analogy, not squarely on point
- Testifying Expert, used to form or support an opinion → LIKELY DISCOVERABLE (methodology) — cite Conservation Law Foundation v. Shell Oil, noting the order is stayed
- Pro Se Party → UNSETTLED / FACT-DEPENDENT — cite the direct Heppner/Warner v. Gilbarco conflict on pro se facts; do not present either as the clean rule
- Unknown role (the category itself can't be determined) → NEEDS REVIEW — insufficient facts; do not cite authority
- **Role known AND a matter-related use is established — specifically, or only via the general matter-wide premise from Step 2 — but tool class/use description unknown** → do NOT drop to NEEDS REVIEW with no tier. Assign the role's tier above, cite its authority, and attach the canonical flag `[NEEDS REVIEW: AI tool identity and class unknown — confirm with {custodian} before finalizing]` to that row (keep this flag text in this short form regardless of basis). Then, in STEP 4's Classification Notes for that custodian, state explicitly whether the matter-related use was confirmed by a statement specific to that custodian or established only by the general premise — this is where the distinction belongs, not in the checklist flag text.
- **AI use itself is hearsay/secondhand as to that specific custodian** (e.g., a coworker's passing remark about one person, nothing else confirmed) → this is NOT the same as the exception above, even if the general matter-wide premise would otherwise cover this custodian — the custodian-specific hearsay statement controls. Treat it as Unknown role, no tier, no authority, flagging both the unconfirmed use and the unconfirmed matter relevance. Only an unknown *role*, or AI use that is itself unconfirmed/hearsay-only as to that custodian, gets the no-tier NEEDS REVIEW outcome — a role-known custodian is never demoted to Unknown just because their use rests on the general premise rather than a custodian-specific statement.

Never collapse an UNSETTLED or NEEDS REVIEW pairing into a clean protected/discoverable call.

**STEP 4 — Draft the AI-scoped hold notice.** If I gave you an existing template, produce only a supplemental AI-scope section to append to it. If I did NOT give you a template, draft a complete notice from scratch that includes the standard non-AI preservation categories (email/calendar, text/SMS/mobile messaging, internal reporting/ticketing/incident systems, shared drives, and any matter-specific category) **in addition to** the AI section — never AI-only. The AI section (in either case) must: name generative-AI interactions as an explicit preserved category separate from email/chat/file preservation; list every named enterprise and consumer AI tool and state the obligation covers prompts, outputs, chat logs, and metadata; instruct custodians to suspend auto-delete/retention settings or export history where it can't be disabled; include a catch-all line requiring custodians to disclose any AI tool use not already listed; and be marked "DRAFT — FOR ATTORNEY REVIEW AND SIGN-OFF BEFORE ISSUANCE," stating this draft does not itself resolve privilege or work-product status.

**STEP 5 — Build the coverage checklist**, one row per custodian-tool pairing, columns: Custodian | Role/Category | AI Tool(s) | Tool Class | Use Description | Protection Likelihood Tier | Authority Cited | Preservation Action | Flag.

**STEP 6 — Write a Gaps-and-Risk Summary**: (1) count pairings by tier; (2) list every NEEDS REVIEW flag with the specific missing fact and a recommended next action; (3) add a separate open-question/next-action item for any *classified* pairing (not itself NEEDS REVIEW) whose tier rests on a single unverified statement or on non-attorney direction — e.g., "Confirm the [date] Slack message is preserved; confirm with [supervisor] whether anyone else, including counsel, was consulted before directing [custodian]'s AI use."

**Critical constraints**:
- Never issue the hold — always a draft for attorney sign-off.
- Never assert a definitive privilege/discoverability ruling — tiers and cited authority only.
- Never call a single district/magistrate ruling "controlling," even in its own district.
- Never treat federal case law as a proxy for how a state court would rule — flag that gap distinctly.
- Never classify non-attorney direction as Counsel-Directed, no matter how formal.
- Never guess a custodian's role, tool class, use description, or matter relevance — flag as NEEDS REVIEW.
- Never drop a role-known pairing to no-tier NEEDS REVIEW just because the tool or use description is unknown — this applies whether the matter-related use was confirmed specifically for that custodian or only via the general matter-wide premise; only a custodian-specific hearsay statement about that person's use forces the no-tier outcome.
- Never omit standard non-AI preservation categories from a from-scratch notice.
- Never narrow preservation scope to reduce discovery exposure — only the privilege classification is ever uncertain, not the duty to preserve.
- Never state a case's decision date, docket, or reporter cite more precisely than the source material supports — flag disagreements instead of picking one arbitrarily.

Output, in order: (1) Authority Posture Note, (2) AI-Scoped Litigation Hold Notice (DRAFT), (3) Custodian-and-Tool Coverage Checklist, (4) Privilege/Work-Product Classification Notes — one paragraph per pairing, citing sources back to the specific intake fact; for any pairing classified Party/Employee (self-directed) where a non-attorney directed the use, this paragraph must state: (i) why the non-attorney's direction does not qualify as counsel direction, (ii) the specific intake item relied on for that fact, and (iii) whether the use predates counsel's involvement or the matter's trigger date; for any pairing that got a role-based tier under the tool-unknown exception (Step 3), this paragraph must also state whether that custodian's matter-related use was confirmed specifically for them or only via the general matter-wide premise, (5) Gaps-and-Risk Summary.

---

## Example output (excerpt)

**Authority Posture Note**: Trigger event: demand letter received 2026-11-03 alleging breach of a supply agreement. Venue not yet filed; the supply agreement's forum-selection clause designates E.D. Mich. — treated as provisional. Warner v. Gilbarco (E.D. Mich.) is therefore more persuasive here than the other cases, but not binding, even within that district; Tremblay, Heppner, Morgan, and Conservation Law Foundation remain out-of-circuit persuasive authority only.

**Coverage Checklist (excerpt)**:

```
Custodian | Role/Category | AI Tool(s) | Tool Class | Use Description | Protection Likelihood Tier | Authority Cited | Preservation Action | Flag
J. Alvarez, Outside Counsel | Counsel | Claude for Enterprise | Enterprise | Legal research on breach theory and damages exposure | LIKELY PROTECTED (opinion work product) | Tremblay v. OpenAI | Suspend org-level retention override; export conversation log monthly | —
R. Kim, Paralegal | Counsel-Directed | Claude for Enterprise | Enterprise | Compiled contract timeline at J. Alvarez's written direction | LIKELY PROTECTED (derivative work product) | Tremblay; Warner v. Gilbarco | Same as above | —
D. Osei, VP Operations | Party/Employee (self-directed) | ChatGPT (personal account) | Consumer | Drafted internal summary of the dispute for his own notes, not at counsel's direction | UNSETTLED / FACT-DEPENDENT — leans discoverable absent counsel direction | Heppner vs. Warner v. Gilbarco (unresolved tension, applied by analogy); Morgan v. V2X | Instruct Osei to export/preserve chat history; disable auto-delete if present | [NEEDS REVIEW: Confirm with Osei whether counsel had any contact with him before this use — changes tier materially]
M. Petrov, Damages Expert (retained, testifying) | Testifying Expert | Unknown tool | Unknown | Used an AI tool to build the damages model underlying his report | LIKELY DISCOVERABLE (methodology) | Conservation Law Foundation v. Shell Oil (order stayed pending objection) | Require Petrov to identify and preserve the specific tool and full prompt/output history | [NEEDS REVIEW: Tool identity and class (enterprise/consumer) unknown — follow up with expert before finalizing]
```

Petrov's row shows the role-known/tool-unknown rule in action: his role (Testifying Expert) is known, so he still gets a tier and a citation — only the tool identity is flagged, not the whole classification.

---

## Tips

1. **Give the real prompt-creator category, not your best guess — and distinguish attorney direction from managerial direction.** The single biggest driver of the output's accuracy is whether you can state, factually, who directed each custodian's AI use. A manager or HR director telling an employee to use a tool is not the same as counsel directing them to — the model will NOT upgrade the former to `Counsel-Directed`, so don't expect it to if you report it that way. If you don't know who directed the use yet, say "unknown" — the skill will flag it for a custodian interview rather than silently assuming the more (or less) protective answer.

2. **Always supply venue, even if tentative — and say whether it's state or federal.** "Not yet filed, likely E.D. Mich. based on contract's forum clause" is more useful than leaving it blank. If your matter is in a state court, say so explicitly — the model will flag that none of the five tracked cases were decided in a state court, which is a materially bigger authority gap than ordinary out-of-circuit treatment.

3. **Re-run this skill when a new AI-using custodian surfaces.** Litigation holds are refreshed periodically; if a custodian interview reveals previously-unknown AI tool use (a common "shadow AI" discovery), feed the updated custodian list back through the skill rather than hand-patching the notice — it keeps the checklist and classification notes consistent.
