---
name: side-letter-mfn-election-scope-tracker
description: Given a fund's LPA, the full set of issued side letters, and an investor's most-favored-nation (MFN) election request, builds a provision-by-provision comparison matrix, determines which provisions the requesting investor may actually elect and under what conditions, and tracks notice and election deadlines — for Private Fund Counsel and Fund Compliance Managers running an MFN election cycle.
industry: finance
role: Private Fund Counsel / Fund Compliance Manager
trigger: A fund has closed (or reached a subsequent closing) and an investor invokes its side letter's MFN clause — or the GP is running a scheduled MFN election cycle across the investor base — and counsel must compare that investor's MFN scope against every other side letter and the LPA, decide what is actually electable, and track the election/notice window before it lapses.
---

## Context

Counsel or the compliance manager has, or needs to assemble, four things:

1. The **LPA** (or equivalent governing agreement) — the baseline terms every investor holds absent a side letter, and usually the source of the MFN mechanic itself if it is fund-wide rather than letter-specific (e.g., an LPA provision requiring the GP to notify a defined investor class of MFN-eligible terms within a set period after each closing).
2. The **requesting investor's own side letter**, containing the MFN clause being invoked — its scope (what categories of terms it reaches: economic terms only, all terms, a named list), its carve-outs (terms expressly excluded, e.g. key-person provisions, GP-specific accommodations, terms tied to a different investor's regulatory status), and any conditions (minimum commitment thresholds, same-class/same-series requirements, tiering by commitment size).
3. The **full universe of other side letters** issued for this fund (or the subset the GP represents is complete) — each containing the provisions that are candidates for election.
4. The **election request or MFN notice** — either the investor's letter invoking the clause, or the GP's own notice triggering the cycle — which starts the clock on any notice/response window.

Side letter MFN scope is drafted inconsistently across funds and even across letters within the same fund: "economic terms" is sometimes defined, sometimes not; carve-outs are sometimes a closed list, sometimes open-ended ("and other terms the GP determines in its reasonable discretion are not economic in nature"); and conditions like "comparable economics" or "similarly situated investor" are judgment calls the documents themselves don't resolve. This skill does not resolve those judgment calls — it maps every provision, states what the documents say, and routes anything the documents don't settle back to counsel as a flagged item rather than picking an answer.

---

## Instructions

Follow these steps in sequence. Do not skip Step 2 (scope extraction) by jumping straight to the comparison matrix — the matrix is meaningless without first fixing what the requesting investor's MFN clause actually reaches.

### Step 1 — Inventory the inputs

List what was provided: the LPA, the requesting investor's side letter, each other side letter supplied (by investor name or designation), and the election request/notice with its date. State explicitly which of the four input categories are missing or incomplete. If the GP represents that a set of side letters is "complete" but the LPA, a closing binder, or a side letter index references an investor or letter not included in what was provided, flag it:
`[NEEDS REVIEW: side letter for [Investor] referenced in [source] but not provided — comparison is incomplete without it]`
Do not proceed as if the provided set is exhaustive when the inputs themselves suggest otherwise.

### Step 2 — Extract the requesting investor's MFN scope

From the requesting investor's own side letter, extract and quote (not paraphrase):
- The MFN clause itself, with paragraph/section citation
- What it covers (all terms / economic terms only / a named list of provision types)
- Express carve-outs (terms excluded from election)
- Conditions precedent to election (minimum commitment, same share class/series, time limits, GP consent, non-duplication of an already-held comparable term, and — where the MFN clause itself requires it — that the other investor's term is more favorable than the requesting investor's own corresponding term, if any; cite the requesting investor's baseline term on that point, or the LPA baseline if the requesting investor holds no side letter term addressing it)
- The scope language's own ambiguity, if any — e.g., an undefined term like "comparable economic terms" or a discretionary carve-out ("as the GP reasonably determines")

Present this as the **MFN Scope Summary**. Any undefined or open-ended term must be flagged inline rather than interpreted:
`[NEEDS REVIEW: "[term]" is undefined in [Side Letter §X] — scope depends on this interpretation; do not treat as resolved]`

### Step 3 — Extract operative provisions from the LPA and every other side letter

For each provision found in the LPA (as the baseline) and in each other side letter, record: the provision type (e.g., management fee discount, co-invest right, excuse/exclusion right, key-person provision, advisory committee seat, reduced carry, reporting enhancement, most-favored-nation stacking right), the exact language with section/paragraph citation, and the holder (LPA baseline applies to all; a side letter provision is held by its named investor only).

Present this as the **Provision Inventory**, grouped by provision type, each row citing its source document and section.

If a provision is supplied only as a paraphrase or bracketed summary rather than verbatim text, record it in the inventory but flag it inline:
`[NEEDS REVIEW: [provision] supplied in summary form, not verbatim text — confirm exact language before finalizing determination]`
Do not treat a summary as equivalent to the operative language for scope or electability purposes — a summary can omit a condition or exclusion that only the verbatim text would show.

### Step 4 — Build the comparison matrix and determine electability

For each provision in the inventory (excluding provisions already held by the requesting investor in its own side letter, which are not election candidates), work through these checks **in order**. Resolve at the first check that settles the outcome — do not let a later, unresolved check override an already-dispositive result.

1. **Dispositive condition check (resolve first).** If any stated condition — a commitment threshold, class/series requirement, timing requirement, or similar factual precondition — is unmet on facts confirmed in the input, the determination is **Not Electable**, citing only the unmet condition. This holds even if a separate scope qualifier on the same provision (e.g., an undefined "economically comparable" standard) is independently unresolved — an unmet condition that is confirmed on the facts is dispositive on its own, and the unresolved qualifier is noted but does not change the result or force a Cannot Determine.
2. **Scope check.** If no condition is dispositively unmet, determine whether the provision falls within the scope defined in Step 2: is it within a covered category, more favorable than the requesting investor's own corresponding term where the MFN clause requires that comparison, and not excluded by a named carve-out?
   - **Economic-terms classification convention.** Where the scope category is "economic terms" (or an equivalent undefined phrase) and the documents never define it: treat fee, carried interest, expense, and distribution terms as **presumptively economic**, and mark them within scope on that presumption — citing the presumption explicitly (e.g., "presumed economic term; no stated exclusion or unmet condition applies") — absent a stated exclusion or unmet condition that says otherwise. Treat any provision type that is not clearly a fee/carry/expense/distribution term (governance rights, reporting mechanics, transfer rights, excuse/exclusion rights, and anything else) as **not** covered by this presumption; if its categorization within "economic terms" (or the relevant named category) is genuinely unclear from the documents, mark it **Cannot Determine** and flag exactly which categorization question is open.
3. **Conditions check.** If the provision is within scope and not resolved by checks 1–2, confirm the remaining stated conditions are met by the requesting investor based only on facts given in the input.
4. **Determination**: **Electable** (within scope, no exclusion applies, all conditions met), **Not Electable** (state which scope limit or unmet condition excludes it, with citation — including a Step-1 dispositive condition), or **Cannot Determine** (a scope category, an undefined qualifier, or a factual precondition remains ambiguous or unconfirmed after checks 1–3, and nothing dispositive resolves it).

Never mark a provision **Electable** or **Not Electable** on an undefined term, a GP discretionary call, or a fact not present in the input (e.g., the requesting investor's actual commitment amount, or whether two fee structures are "comparable") unless Step 1's dispositive-condition rule or the Step 2 economic-terms presumption already resolves it. Mark genuinely unresolved cases **Cannot Determine** and flag:
`[NEEDS REVIEW: electability of [provision] turns on [specific undefined term / unconfirmed fact] — requires GP/counsel confirmation before election response]`

### Step 5 — Track notice and election deadlines, and their status

From the LPA and the side letters, extract every deadline governing this cycle: the GP's deadline to notify eligible investors of newly available MFN terms after a closing or other trigger, the investor's deadline to make its election once notified, any investor confirmation deadline following a GP response, and any sunset provision (e.g., MFN rights expire a fixed period after the final closing). For each milestone, determine:

- **Trigger Event**: the actual date stated in the input that starts *this specific* clock — e.g., the Final Closing date, the date the MFN Notice was received, the date the election request was received, the date the GP issued its response. This is frequently a different date from the review's reference/"as-of" date. **The deadline is always trigger event date + the governing period stated in the provision — never the reference date + the period.** Confusing the two is the single most common error in this step; check the input for the actual trigger date before calculating.
- **Deadline**: trigger event date plus the stated period, with citation to the governing provision.
- **Status** — classify every milestone as one of:
  - `Met (date)` — the obligated party's action is confirmed in the input to have occurred on or before the deadline. Cite the date and the input fact that confirms it (e.g., "MFN Notice received Dec 18, 2026, per side letter correspondence — satisfies the GP's Dec 30, 2026 deadline").
  - `Open` — the deadline has not yet passed as of the reference date, and no satisfying event is on record.
  - `Lapsed` — the deadline has passed as of the reference date with no satisfying event on record in the input.
  - `Pending trigger` — this milestone's own clock has not started because its trigger event has not yet occurred (e.g., a 15-day investor confirmation window that runs from a GP response the input shows has not been issued yet). For a `Pending trigger` row, state what event starts the clock and that the input shows it has not happened — do not invent or estimate a deadline date for it.
- **Days Remaining**: compute this **only** for rows marked `Open`, as (Deadline − Reference Date). Leave it blank (not zero, not a countdown, not "overdue") for `Met`, `Lapsed`, and `Pending trigger` rows — their status already conveys where they stand.
- **Consequence if Missed**: quote (with citation) whatever the governing provision states happens if the deadline lapses — e.g., deemed waiver of the provision for the fund's term, forfeiture, an automatic extension. If the documents state no consequence, say so explicitly rather than leaving the column blank.

If no reference date is given, do not assume today's date silently; flag:
`[NEEDS REVIEW: no reference date provided for deadline calculation — supply the notice date or closing date this clock runs from]`
The reference date is used only to classify Open vs. Lapsed and to compute Days Remaining — it is never the anchor for computing a deadline itself.

### Step 6 — Produce the output

Assemble the sections below into one document. Consolidate every flag raised in Steps 1–5 into the closing Open Items section — do not leave flags buried only in the body.

---

## Output Format

```
MFN ELECTION SCOPE REVIEW — AI-ASSISTED, REQUIRES COUNSEL REVIEW
==================================================================
Fund:                   [from inputs, or [NEEDS REVIEW] if not provided]
Requesting Investor:    [name / designation from inputs]
Election Trigger:       [investor-invoked election / scheduled GP MFN cycle]
Reference Date:         [explicit date supplied, or [NEEDS REVIEW] if none given]

──────────────────────────────────────────────
I. INPUT INVENTORY
──────────────────────────────────────────────
[What was provided / what is missing, per Step 1]

──────────────────────────────────────────────
II. MFN SCOPE SUMMARY — [Requesting Investor]
──────────────────────────────────────────────
MFN Clause (verbatim):   [quote] — [Side Letter §X]
Coverage:                [all terms / economic terms only / named list]
Carve-outs:               [list, with citations]
Conditions:               [list, with citations]
Scope ambiguities:        [flags, if any]

──────────────────────────────────────────────
III. PROVISION INVENTORY (LPA + all other side letters)
──────────────────────────────────────────────
| Provision Type | Holder | Source | Citation | Language Summary |
|---|---|---|---|---|
| ... | ... | LPA / Side Letter — [Investor] | §X.XX / ¶X | ... |

──────────────────────────────────────────────
IV. COMPARISON MATRIX AND ELECTABILITY
──────────────────────────────────────────────
| Provision | Source (Investor/§) | Within MFN Scope? | Conditions Met? | Electability | Basis / Citation |
|---|---|---|---|---|---|
| ... | ... | Yes/No/Cannot Determine | Yes/No/N/A/Cannot Determine | Electable / Not Electable / Cannot Determine | ... |

──────────────────────────────────────────────
V. NOTICE AND ELECTION DEADLINE TRACKER
──────────────────────────────────────────────
| Milestone | Governing Provision | Trigger Event (date) | Deadline | Status | Days Remaining (Open only) | Consequence if Missed | Citation |
|---|---|---|---|---|---|---|---|
| ... | ... | ... | ... | Met (date) / Open / Lapsed / Pending trigger | ... | ... | ... |

──────────────────────────────────────────────
VI. OPEN ITEMS FOR COUNSEL REVIEW
──────────────────────────────────────────────
[Consolidated list of every NEEDS REVIEW flag from Steps 1–5]

This review is AI-assisted and does not constitute legal advice or a final
electability determination. It does not bind the GP, the fund, or the
requesting investor, and does not draft the election response itself —
every Electable/Not Electable/Cannot Determine call requires counsel
confirmation before any response is sent.
```

---

## Auditability

- **Input gaps**: marked `[NEEDS REVIEW: ...]`, naming exactly what document, section, or fact is missing (e.g., a referenced but unprovided side letter, an unconfirmed commitment amount, a missing reference date).
- **Low-confidence / undecidable scope calls**: a provision is marked **Cannot Determine** — never guessed as Electable or Not Electable — whenever its outcome turns on an undefined term (e.g., "comparable economic terms," "similarly situated investor"), a GP-discretionary carve-out, or a fact not present in the input. The flag states precisely which term or fact is unresolved.
- **Citations**: every provision, scope condition, carve-out, and deadline in the output cites its specific source — document name/investor designation and section or paragraph number (e.g., "Side Letter — Investor D, ¶4(b)" or "LPA §9.3"). A claim about what a document says without a citation is not acceptable output.
- **Electability is always a determination for counsel confirmation, not a final answer**: even "Electable" and "Not Electable" rows are phrased as determinations drawn from the documents as provided, not as a binding conclusion the GP or investor may rely on without review.
- **Deadlines are never computed from an assumed date**: if no explicit reference date (notice date, closing date, or "as of" date) is supplied, the deadline tracker flags the gap rather than defaulting to today's date or any other assumed anchor. Even when a reference date is supplied, every deadline is calculated from its own trigger event date plus the governing period — the reference date is used only to set Status (Open/Lapsed) and Days Remaining, never as the deadline anchor itself.
- **Milestone status is never left to look like an open countdown once it has been satisfied or has lapsed**: every row in the deadline tracker carries an explicit Status (`Met (date)` / `Open` / `Lapsed` / `Pending trigger`), and Days Remaining is computed only for `Open` rows — a satisfied or lapsed milestone, or one whose own trigger hasn't occurred yet, is never shown as a live countdown.
- **Presumptions are stated as presumptions, not silent defaults**: the economic-terms classification convention (fee/carry/expense/distribution terms presumed economic absent a stated exclusion or unmet condition) and the dispositive-condition rule (an independently unmet condition controls even if another qualifier on the same row is unresolved) are both applied transparently — the output names which rule produced the result, so counsel can see where a convention, not the documents alone, did the work.

---

## Constraints

- Do not treat a side letter set as complete when the LPA, closing binder, or another side letter references an investor or letter not supplied — flag the gap instead of comparing only against what you have.
- Do not resolve an undefined or discretionary MFN scope term (e.g., "comparable economic terms," "as the GP reasonably determines") by picking the more or less permissive reading. Mark it Cannot Determine and flag it.
- Do not mark a provision Electable or Not Electable based on a fact not stated in the input (e.g., assuming the requesting investor's commitment size, share class, or regulatory status where the input is silent).
- Do not draft the election response letter, the investor's election notice, or any legal argument for or against electability — this skill produces the scope map and deadline tracker that inform that drafting, not the drafting itself.
- Do not compute or imply a deadline from an assumed "today." Require an explicit reference date and flag its absence.
- Do not compute a deadline from the review's reference date. A deadline is always trigger event date (as stated in the input) plus the governing period; the reference date is only for Status (Open/Lapsed) and Days Remaining.
- Do not show a milestone that has already been met or has already lapsed as a live countdown. Every deadline row must carry a Status, and Days Remaining applies only to Open rows.
- Do not invent or estimate a deadline date for a milestone whose own trigger event has not occurred yet (e.g., a confirmation window that runs from a GP response not yet issued). Mark it Pending trigger and state what starts the clock.
- Do not let an unresolved scope qualifier on a provision override an independently dispositive, confirmed-on-the-facts unmet condition on that same provision — the unmet condition controls and the determination is Not Electable; note the unresolved qualifier without using it to force a Cannot Determine.
- Do not leave "economic terms" (or an equivalent undefined scope category) unresolved for fee, carried interest, expense, and distribution provisions. Apply the stated economic-terms presumption and cite it; reserve Cannot Determine for provision types that presumption doesn't cover.
- Do not treat a provision supplied only as a summary or paraphrase as equivalent to verbatim text — flag it as supplied in summary form.
- Do not silently omit a provision found in a supplied side letter from the inventory because it looks immaterial or clearly non-economic — every provision found must appear in the inventory, even if the electability determination is "Not Electable, carved out."
- Do not present vendor- or market-standard MFN practice as the governing rule for this fund. Every scope and electability conclusion must trace to this fund's own LPA and side letters, not to general private-funds market practice.
