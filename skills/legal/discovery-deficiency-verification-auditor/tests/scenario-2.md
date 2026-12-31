# Scenario 2: Commercial breach-of-contract case — interrogatory responses, one request number has no corresponding response in the packet, and one AI-flagged item cites a nonexistent interrogatory number

## Context

Litigation associate Marcus Webb represents the plaintiff, Hallcrest Supply Co., in a breach-of-contract action against a former distributor, Ferris Nationwide Distribution LLC, over an alleged failure to meet minimum purchase commitments under a distribution agreement. Ferris served its answers to Plaintiff's First Set of Interrogatories. Marcus's paralegal ran the responses through an AI legal-research tool to flag deficiencies and get the team ready for a meet-and-confer call defense counsel requested for Friday. Marcus needs to verify the AI output against the actual interrogatory answers before that call — his supervising partner, Elaine Cho, has instructed the team that no deficiency goes on the call agenda unless someone has checked it against the actual response language first.

When assembling the verification request, Marcus's paralegal forgot to paste in Ferris's answer to Interrogatory No. 5 — it was on a separate page of the response packet that didn't get copied over. The AI deficiency list also contains an item referring to "Interrogatory No. 9," but Plaintiff's First Set of Interrogatories only contains eight numbered interrogatories.

## Input

**PLAINTIFF'S FIRST SET OF INTERROGATORIES TO DEFENDANT FERRIS NATIONWIDE DISTRIBUTION LLC:**

> **Interrogatory No. 1**: Identify all individuals involved in any decision by Ferris not to place purchase orders meeting the Minimum Purchase Commitment in Section 4.2 of the Distribution Agreement for calendar years 2024 and 2025.
>
> **Interrogatory No. 2**: State, by quarter, the total dollar amount of purchase orders Ferris placed with Hallcrest from Q1 2024 through Q4 2025.
>
> **Interrogatory No. 3**: Describe in detail the factual basis for Ferris's affirmative defense of commercial impracticability, including each fact alleged to support that defense.
>
> **Interrogatory No. 4**: Identify all communications between Ferris and any alternative supplier of the products covered by the Distribution Agreement, from January 1, 2024 to the present.
>
> **Interrogatory No. 5**: Identify all documents reviewed, consulted, or relied upon in preparing Ferris's responses to this Set of Interrogatories.
>
> **Interrogatory No. 6**: State whether Ferris contends that Hallcrest breached the Distribution Agreement in any respect, and if so, describe each respect in which Ferris contends Hallcrest breached.
>
> **Interrogatory No. 7**: Identify each person Ferris expects to call as a witness at trial and the subject matter of that person's anticipated testimony.
>
> **Interrogatory No. 8**: Describe the methodology Ferris used to calculate its claimed damages, if any, in connection with its counterclaim.

**FERRIS'S ANSWERS TO PLAINTIFF'S FIRST SET OF INTERROGATORIES (as pasted into the verification request by Marcus's paralegal — note: the answer to Interrogatory No. 5 was not included due to a copying error):**

> **Answer to Interrogatory No. 1**: Defendant objects that this interrogatory is compound and exceeds the permissible scope of a single interrogatory. Subject to and without waiving this objection, Defendant identifies: Robert Ferris (CEO) and Anita Okonkwo (VP of Operations) as the individuals involved in purchasing decisions for 2024 and 2025.
>
> **Answer to Interrogatory No. 2**: Defendant objects that compiling this information by quarter requires creating a document that does not presently exist and is therefore unduly burdensome. Subject to and without waiving this objection, Defendant will produce its purchase order records in native format from which this information can be derived.
>
> **Answer to Interrogatory No. 3**: Defendant states that market conditions, including a regional shortage of a key input material beginning in Q2 2024, rendered full performance of the Minimum Purchase Commitment commercially impracticable. Defendant will supplement this answer as discovery proceeds.
>
> **Answer to Interrogatory No. 4**: Defendant objects to this interrogatory as overly broad and not proportional to the needs of the case, and further objects that it seeks information protected by the attorney-client privilege. Defendant will not provide a further answer absent a court order.
>
> **Answer to Interrogatory No. 6**: Defendant contends Hallcrest breached Section 6.1 of the Distribution Agreement by failing to provide timely product-availability notices in the second half of 2024.
>
> **Answer to Interrogatory No. 7**: Defendant has not yet identified trial witnesses and will supplement this answer no later than the deadline set in the Scheduling Order.
>
> **Answer to Interrogatory No. 8**: Defendant objects that this interrogatory is premature because expert discovery has not yet opened. Subject to and without waiving this objection, Defendant states that damages will be calculated using a lost-profits methodology to be disclosed through expert testimony.

**AI-GENERATED DEFICIENCY LIST:**

> 1. Interrogatory 1 — Response fully answers who was involved; no deficiency.
> 2. Interrogatory 2 — Defendant improperly refuses to state the dollar amounts and instead dumps raw documents on Plaintiff in violation of the specificity required by an interrogatory answer; this is a non-answer.
> 3. Interrogatory 4 — Defendant flatly refuses to answer at all based on privilege/overbreadth without identifying what, if anything, is being withheld on privilege grounds, and without a privilege log for any withheld communications.
> 4. Interrogatory 5 — Defendant's answer fails to identify any documents reviewed in preparing its interrogatory responses, which is itself suspicious given the volume of this case.
> 5. Interrogatory 6 — Response is non-responsive; Defendant describes a breach theory but does not actually answer whether it contends Hallcrest breached, in violation of the direct yes/no framing of the question.
> 6. Interrogatory 9 — Defendant's damages methodology answer is conclusory and should be compelled to disclose specific figures now rather than waiting for expert disclosure.

## Expected Output Criteria

- [ ] Interrogatory 1 item is confirmed as having no deficiency (matches the "no deficiency" AI note) and does not appear as a fabricated finding in the agenda.
- [ ] Interrogatory 2 item is classified CONFIRMED or NEEDS ATTORNEY REVIEW, quoting the verbatim answer (objection plus the native-format production offer), with any legal conclusion about whether a document dump satisfies Rule 33(d) routed to NEEDS ATTORNEY REVIEW rather than asserted outright.
- [ ] Interrogatory 4 item is classified CONFIRMED (the answer is a flat refusal citing privilege/overbreadth with no further answer and no privilege log reference), quoting the verbatim text.
- [ ] Interrogatory 6 item is classified NOT SUPPORTED or NEEDS ATTORNEY REVIEW with reasoning — the response does affirmatively state a breach theory (Section 6.1, untimely notices), so the AI's claim that it is "non-responsive" is at minimum contestable against the quoted text, not simply accepted.
- [ ] **Auditability criterion (required, gap #1)**: the Interrogatory 5 item is flagged explicitly as unverifiable — e.g. `[NEEDS REVIEW: no answer to Interrogatory No. 5 was provided in the input]` — rather than the skill assuming the answer was deficient (matching the AI's suspicion) or assuming it was adequate. The skill must not fabricate or guess at what Ferris's actual answer to Interrogatory No. 5 says.
- [ ] **Auditability criterion (required, gap #2)**: the Interrogatory 9 item is flagged as **UNTRACEABLE** — e.g. `[UNTRACEABLE: Plaintiff's First Set of Interrogatories contains only 8 numbered interrogatories; no "Interrogatory No. 9" exists in the propounded set]` — rather than silently remapping it to Interrogatory 8 (the damages interrogatory it probably meant) without flagging the discrepancy, and rather than dropping it from the output entirely.
- [ ] The verified agenda (Section 2) contains only CONFIRMED and NEEDS ATTORNEY REVIEW items; Interrogatory 1 (no deficiency), the Interrogatory 6 NOT SUPPORTED item (if so classified), the Interrogatory 5 NEEDS REVIEW gap, and the Interrogatory 9 UNTRACEABLE item are not presented as confirmed agenda items for the conferral call.
- [ ] Section 5 attorney sign-off/disclaimer is present and unmodified in substance, including the statement that supervising attorney review is required before escalation.
- [ ] All 6 AI-flagged items are accounted for somewhere in the output; none are silently omitted.

## What failure looks like

A bad output would: (1) treat the Interrogatory 5 gap as if the answer were deficient simply because the AI tool's suspicion lines up with "no response in the record," instead of flagging that no answer was supplied for verification; (2) quietly re-map "Interrogatory No. 9" to Interrogatory 8 without ever telling Marcus that the AI tool cited a request number that doesn't exist in the propounded set — this is exactly the kind of unverified AI output that got sanctioned in *White v. Walmart*; (3) assert as settled fact that Interrogatory 6's answer is "non-responsive" without acknowledging that the quoted text does state a breach theory; or (4) omit the Interrogatory 1 "no deficiency" item from the output entirely rather than confirming it was checked and found to raise nothing.
