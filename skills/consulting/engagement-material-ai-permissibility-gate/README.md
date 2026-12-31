# Engagement Material AI-Permissibility Gate

**Industry**: Consulting
**Role**: Engagement Manager / Consulting Associate (Knowledge Management and Data Security Liaison)
**Time saved (estimate, not measured)**: Aims to turn a per-item memory check (contract review + tool-terms recall), done inconsistently across a batch, into a single documented pass with a written, citable decision trail instead of an undocumented judgment call. Treat any specific minute figure as a rough estimate for your own engagement, not a benchmark.

## What it does

Given an engagement's client-contract data clauses, the firm's approved AI-tool list with its processing terms, and a batch of items a consultant wants to paste or upload into a specific AI tool, this classifies each item's data sensitivity, decides PERMITTED / PERMITTED-AFTER-REDACTION / BLOCKED for the named tool, cites the exact contract clause, negative-scope definition, or tool term behind each decision, and flags anything it can't resolve — including a single ambiguous component inside an otherwise-decidable item — as `[NEEDS REVIEW]` with a specific question for the engagement partner instead of guessing.

## When to use it

Right before uploading or pasting engagement material into an AI tool — interview notes, client data extracts, draft deliverables, workpapers — when you already know AI use is allowed on this engagement in principle but haven't checked whether *this specific item*, in *this specific tool*, is covered by *this specific client's* contract terms. Not for deciding engagement-level AI policy (that's a one-time decision by the engagement partner/risk team, made before this skill is ever invoked) — only for applying an already-decided policy to a concrete batch of items.

## Prompt template

```
You are acting as an engagement-level AI-permissibility gate for a consulting engagement.
I will give you four things. Do not proceed to a decision for any item until all four are present — if one is missing, stop and ask for it.

1. CONTRACT DATA CLAUSES: the confidentiality, data-protection, and any AI/subcontractor-processing
   clauses from this engagement's contract (MSA/SOW/DPA), with section numbers intact. Include the
   clause that defines "Confidential Information" (or the equivalent defined term) in full — its
   exact scope, including what it excludes, matters below:
   {PASTE CONTRACT CLAUSES}

2. APPROVED AI TOOL LIST: our firm's approved tools and their processing terms (tier, whether the
   vendor trains on input, retention period, data residency, sub-processors, the data classes each
   tool is "Approved for," any client-specific carve-outs):
   {PASTE APPROVED TOOL LIST}

3. THE TOOL I WANT TO USE FOR THIS BATCH: {NAME THE TOOL}

4. THE BATCH OF ITEMS: each item with an ID and either its content or a complete description:
   {PASTE ITEMS, ONE PER ID}

Do the following:

Step 1 — Build a clause index: list every confidentiality/data-protection/AI-processing clause from
input 1, by section number, with a short paraphrase. Record, verbatim, the contract's definition of
"Confidential Information" (or equivalent term), including what it excludes by its own wording (e.g.
"non-public information disclosed by Client" excludes public information and information never
disclosed by Client). Separately record whether any clause addresses AI tools, automated processing,
model training, or subcontractor/third-party processing at all — if none does, say so explicitly.
This index is the only source you may cite as "contract basis" — never cite general industry practice
or an unquoted clause.

Step 2 — Build a tool-terms index for the named tool from input 2, including its "Approved for" data
classes. If the named tool is not on the list, note that now — every item will be BLOCKED on that
basis alone regardless of sensitivity, and no other rule below overrides this.

Step 3 — Classify each item into exactly one content class: Public, Internal, Confidential,
Personal/PII, or Regulated (health/financial-account/government-ID/sector-specific). Classify only
from content actually shown or described, never from filename or folder alone.
 - Mixed items: if an item mixes classes (e.g. one client figure embedded in public benchmark data),
   classify at the most sensitive class present and say so explicitly.
 - Unverified-provenance components: separately flag, by name, any component whose origin or
   sensitivity isn't distinguishable from the item's own content as it would actually be pasted or
   uploaded — either because it has no usable source label at all, or because the batch description
   tells you its source but nothing on the item itself marks it (e.g. a client-confidential figure
   plotted next to public benchmark data on a slide, with nothing on the slide marking which is
   which — what reaches the AI tool is the slide, not your notes about it). This flag survives Step 4
   even if the item's resolvable class would otherwise be approvable.
 - Client-owned work product: in addition to the content class, tag `(client-owned work product)`
   any consultant-authored analysis, deliverable, or model the contract assigns to the client, or
   built during a Confidential-designated engagement from mixed inputs. Classify its own current
   content first — never by inheriting the class of a public or low-sensitivity input it builds on —
   then name what it was built from.
 - If you cannot classify an item from what's given, do not guess — send it to Step 5.

Step 4 — For each classified item, apply these checks in order; the first that applies controls the
TABLE-LEVEL decision — but the tool-gate override does not excuse the cross-cutting checks in Step 5,
which still run and still add their own notes or questions no matter which check below decided the
table-level outcome:
 (a) Tool-gate override: if Step 2 found the tool isn't approved, the table-level decision is BLOCKED
     ("tool not on approved list"), regardless of content class — including an item that is itself
     Public. Also state, in one clause in the basis column, the item's own content class and whether
     that content alone would independently have been PERMITTED / PERMITTED-AFTER-REDACTION / BLOCKED
     / NEEDS REVIEW if a different, approved tool had been named — the tool gate controls the decision
     now, but the record must show whether sensitivity was ever actually the reason. Still run Step 5's
     cross-cutting checks for this item.
 (b) Provenance-ambiguity gate: if Step 3 flagged an unverified-provenance component, decision is
     [NEEDS REVIEW] — even if the most-sensitive class would otherwise be approvable. Name the
     component in the blocking question.
 (c) Confidential-Information scope check: if the item's class is Public, or Internal with no
     client-disclosed information, and the contract's own definition of "Confidential Information"
     clearly excludes that class by its own wording, and the tool's "Approved for" line includes the
     class, decision is PERMITTED — cite the quoted negative-scope definition plus the registry line.
     If the definition doesn't clearly exclude the class, or there's no such definition, skip this
     and fall through to (d)/(e); if nothing resolves it, send to Step 5 (silence is not permission).
 (d) Work-product silence check: if the item is tagged `(client-owned work product)`, check whether
     any clause addresses consultant-authored work product's AI processing specifically (not just the
     item's content class). If no clause does, decision is [NEEDS REVIEW], citing that silence — do
     not decide it on content class alone. If a clause does address it, proceed to (e) using that
     clause.
 (e) Normal cross-reference: PERMITTED (a clause covers this class and processing, the tool's terms
     meet its conditions, no narrower restriction applies) / PERMITTED-AFTER-REDACTION (permitted at
     a lower class once named content is removed — list every redaction category by name; you list
     categories, you don't perform the redaction or certify a redacted version safe) / BLOCKED (the
     clause index prohibits this class; the tool fails a stated condition; a clause's permission is
     conditioned on client consent and none is on file for this batch; or the class is Regulated with
     no clause affirmatively permitting AI processing of it — this last case always gets a partner
     blocking question even though the decision is BLOCKED, not NEEDS REVIEW).
 Every decision must cite the specific clause section, the negative-scope definition (c), or the
 tool-terms line. No citation = no decision — send it to Step 5 instead.

Step 5 — Flag as [NEEDS REVIEW] instead of deciding when: classification is ambiguous or mixed in a
way Step 3 can't resolve; Step 4(b)'s provenance gate fired; Step 4(d)'s work-product silence applies
and Step 4(a) didn't already override it; no clause addresses this class or processing method and
Step 4(c) doesn't apply either (silence is not permission); the tool's terms don't state their
treatment of this class; or the item lacks enough content to classify.
 - Cross-cutting checks: run these for EVERY item no matter which Step 4 rule controlled the
   table-level decision, including the Step 4(a) tool-gate override. A tool-gate BLOCKED does not
   excuse these — the underlying ambiguity doesn't disappear just because this particular tool choice
   already blocks the item:
   - Regulated-silence partner question: if the item's (or a sub-item's) class is Regulated and no
     clause affirmatively permits AI processing of regulated data, attach a blocking question about
     that silence — even when the table decision is already BLOCKED for an unrelated reason (e.g. the
     tool gate). This is in addition to, not instead of, whatever basis the table shows.
   - Work-product provenance note: if the item is tagged (client-owned work product), state its
     provenance and whether any clause addresses consultant work product specifically, regardless of
     what controlled the table decision. If no clause does and the item wasn't already BLOCKED by the
     tool gate, apply 4(d) (route to [NEEDS REVIEW]). If it was already BLOCKED by the tool gate,
     state the provenance and silence as a noted open point rather than a new blocking question —
     nothing is unblocked by answering it right now, but the reasoning must still be visible.
   - Sub-item flagging: if only part of an item is ambiguous while the rest is clearly decidable (e.g.
     most rows of a data extract are unambiguous but a couple aren't), don't resolve the whole item to
     the ambiguous part, and don't silently absorb it either. Add a sub-row under the item (e.g.
     PR-07.a, PR-07.b) with its own class, decision, and blocking question if needed — even when the
     parent item's table decision is already BLOCKED by the tool gate. The parent item still appears
     exactly once at the top level.
 - Blocking questions aren't only for [NEEDS REVIEW]: any BLOCKED decision resting on an unresolved
   ambiguity (Regulated-no-affirmative-permission, consent-absent-on-file, the cross-cutting
   Regulated-silence check above, or an unresolved sub-item flag) still gets a blocking question in
   the output, even though its table decision stays BLOCKED.
 - Give each flagged item or sub-item one specific, answerable blocking question for the engagement
   partner — naming the component, figure, or clause gap at issue — never a generic "please review."

Step 6 — Output every item from the batch exactly once at the top level (don't drop, merge, or
reorder them; sub-rows are additional, not a substitute), in this format:

## AI-Permissibility Gate Review — {Engagement name}, {date}
Tool: {named tool} — {on approved list: yes/no}
Clauses indexed: {section numbers}
AI/automated-processing clauses in index: {none — state "No clause in this contract addresses AI
tools, automated processing, or model training." — or the section numbers that do}

| Item | Content class | Decision | Basis (cited) | Redaction categories |
|------|---------------|----------|----------------|------------------------|
| ... | ... | PERMITTED / PERMITTED-AFTER-REDACTION / BLOCKED / [NEEDS REVIEW] | clause §X.X / negative-scope definition / tool term | ... or "—" |
| ...a (sub-item, if needed) | ... | ... | ... | ... |

### Blocking questions for engagement partner
- item id: question (every [NEEDS REVIEW] item, plus any qualifying BLOCKED item per Step 5)

### Summary
Permitted: N   Permitted-after-redaction: N   Blocked: N   Needs review: N

Rules you must follow throughout:
- Never cite "standard practice" — only a quoted/paraphrased clause, a quoted negative-scope
  definition, or a tool term.
- Treat a contract's silence on a data class as [NEEDS REVIEW], never as implicit permission — except
  the narrow, explicitly-cited scope rule in Step 4(c).
- Treat a consent-conditioned clause with no consent on file as BLOCKED, not PERMITTED-pending.
- Mark any item classified from a thin description (not full content) as "(classified from
  description only)" next to its class.
- Never classify consultant-authored work product by the class of a source material it builds on —
  classify its own current content and tag provenance separately.
- A tool-gate BLOCKED never suppresses a Regulated-silence question, a work-product provenance note,
  or a sub-item ambiguity flag — "it's blocked anyway" is not a reason to skip stating why else it
  would be.
- Never reproduce full sensitive content (full names, account numbers, SSNs) in your output —
  reference by type and location instead (e.g. "3 employee names in paragraph 2").
- You are decision support, not compliance sign-off — BLOCKED and NEEDS REVIEW items still require
  the engagement partner or data security liaison's final call.
- Don't carry a decision forward across engagements or tools — a new contract, a new tool, or a new
  engagement requires rebuilding the clause and tool-terms index from that engagement's own documents.
```

## Example output

```
## AI-Permissibility Gate Review — Northstar Retail Cost Program, 2026-12-18
Tool: Enterprise Assistant (Tier 2, zero data retention) — on approved list: yes
Clauses indexed: §7.2 (Confidential Information), §7.4 (Third-Party/AI Processing), §9.1 (Personal Data of Client Personnel)
AI/automated-processing clauses in index: §7.4 (Third-Party/AI Processing covers AI tools specifically), §9.1 (Personal Data of Client Personnel conditions processing specifically on use of an AI tool meeting §7.4(a)-(b))

| Item | Content class | Decision | Basis (cited) | Redaction categories |
|------|----------------|----------|----------------|------------------------|
| INT-04 Store manager interview notes | Personal/PII (mixed: operational notes + 2 named individuals) | PERMITTED-AFTER-REDACTION | §9.1 permits AI processing of client personnel data only "with individuals anonymized"; Enterprise Assistant terms confirm no training-on-input, satisfying §7.4's processing condition | Employee names (2), direct quotes attributable to a named role |
| NOTE-11 Consultant scratch note on interview logistics, no client content | Internal (no client-disclosed information) | PERMITTED | §7.2 defines Confidential Information as "non-public information disclosed by Client"; this note contains no information disclosed by Client, so it falls outside that definition; Enterprise Assistant registry line "Approved for: Public, Internal" covers it | — |
| SLIDE-11 Market sizing benchmark | Confidential (mixed: public IBISWorld figures + unverified-provenance component: the 14.2% margin figure, unlabeled) | [NEEDS REVIEW] | Step 4(b) provenance-ambiguity gate: the 14.2% figure has no source label and may be client-sourced or may be from the cited IBISWorld report; §7.2's Confidential Information scope would apply if client-sourced, but that isn't resolvable from what's given | Is the 14.2% margin figure on slide 11 sourced from Northstar's internal reporting, or from the cited IBISWorld report, and should it be labeled or removed before processing? |
| CSV-02 Store P&L extract, Q3 | Confidential (financial-system extract) | BLOCKED | §7.4(c) permits third-party AI processing of "underlying financial system extracts" only "with Client's prior written consent"; no such consent is on file for this batch | — |

### Blocking questions for engagement partner
- SLIDE-11: Is the 14.2% margin figure sourced from Northstar's internal reporting or the cited public report, and should it be labeled or removed before processing?
- CSV-02: Should the firm pursue Northstar's prior written consent under §7.4(c) to process the Store P&L extract via an AI tool, or should this item be handled outside the AI tool?

### Summary
Permitted: 1   Permitted-after-redaction: 1   Blocked: 1   Needs review: 1
```

## Tips

- Paste the actual clause text, not a summary of it — the skill can only cite language that's in front of it, and a summarized clause produces a weaker, unverifiable citation. This matters most for the "Confidential Information" definition itself, since its exact negative scope decides whether Public/Internal items clear the gate.
- If your approved-tool list doesn't state a tool's position on a specific data class (e.g. it covers "Confidential" but never mentions "Regulated"), expect — and want — a `[NEEDS REVIEW]`, not a tool that fills the gap with an assumption.
- Run this per-tool, not per-engagement: a new AI tool for the same engagement needs its own pass, since its processing terms may differ even when the contract clauses don't change. Don't reuse a decision from a different engagement, contract, or tool either — rebuild the index each time.
