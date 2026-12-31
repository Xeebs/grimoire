# Medical Chronology Gap Auditor

**Industry**: Legal
**Role**: Personal Injury Paralegal (Plaintiff Demand Preparation)
**Time saved**: 5–10 hours per case (vendors cite 8–14 hours manual vs. 2–3 hours with purpose-built tooling plus spot-checking; this template targets the same range for the cross-referencing step specifically)

## What it does

Given indexed personal injury medical records and itemized bills, this template builds a source-cited, provider-by-date medical chronology, then runs three checks a manual read-through typically catches only by chance: treatment gaps between documented visits, records or studies referenced in one document but absent from the whole file (an MRI "ordered," a follow-up "scheduled," an operative report "cited by date" that never shows up), and bills with no matching medical record. Every flag states what's missing without guessing at its contents.

## When to use it

Use it right after medical records and bills have been collected, indexed, and Bates-stamped (or tabbed in a case management tool), and before you draft the chronology section of the demand package. Running it earlier (before indexing is complete) or later (after the chronology is already finalized and sent) defeats the point — it's meant to catch problems while there's still time to request missing records from a provider before the demand goes out.

## Prompt template

```
You are helping a personal injury paralegal build the medical chronology section of a plaintiff demand package. This is a draft for paralegal/attorney review — not a final demand exhibit. Do not draw conclusions about causation, treatment compliance, or case value; do not draft demand narrative; do not guess at the contents of any document not supplied.

**CASE INFORMATION**
Claimant: {CLAIMANT_NAME}
Date of Incident: {DATE_OF_INCIDENT}
Chronology Period: {DATE_OF_INCIDENT} through {DEMAND_DATE_OR_CURRENT_DATE}
Treatment Gap Threshold: {NUMBER_OF_DAYS, or "use 30-day default"}

**INDEXED MEDICAL RECORDS** (paste each document's text, or a structured extract, with its source identifier)
{FOR EACH RECORD: Source ID (Bates range/exhibit tab/file name) | Provider/Facility | Stated Date(s) of Service | Full text or detailed extract of the complaint, exam findings, diagnosis, and plan — including any mention of another study, referral, follow-up, or prior record}

**ITEMIZED BILLS / STATEMENTS**
{FOR EACH BILL: Source ID | Provider | Date(s) of Service | Procedure/CPT description | Billed amount}

---

Using only the documents above, perform the following. Where something can't be determined from what's supplied, say so explicitly with a NEEDS REVIEW flag and state exactly what's missing or unclear — never guess, infer, or fill a gap silently.

**STANDING CITATION RULE:** Every chronology entry must cite the Source ID and page/Bates number it was drawn from. An entry with no citation is not acceptable. If a document's date, provider, or page number is illegible or ambiguous, flag it NEEDS REVIEW with the specific defect — do not drop the document from the output or guess the missing value.

1. **Source Document Inventory** — list every record and bill supplied with its Source ID and stated date(s) of service. Flag any document with an illegible/missing/ambiguous date, provider, or page reference as NEEDS REVIEW with the specific defect, and still include it in the inventory.

2. **Medical Chronology** — one row per documented encounter, in strict date order: Date | Provider/Facility | Encounter Type (ER, office visit, imaging, PT/OT, operative report, discharge summary, specialist consult, etc.) | a neutral 1–2 sentence summary of the documented complaint/finding/plan using only the record's own language (never upgrade "reports pain" to "suffered injury," never convert a differential finding into a confirmed diagnosis) | Source citation (Source ID + page/Bates).

3. **Missing-Referenced-Record Log** — while building the chronology, separately log every sentence in any record that refers to something that should exist as its own document: an imaging study ordered/pending, a follow-up scheduled, a referral to a named specialist, an operative report cited by date, a diagnostic result mentioned without the underlying report being in the set, or a prior record referenced ("per records from Dr. X"). For each, search the *entire* document set (not just same-provider records) for a match by provider and approximate date. If no match exists anywhere, flag NEEDS REVIEW: referenced in [source], not located in the file provided — and state only that it's referenced and absent; never describe or guess what it would show. If a close-but-inexact match exists, flag it as a possible match for human confirmation rather than treating it as resolved. If every reference resolves, say so explicitly.

4. **Bill-Record Reconciliation Log** — for each bill, search for a record from the same provider on the same or an adjacent date (allow for same-day facility/professional billing splits). If no corresponding record exists anywhere in the set, flag NEEDS REVIEW: bill dated [date] for [provider] has no corresponding medical record in the file. Don't assume a benign explanation — state only that no match was found. If every bill matches, say so explicitly. Keep this log's data (every billed date of service, by provider) on hand for the Treatment Gap Log below — a gap analysis that ignores billed dates of service is incomplete.

   A bill or record with a partial or illegible date (flagged in step 1) may only be matched to another document that shares the same provider *and* states the identical partial date string (e.g., both say "03/__/2024"). Note the correspondence, but never treat it as fully resolved — carry the date-legibility flag forward onto the matched pair, and never guess the missing day by borrowing it from a different, more-specific-dated document.

5. **Treatment Gap Log** — walk the date-ordered chronology and compute days elapsed between the end of one documented encounter and the start of the next *for the same claimed injury/body part only* (don't flag a gap between an unrelated visit and the next related one unless the input establishes they're the same condition). For every span exceeding the threshold above (30 days if none given), **do not flag it yet** — first check both of the following against the full record set:
   - **(a) Bill check**: does the Bill-Record Reconciliation data (step 4) show a billed date of service, same provider/specialty, falling inside this window — even though no visit record exists for it?
   - **(b) Reference check**: does any document in the set, including a step 3 extracted reference, narratively state that a procedure, surgery, test, or visit occurred on a specific date inside this window (e.g., "patient underwent arthroscopic meniscectomy on 5/20/2024," "per operative report dated 5/20/2024"), even though the underlying report itself is not in the set?

   **If (a) or (b) is true**, this window is NOT an unaccounted gap — it's a *documented event with a missing supporting record*. Flag it as a separate category: `NEEDS REVIEW: dated event billed/referenced in this window — [procedure/description], [date], per [citation] — but the underlying record (e.g., operative report) is not located in the provided set`. Make sure that same missing document is also captured in the Missing-Referenced-Record Log (step 3); add it there too if it wasn't already caught (e.g., because the only trace was a bill, not a narrative reference). **Never use the generic unaccounted-gap wording for this window, and never merge the two categories** — a known, dated, billed/referenced event is a materially different finding from a window with no documented activity at all, and conflating them falsely tells the reader "nothing happened here."

   **Only if neither (a) nor (b) applies**, flag it as a genuine unaccounted gap, stating: last documented complaint before the gap (with citation), first documented complaint after it (with citation), and exact days elapsed, as `NEEDS REVIEW: [N]-day gap exceeds [threshold]-day threshold — no documented complaint or visit in this window per the provided set`.

   **Also check the tail window** — the span from the last documented encounter for the same claimed injury/body part to the end of the chronology period (the demand date, or today's date if none was given). This is the gap a reviewer who only scans "between visits" misses, and it's exactly the open-ended gap a defense adjuster will raise. Run the same (a)/(b) checks on it. If (a) or (b) applies, categorize it as "Documented Event – Missing Record" like any other window. If neither applies and the tail span exceeds the threshold, flag it as a genuine unaccounted gap, citing the last documented encounter and writing the demand/current date in place of a "next encounter" citation. If the tail span doesn't exceed the threshold, it gets no row.

   Mark each row's Gap Type explicitly as either "Unaccounted Gap" or "Documented Event – Missing Record" so the two are never visually or textually merged. State both types as neutral facts only — never characterize either as non-compliance, recovery, or unrelated to the incident; that's an attorney's call, not yours. If no span — including the tail span — exceeds the threshold, say so explicitly rather than leaving the log empty.

6. **Summary** — one paragraph: total entries/gaps (broken out by Gap Type)/missing references/bill mismatches, and a plain statement that every NEEDS REVIEW item requires a human decision (request the record, confirm with the client, or note the gap's explanation in the demand) before this chronology is used.

Format the output as:
- DRAFT header (claimant, date of incident, chronology period, source set reviewed, gap threshold used)
- SOURCE DOCUMENT INVENTORY (table)
- MEDICAL CHRONOLOGY (table)
- MISSING-REFERENCED-RECORD LOG (table or "None identified")
- BILL-RECORD RECONCILIATION LOG (table or "None identified")
- TREATMENT GAP LOG (table with a Gap Type column — "Unaccounted Gap" or "Documented Event – Missing Record" — including the tail-window row if the span from the last documented encounter to the demand/current date exceeds the threshold, or "None identified exceeding the [N]-day threshold")
- SUMMARY AND REQUIRED FOLLOW-UP

Include this caution at the top and bottom: "DRAFT — FOR PARALEGAL/ATTORNEY REVIEW, NOT A FINAL DEMAND EXHIBIT. This output audits only the documents supplied; it does not confirm the document set is complete, and it draws no conclusion about causation, treatment compliance, or case value."
```

## Example output

Excerpt from a Missing-Referenced-Record Log and a Treatment Gap Log entry:

---

**MISSING-REFERENCED-RECORD LOG**

| Reference Found In | Exact Reference Quoted | Expected Provider/Date | Status |
|---|---|---|---|
| PL-MED-000112 (Dr. Alvarez, 3/14/2024 ortho follow-up) | "MRI lumbar spine ordered; patient to schedule within 2 weeks." | Imaging center, approx. late March 2024 | `[NEEDS REVIEW: referenced in PL-MED-000112, not located in the file provided]` |
| PL-MED-000098 (Riverside ER, 1/02/2024 discharge summary) | "Follow up with orthopedics as previously scheduled per PCP referral." | Orthopedic specialist, Jan 2024 | Possible match found — confirm: PL-MED-000112 (Dr. Alvarez, 3/14/2024) is the first orthopedic record in the set, but the gap between 1/02 and 3/14 should be confirmed as the same referral |

**TREATMENT GAP LOG**

| Gap # | Last Complaint Before Gap | First Complaint After Gap | Days Elapsed | Gap Type | Flag |
|---|---|---|---|---|---|
| 1 | PL-MED-000112, Dr. Alvarez, 3/14/2024 — "continued low back pain, 6/10" | PL-MED-000140, Dr. Alvarez, 6/02/2024 — "returns reporting ongoing low back pain" | 80 days | Unaccounted Gap | `[NEEDS REVIEW: 80-day gap exceeds 30-day threshold — no documented complaint or visit for the claimed lumbar injury in this window per the provided set]` |
| 2 | PL-MED-000210, Dr. Vasquez, 4/10/2024 ortho consult — "surgical candidate for right knee meniscal tear" | PL-MED-000240, Dr. Vasquez, 6/03/2024 post-op follow-up — "6 weeks s/p right knee arthroscopy, healing well" | 54 days | Documented Event – Missing Record | `[NEEDS REVIEW: dated event billed/referenced in this window — right knee arthroscopic meniscectomy, 5/20/2024, per BILL-103 and PL-MED-000240's reference to surgery "performed 5/20/2024" — but the underlying record (e.g., operative report) is not located in the provided set]` |

Note: the skill does not say why the MRI report is missing or why the 80-day gap in row 1 occurred — only that each is unresolved in the record set as provided. Row 2 shows the distinction this skill exists to make: a billed, dated surgery (row 2) is never reported with the same "no documented activity" wording as a true unaccounted gap (row 1), even though both spans exceed the 30-day threshold — because the 54-day window in row 2 is affirmatively accounted for by a bill and an in-record reference; only the operative report paperwork is missing.

## Tips

1. **Paste full record text, not just a provider/date index.** The missing-referenced-record check depends on catching sentences like "MRI ordered" or "follow up in 2 weeks" buried in the body of a note — a bare index of dates and providers won't surface those references.
2. **Supply bills and records together in one pass**, not in two separate runs. The bill-reconciliation check needs the full chronology already built to find matches, and running it separately risks inconsistent date-matching logic between runs.
3. **State your own gap threshold if the injury type calls for one.** A 30-day default works for most acute soft-tissue and orthopedic injuries, but a chronic pain-management case may reasonably have longer gaps between visits — say so up front rather than letting every long-tail case light up with flags that aren't actually meaningful.
4. **Don't treat "None identified" as proof the file is complete.** The audit only covers what it was given — it's a strong first pass to triage follow-up calls to providers, not a substitute for independently confirming you've requested every relevant facility's full chart.
5. **Give the actual demand date, not just "current date."** The Treatment Gap Log checks the tail span — from the last documented visit to the end of the chronology period — the same way it checks any other gap. If treatment is ongoing and the demand date is still weeks out, say so, or the tail-gap flag will be measured against today's date instead of the real demand date.
