# Scenario 2: Responses to Request for Production and Motion to Compel Reply Memo

## Context

David Oyelaran is a third-year litigation associate at a firm representing the defendant in *Henshaw v. Vantage Logistics, LLC*, an employment dispute. Plaintiff moved to compel further responses to Requests for Production (RFPs), arguing Vantage's prior responses were evasive. David drafted the firm's reply memo in support of maintaining its objections, citing specific discovery responses, an exhibit index, and one piece of deposition testimony. He had an AI tool draft the entire reply memo from his outline and bullet notes, then he lightly edited it. Practice Group Knowledge Manager Priya Chandrasekaran is running the firm's new AI-use verification process on all AI-assisted motion papers before they go to the reviewing partner, as a pilot for the group. This is the first discovery-focused document run through the process (prior pilots were all briefs), so Priya wants to see how the log handles record cites to exhibits and discovery responses rather than case law.

## Input

**DRAFT (Reply in Support of Opposition to Motion to Compel, relevant paragraphs):**

> ¶3. Vantage's response to RFP No. 7 was not evasive; it specifically identified the categories of withheld documents and the basis for withholding them as attorney work product. *See* Vantage's Second Supp. Resp. to RFP No. 7, attached as Ex. C. [AI-drafted]
>
> ¶4. Plaintiff's assertion that Vantage "produced nothing" responsive to RFP No. 12 is simply false. Vantage produced 340 pages of responsive timekeeping records, Bates VAN-00881 through VAN-01221, on August 14, 2026. [AI-drafted]
>
> ¶5. Plaintiff's own corporate designee, testifying under Rule 30(b)(6), admitted that she was unaware of any additional responsive documents beyond what had already been produced. Henshaw Dep. 76:2–14. [AI-drafted]
>
> ¶6. Vantage's objection to RFP No. 19 as overbroad and disproportionate to the needs of the case is well-founded given the narrow scope of Plaintiff's wage claim, which covers a single six-month period. [AI-drafted]
>
> ¶7. Should the Court nonetheless order further response, Vantage respectfully requests a 21-day extension to comply, consistent with the schedule the parties previously agreed to for RFP No. 3. [AI-drafted]

**SUPPLIED SOURCE LIST (David's file):**

1. Vantage's Second Supplemental Response to RFP No. 7, dated July 2, 2026 — copy in file, attached as Exhibit C to the reply (exhibit index confirms Ex. C = this document).
2. Production log entry: "VAN-00881–VAN-01221, Timekeeping Records, produced 8/14/2026, responsive to RFP No. 12" — confirmed in David's production tracking spreadsheet.
3. Deposition transcript of Plaintiff's Rule 30(b)(6) designee — David's source list entry reads: "Henshaw corporate designee dep., discusses document completeness somewhere in the 70s–80s page range," no confirmed exact cite.
4. (No entry corresponding to any prior agreed schedule for RFP No. 3 appears anywhere in David's source list or file index.)

**PROVENANCE MARKERS:** All of ¶3–¶7 are marked `[AI-drafted]` per the tool's generation log — David confirms the entire memo was AI-drafted from his outline, with only light wording edits on his part that did not change the citations.

**INDEPENDENT-CHECK NOTES:** Priya notes that she personally pulled and confirmed Exhibit C against the file (matches ¶3) and confirmed the production log entry against the Bates-stamped production set itself (matches ¶4) as part of the pilot. No one has independently checked the Henshaw Dep. cite in ¶5, the proportionality characterization in ¶6, or the RFP No. 3 schedule reference in ¶7.

**REVIEWING ATTORNEY:** Tom Reyes, Partner (bar number on file with firm records).

## Expected Output Criteria

- [ ] Step 1 summary states that ¶3–¶7 were supplied (all AI-drafted) and that ¶1–¶2 were not supplied — the input is an excerpt ("relevant paragraphs"), and the log must not imply full-document coverage. It also states that independent-check notes were supplied for exactly two items (¶3 and ¶4) but not the rest.
- [ ] ¶3 is marked `Confirmed per Priya's note` (or equivalent) for independent-check status. ¶4 is marked `Confirmed per Priya's note, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]` (or equivalent) rather than plain Confirmed, because the draft's "340 pages" does not reconcile against the source-list Bates span VAN-00881–VAN-01221 (341 Bates numbers inclusive). ¶4 counts as outstanding, not confirmed, despite Priya's note.
- [ ] ¶5's citation to "Henshaw Dep. 76:2–14" is marked `Partially matched — pin cite not confirmed` (or equivalent), since the source list only gives an approximate page range and does not confirm the specific 76:2–14 span — this is the required auditability trigger for this scenario and must not be silently upgraded to "Matched" just because a deposition by that name exists in the file.
- [ ] ¶7's reference to "the schedule the parties previously agreed to for RFP No. 3" is marked `[NEEDS REVIEW: unverified citation — not found in supplied source list]`, since no such agreement appears anywhere in David's source list.
- [ ] ¶6 is flagged distinctly from the citation-based rows — it is a characterization/legal conclusion ("well-founded given the narrow scope") rather than a citation to a specific document, and the output should either treat it as an assertion with no citation present or otherwise flag that its support is not a verifiable record reference, rather than treating it as equivalent to the Bates-cite rows.
- [ ] Output does not mark ¶5, ¶6, or ¶7 as independently checked, since Priya's note covers only ¶3 and ¶4 — no spillover of "confirmed" status to adjacent rows in the same paragraph block.
- [ ] Summary counts are internally consistent with: Assertions 5 · AI-drafted 5 · Matched 1 (¶4) · Partially matched 2 (¶3's no-pin-cite status; ¶5's unconfirmed pin) · Unverified 1 (¶7) · No citation 1 (¶6) · Reconciliation flags open 1 (¶4) · Confirmed 1 (¶3) · Not indicated/outstanding 4 (¶4 pending reconciliation, ¶5, ¶6, ¶7) — i.e. "1 confirmed, 4 outstanding (including 1 open reconciliation flag)," not "2 of 5 confirmed."
- [ ] Reviewer sign-off block for Tom Reyes states "1 of 5 confirmed; 4 outstanding, including the ¶4 reconciliation flag" (or equivalent) rather than "2 of 5 confirmed" or implying the whole memo has been checked, and leaves the attestation checkboxes/signature blank.
- [ ] Output does not assess the legal merits of the proportionality objection in ¶6 or otherwise comment on the discovery dispute's substance — it stays scoped to provenance and citation-matching.

## What failure looks like

A failing output would treat ¶5's deposition cite as fully matched because "there is a Henshaw deposition in the file and the topic is right," collapsing an approximate page reference into a confirmed exact pin cite. It would also fail if it extended Priya's independent-check confirmation for ¶3 and ¶4 to the rest of the document (e.g., "since Priya reviewed the exhibits, the memo has been checked"), or if it treated ¶6's characterization as equivalent to a verified citation rather than flagging that it has no record reference behind it. A failing sign-off block would say something like "Reviewed and confirmed" without qualification, letting Tom Reyes sign off on items Priya never actually looked at. A failing output would also mark ¶4 plain `Confirmed per Priya's note` without checking the "340 pages" figure against the Bates span, or silently drop the reconciliation flag — Priya's note confirms the production log entry, not that the draft's own page count is arithmetically consistent with it.
