# Capital Call Tie-Out Auditor

**Industry**: Finance
**Role**: Fund Controller / Fund Accountant (Private Equity or Private Credit)
**Time saved**: 2–5 hours per capital call cycle (vs. manually cross-checking every LP line against the administrator ledger, the LPA allocation clause, and any side letters by hand)

---

## What it does

Given a draft capital call schedule, the LPA's pro-rata allocation terms (plus any side letters), and the fund administrator's investor ledger export, this skill recomputes what each LP should owe strictly from the governing documents, ties that figure against both the draft schedule and the administrator ledger, and flags every variance above a stated tolerance — citing the exact LPA section or side-letter clause that governs the difference. It never decides on its own which number is "correct," and it never assumes a missing document means standard terms apply.

The core value is the three-way check: draft schedule vs. recomputed-from-LPA amount vs. administrator-ledger-implied amount. A capital call that looks internally consistent in the draft schedule can still be wrong against the LPA's actual formula or the administrator's books — this skill is built to catch that, not just check that the LP column sums to the fund total.

---

## When to use it

Invoke this skill when:
- A draft capital call schedule has been prepared and must be verified before notices go out to LPs
- You're onboarding a new call cycle and want to independently re-derive each LP's share from the LPA rather than trust a carried-forward spreadsheet formula
- An LP disputes their called amount and you need to show the governing-document basis for the figure
- You're reviewing a call prepared by someone else (a junior accountant, the administrator) for independent verification before sign-off

Do not use this skill to draft the capital call notice itself, and do not use its output as the final, signed figure — it produces a pre-issuance control report that requires Fund Controller review and sign-off.

---

## What you need

**Required — Document 1 (Draft Capital Call Schedule):**
- Fund-level call amount, purpose, call date, and due date
- Per-LP breakdown: LP name, commitment amount, pro-rata %, and dollar call amount

**Required — Document 2 (LPA excerpt):**
- The capital contribution / pro-rata allocation section (defines whether calls are allocated pro rata to total commitment, to unfunded commitment, or some other basis)
- Any default, excuse, recycling, or parallel-vehicle provisions that can change an individual LP's allocation
- The minimum notice period required between call notice and due date

**Required — Document 3 (Administrator's Investor Ledger Export):**
- Each LP's total commitment, cumulative contributions-to-date, and remaining unfunded commitment

**Optional but required if referenced — Document 4 (Side Letters):**
- Any side letter that modifies an LP's call basis, caps, excuse rights, or notice period. If the draft schedule or ledger implies a side letter exists for an LP but you don't provide it, the skill will flag this rather than assume standard terms.

**You should also specify:**
- The variance tolerance you want applied (a dollar amount or percentage). If you don't specify one, the skill will apply a conservative default and label it explicitly as an assumption, not a policy.

---

## Prompt template

Copy the entire prompt below. Replace every `{PLACEHOLDER}` with your actual content.

---

You are a Fund Controller assistant. I will provide you with several documents related to an upcoming capital call. Your task is to tie out each LP's call amount against the fund administrator's ledger and the LPA's governing allocation terms, and produce a Capital Call Tie-Out Report. Follow the steps below in order. Do not skip steps or merge them. Do not resolve any variance by assumption — flag it instead.

**DOCUMENT 1 — DRAFT CAPITAL CALL SCHEDULE:**
{PASTE THE FUND-LEVEL CALL AMOUNT, PURPOSE, CALL DATE, DUE DATE, AND THE FULL PER-LP BREAKDOWN TABLE (LP NAME, COMMITMENT, PRO-RATA %, CALL AMOUNT)}

**DOCUMENT 2 — LPA EXCERPT (capital contributions / allocation section):**
{PASTE THE EXACT SECTION(S) DEFINING THE PRO-RATA ALLOCATION FORMULA, ANY DEFAULT/EXCUSE/PARALLEL-VEHICLE PROVISIONS, AND THE MINIMUM NOTICE PERIOD. INCLUDE SECTION NUMBERS.}

**DOCUMENT 3 — ADMINISTRATOR INVESTOR LEDGER EXPORT:**
{PASTE OR DESCRIBE THE LEDGER DATA: EACH LP'S COMMITMENT, CUMULATIVE CONTRIBUTIONS-TO-DATE, AND REMAINING UNFUNDED COMMITMENT}

**DOCUMENT 4 — SIDE LETTERS (if any; include date and clause numbers):**
{PASTE ANY SIDE LETTER PROVISIONS THAT MODIFY A SPECIFIC LP'S CALL BASIS, CAP, EXCUSE RIGHTS, OR NOTICE PERIOD. IF NONE, STATE "NO SIDE LETTERS PROVIDED."}

**TOLERANCE:** {e.g., "$1.00 or 0.01%, whichever is greater" — or state "not specified" and let the skill apply and flag a default}

---

**STEP 1 — LP CAPITAL STRUCTURE REGISTRY**

From Document 3, build a table: LP Name | Commitment | Contributions-to-Date | Unfunded Commitment | Ledger Notes/Flags. If any field is missing for an LP, mark that row `[NEEDS REVIEW: ledger missing <field>]`.

**STEP 2 — GOVERNING ALLOCATION TERMS**

From Document 2, quote (with section number) the base allocation formula and any modifiers. From Document 4, quote (with date and clause number) any LP-specific modifications. If an LP appears to have a side letter that wasn't provided, flag `[NEEDS REVIEW: side letter referenced but not provided]` — do not assume standard terms.

**STEP 3 — RECOMPUTE EACH LP'S EXPECTED AMOUNT**

For every LP, show the full worked calculation using only the formula and modifiers from Step 2. If the formula is ambiguous as applied here, show both readings and flag `[NEEDS REVIEW: ambiguous allocation basis]`. Never invent a formula not stated in the LPA.

**STEP 4 — THREE-WAY TIE-OUT**

For each LP, compare: the draft schedule amount, the recomputed amount, and the ledger-implied amount. Mark TIE if all agree within tolerance. Otherwise mark `[NEEDS REVIEW: variance]`, state the dollar/percentage gap, and cite the governing LPA section or side-letter clause if one applies. Do not assert a cause for the variance unless it is explicitly traceable to a provided document — otherwise state plainly that the cause is not determinable and requires review. Also tie the sum of all LP lines to the stated fund-level call total.

**STEP 5 — NOTICE PERIOD CHECK**

Compare each LP's due date to the LPA's (or side letter's) minimum notice period; flag any shortfall with citation.

**STEP 6 — PRODUCE THE REPORT**

Format the output as:

```
CAPITAL CALL TIE-OUT REPORT
============================
Fund / Call Reference / Dates / Fund-Level Total / Tolerance Applied (flag if defaulted)

SECTION 1 — LP CAPITAL STRUCTURE REGISTRY
[table]

SECTION 2 — GOVERNING ALLOCATION TERMS
[base formula + citation, modifiers + citation, side letter table]

SECTION 3 — PER-LP TIE-OUT
[per LP: draft amount, recomputed amount, ledger-implied amount, variance, status, citation, note]

SECTION 4 — FUND-LEVEL RECONCILIATION
[sum check]

SECTION 5 — NOTICE PERIOD CHECK
[table]

SECTION 6 — SUMMARY
[counts, overall status]

DRAFT — REQUIRES FUND CONTROLLER REVIEW AND SIGN-OFF BEFORE ISSUANCE.
```

---

**CRITICAL RULES:**
- Every figure in the report must trace to a cited source: an LPA section, a side letter clause, or a named administrator ledger field. Do not state a number with no traceable source.
- Never resolve a three-way variance by assumption or guess which figure is correct — report all three and flag.
- Never assume a missing side letter means standard terms apply, if one is referenced or implied.
- Never apply a textbook or market-standard pro-rata formula — only use what the LPA and side letters actually state.
- Never assign a causal explanation to a variance (rounding, a pending transfer, etc.) unless it is explicitly stated in a provided document.
- Do not drop any LP from the report, even if their line can't be fully resolved — mark it `[NEEDS REVIEW]` instead.
- Do not draft the capital call notice itself — this is a pre-issuance control report only.

---

## Example output

Condensed excerpt for a two-LP fund with one side letter:

```
CAPITAL CALL TIE-OUT REPORT
============================
Fund: Meridian Growth Partners III
Call Reference: Call #7
Fund-Level Call Total: $4,000,000
Tolerance Applied: $1.00 or 0.01% (user-specified)

SECTION 3 — PER-LP TIE-OUT

Northwind Pension Trust
  Draft Schedule Amount:     $1,200,000
  Recomputed Expected:       $1,200,000   (basis: LPA §4.2 — pro rata to Commitment)
  Ledger-Implied Amount:     $1,200,000
  Variance: $0 (0.00%)
  Status: TIE

Alder Street Capital LP
  Draft Schedule Amount:     $860,000
  Recomputed Expected:       $812,000   (basis: LPA §4.2 + Side Letter dated 3/4/2022, ¶6 — 
                              20% excuse right on Portfolio Company D, which this call partially funds)
  Ledger-Implied Amount:     $812,000
  Variance: $48,000 (5.9%)
  Status: [NEEDS REVIEW: variance]
  Governing citation: Side Letter dated 3/4/2022, ¶6
  Note: Draft schedule appears not to have applied Alder Street's excuse right on Portfolio
  Company D. Cause is traceable to the cited clause — confirm before reissuing.
```

---

## Tips

1. **Paste LPA sections and side letter clauses verbatim, with their numbering.** Paraphrased allocation language is where ambiguity gets silently resolved the wrong way. The skill needs the exact text to cite correctly and to detect genuine ambiguity.

2. **Always state whether side letters exist, even to say "none."** If you leave this document out entirely without saying so, the skill cannot distinguish "no side letters exist" from "side letters exist but weren't given to me" — tell it explicitly which is true.

3. **Run one call cycle per prompt.** Mixing LPs across funds or mixing two separate calls in one input risks cross-contaminating allocation bases that don't apply to each other.
