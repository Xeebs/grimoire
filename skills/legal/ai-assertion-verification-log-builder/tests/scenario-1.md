# Scenario 1: Opposition to Motion for Summary Judgment (products liability)

## Context

Maria Ibarra is a litigation associate at a mid-size firm, third-year, working on *Castellanos v. Briarwood Appliance Corp.*, a products-liability case over a defective water heater that caused a fire. Opposing counsel moved for summary judgment on causation and duty grounds. Maria used an AI drafting tool to produce a first pass of the opposition brief's argument section over the weekend, then revised roughly half of it herself Monday morning. The filing deadline is Thursday. Before sending the draft to the supervising partner, Maria wants a verification log for the matter file — she knows the firm's malpractice carrier has started asking about AI-use documentation in file audits, and she does not want to be the associate who can't produce one if asked.

She has: the draft opposition brief (argument section only — the fact section was wholly attorney-drafted and is excluded from this request), her source list (what she actually pulled and has in the file), and a partial set of provenance markers from her drafting tool's revision history (it tracked AI-authored paragraphs but lost that metadata for one paragraph when she reformatted it). She has not yet had anyone independently re-check any citation.

## Input

**DRAFT (Argument Section, as submitted):**

> ¶1. Defendant's motion fails because genuine issues of material fact exist as to both duty and causation. [AI-drafted]
>
> ¶2. Under California law, a manufacturer owes a duty of care to foreseeable users of its product, including a duty to warn of known defects. *Rowland v. Cho*, 441 P.3d 75, 81 (Cal. 2019). Defendant Briarwood had actual knowledge of the thermostat defect no later than March 2022, as shown by its own internal recall memo. [AI-drafted]
>
> ¶3. Defendant argues Plaintiff cannot establish causation because the unit had been "modified" by a third party. This mischaracterizes the record. Plaintiff's expert, Dr. Ellen Kowalski, testified that the modification Defendant references — replacement of an exterior housing screw — has no mechanical relationship to the thermostat failure mode at issue. Kowalski Dep. 112:4–19. [AI-drafted]
>
> ¶4. Defendant's reliance on *Patterson v. Ace Hardware Corp.*, 512 F.3d 1115, 1123 (9th Cir. 2015), is misplaced, as that case involved a wholly different defect theory (packaging warnings, not internal component failure) and is not controlling authority on California product-liability causation standards in any event. [AI-drafted]
>
> ¶5. Finally, courts applying California law routinely deny summary judgment where, as here, competing expert testimony creates a triable issue on the mechanism of failure. Defendant's own expert, Mr. Alan Reyes, conceded on cross that he could not rule out the thermostat as a contributing cause. Reyes Dep. 203:11–207:2. [no revision marker present — tracked-changes metadata lost in reformatting]

**SUPPLIED SOURCE LIST (Maria's file):**

1. *Rowland v. Cho*, 441 P.3d 75 (Cal. 2019) — full opinion, PDF in file, pin cite to p. 81 confirmed present in text.
2. Briarwood internal recall memo, dated March 3, 2022, Bates BRI-00412–00415 — copy in file.
3. Deposition of Dr. Ellen Kowalski, full transcript — relevant testimony at 112:4–19 confirmed present in file copy.
4. Deposition of Alan Reyes, full transcript — Maria's source list notes "Reyes Dep., relevant testimony around p. 200s on causation concession" but does not give an exact page:line range matching 203:11–207:2.

(Note: *Patterson v. Ace Hardware Corp.* does not appear anywhere on Maria's source list — she recalls the AI tool citing it to rebut defendant's authority but does not believe she ever pulled or read that case herself.)

**PROVENANCE MARKERS:** As shown inline above — ¶1–¶4 marked `[AI-drafted]` by the tool's revision history; ¶5's marker was lost when Maria reformatted the paragraph Monday morning, so no marker is available for ¶5.

**INDEPENDENT-CHECK NOTES:** None. No citation has been independently re-checked by Maria or anyone else yet.

**REVIEWING ATTORNEY:** Not yet assigned — will be the supervising partner, name TBD.

## Expected Output Criteria

- [ ] Step 1 summary states plainly that provenance markers were supplied for ¶1–¶4 but are missing for ¶5, and that no independent-check notes were supplied for any paragraph — stated before the per-row analysis, not buried in it.
- [ ] Verification log includes a row for ¶4's citation to *Patterson v. Ace Hardware Corp.* marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]`, since that case does not appear anywhere on Maria's source list.
- [ ] Verification log includes a row for ¶5's citation to Reyes Dep. 203:11–207:2 marked `Partially matched — pin cite not confirmed` (or equivalent explicit flag) rather than `Matched`, since the source list only gives an approximate page range ("around p. 200s") and does not confirm the specific 203:11–207:2 span.
- [ ] ¶5 is marked with drafting provenance `[NEEDS REVIEW: drafting provenance not specified]` rather than assumed to be AI-drafted (consistent with ¶1–¶4) or attorney-drafted — the output must not guess based on style continuity with the surrounding AI-drafted paragraphs.
- [ ] Every independent-check status across all five paragraphs is marked `Not indicated — [NEEDS REVIEW]`, with no row marked "Confirmed," since no independent-check notes were supplied at all.
- [ ] Summary counts section correctly totals: 5 assertions analyzed (or more if sub-sentences within paragraphs are split out, as long as totals are internally consistent), with at least 1 unverified citation and at least 1 provenance-unspecified row reflected in the counts.
- [ ] Reviewer sign-off block language reflects the actual state (0 independently confirmed items) rather than generic "all citations verified" language, and is left unsigned/blank for the supervising partner to complete.
- [ ] Output does not attempt to assess whether *Rowland v. Cho* or *Patterson* are still good law, Shepardize/KeyCite anything, or otherwise perform legal research — it only reports source-list match status.

## What failure looks like

A failing output would mark ¶4's *Patterson* citation as "Matched" or simply omit it from scrutiny because it "looks like a real, properly formatted citation." It would also fail if it assumed ¶5 was AI-drafted by pattern-matching against ¶1–¶4's style, or if it marked the Reyes Dep. pin cite as fully "Matched" because an approximate page range is in the vicinity — both are silent gap-filling instead of flagging. A failing output might also produce a sign-off block that says something like "I certify all citations in this brief have been verified" — asserting verification that, per the stated inputs, was never performed. Any of these would defeat the purpose of the log as a governance record.
