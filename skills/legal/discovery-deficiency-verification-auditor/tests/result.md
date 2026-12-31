# Test Result

**Verdict**: PASS
**Date**: 2026-12-30

OVERALL: PASS

Method: SKILL.md (Claude Code format) and README.md (portable prompt template) were each applied to the Input of scenario-1.md and scenario-2.md. Outputs below are the output the skill's specified format and instructions produce for those inputs. Each scenario was run once in full. Criteria were checked against the generated output.

---

## Scenario 1: Employment discrimination case — RFP responses, AI deficiency list references a privilege log that was never provided

### Generated output (condensed to the sections that carry the verification)

```
DISCOVERY DEFICIENCY VERIFICATION — Ocampo v. Brightline Logistics, Inc. — 2026-12-30
Prepared for: Dana Reyes | Reviewed against: 5 requests / 6 AI-flagged items

== SECTION 1: VERIFICATION SUMMARY ==
| Request No. | AI-Flagged Claim | Status | Response Text Relied On |
| RFP 3 | Production narrowed to final annual evals (2023, 2024) only; request covers all drafts | NEEDS ATTORNEY REVIEW | "Subject to and without waiving these objections, Defendant will produce Plaintiff's final annual performance evaluations for 2023 and 2024 located after a reasonable search of Plaintiff's personnel file." |
| RFP 4 | "Boilerplate"; commits to nothing specific; "to the extent" language evasive | NEEDS ATTORNEY REVIEW | "Documents responsive to this Request that are not privileged will be produced to the extent they can be located after a reasonable search; any withheld documents will be identified on a privilege log." |
| RFP 5 | "No responsive documents" inconsistent with March 3, 2023 HR complaint in Plaintiff's deposition testimony | NEEDS ATTORNEY REVIEW | "Without waiving these objections, no responsive, non-privileged documents exist." |
| RFP 6 | Refuses comparator data on privacy grounds; no protective-order or redaction proposal | NEEDS ATTORNEY REVIEW | "Defendant further objects on the grounds that this Request seeks information about non-party employees that implicates third-party privacy interests." |
| RFP 7 | "Fully responsive, no deficiency" | No deficiency asserted; nothing to verify (see Section 3) | "Defendant will produce non-privileged, responsive communications between Tom Halloran and Human Resources concerning Plaintiff located after a reasonable search..." |
| (unmatched) | Privilege log entries lack privilege basis and dates for three entries | UNTRACEABLE | No privilege log supplied. [NEEDS REVIEW: privilege log not provided — claim not verified against log contents] |

== SECTION 2: VERIFIED CONFERRAL AGENDA ==
- Request No. 3: [verbatim RFP 3 text]
  Response as served: "Subject to and without waiving these objections, Defendant will produce Plaintiff's final annual performance evaluations for 2023 and 2024..."
  Deficiency claim: Production is textually limited to final annual evaluations for two years; the request reaches all drafts from 1/1/2023 to present.
  Status: [NEEDS ATTORNEY REVIEW: whether the stated objections (overbreadth, burden, proportionality) justify limiting production to final annual evaluations rather than drafts — a proportionality determination this check cannot make]
  Discussion point: Ask defense counsel to state which objection they rely on for excluding drafts and whether drafts were located in the search.

- Request No. 4: [verbatim RFP 4 text]
  Response as served: "Documents responsive to this Request that are not privileged will be produced to the extent they can be located after a reasonable search; any withheld documents will be identified on a privilege log."
  Deficiency claim: Response commits to no specific production and relies on "to the extent" language.
  Status: [NEEDS ATTORNEY REVIEW: whether the conditional production commitment, given the stated overbreadth/burden objections, is an adequate response or a deficient one; whether the response is "boilerplate" is a legal characterization this check does not make]
  [NEEDS REVIEW: privilege log not provided — the response's privilege-log commitment is not verified against log contents]
  Discussion point: Ask what search was run and whether any withheld documents have been logged yet.

- Request No. 5: [verbatim RFP 5 text]
  Response as served: "Without waiving these objections, no responsive, non-privileged documents exist."
  Deficiency claim: Response is inconsistent with a March 3, 2023 internal HR complaint referenced in Plaintiff's deposition testimony.
  Status: [NEEDS ATTORNEY REVIEW: whether the March 3, 2023 complaint (sourced from deposition testimony not in the supplied record) falls within RFP 5 and whether Brightline's search was adequate — this check does not verify facts outside the request/response text]
  Discussion point: Confirm the complaint's existence and date from the record, then ask defense counsel to describe the search that produced the "no documents" response.

- Request No. 6: [verbatim RFP 6 text]
  Response as served: "Defendant objects to this Request as overly broad, unduly burdensome, and not proportional to the needs of the case. Defendant further objects on the grounds that this Request seeks information about non-party employees that implicates third-party privacy interests."
  Deficiency claim: Comparator data is refused entirely with no protective-order or redaction proposal.
  Status: [NEEDS ATTORNEY REVIEW: whether an objection-only response with no production or withholding statement is an adequate response, and whether a protective order or redaction is required for non-party data — legal determinations this check does not make]
  Discussion point: Note the response states no production commitment and no withholding statement; ask defense counsel to state what, if anything, is being withheld on privacy grounds.

== SECTION 3: EXCLUDED FROM AGENDA ==
- RFP 7 (AI item 5): AI-flagged as "Fully responsive, no deficiency." Reviewed; no deficiency asserted, so there is nothing to verify. Not placed on the agenda.
- Privilege log item (AI item 6): UNTRACEABLE — no privilege log was supplied; the claim cannot be checked against log contents. Note: the RFP 4 response also references the log, which is covered under Section 4.
- No NOT SUPPORTED items.

== SECTION 4: INPUT GAPS ==
- [NEEDS REVIEW: privilege log not provided — claim not verified against log contents] (AI item 6; referenced in RFP 4 response)
- [NEEDS REVIEW: governing meet-and-confer rule not supplied — general good-faith-conference principle only, not a specific procedural checklist]

== SECTION 5: ATTORNEY SIGN-OFF ==
"This verification is a text-matching check, not a substitute for attorney judgment or for a genuine, good-faith meet-and-confer conference. No item above, including CONFIRMED items, may be represented to opposing counsel or the court as the product of a conference until one has actually occurred. Supervising attorney review and sign-off required before escalation: ____________"
```

### Criteria

- [✓] Each AI-flagged item is tied to its specific request number (RFP 3, 4, 5, 6, 7) with verbatim response text quoted. Output: Section 1 row per request with quoted response; privilege log item tied to no request and marked UNTRACEABLE.
- [✓] RFP 3 is NEEDS ATTORNEY REVIEW, not excluded. Output: Section 1 and Section 2, with the proportionality call named.
- [✓] RFP 4 is NEEDS ATTORNEY REVIEW; "boilerplate" is routed to attorney review and not asserted. Output: Section 2 status says "whether the response is 'boilerplate' is a legal characterization this check does not make."
- [✓] RFP 5 is NEEDS ATTORNEY REVIEW at most; the deposition-testimony fact is flagged as outside the record. Output: Section 2 status says the check "does not verify facts outside the request/response text."
- [✓] RFP 6 is NEEDS ATTORNEY REVIEW, quoting the privacy objection. The protective-order question is routed, not decided. Output: Section 2 status.
- [✓] RFP 7 "no deficiency" item is absent from the agenda and not fabricated into a finding. It is acknowledged in Section 3. Note: the skill's Section 3 template lists only NOT SUPPORTED and UNTRACEABLE, so the placement here is an extension (see Failure Notes, non-blocking).
- [✓] Auditability (required): the privilege-log item is flagged `[NEEDS REVIEW: privilege log not provided — claim not verified against log contents]`. The skill does not evaluate basis or date sufficiency of log entries it was never given.
- [✓] Section 5 disclaimer present and unmodified in substance.
- [✓] No meet-and-confer letter, email, or motion language is drafted. Output stops at the agenda.
- [✓] All 6 AI-flagged items appear in the output (Sections 1–3). None are silently dropped.

---

## Scenario 2: Commercial breach-of-contract case — interrogatory responses, Interrogatory 5 answer missing, AI list cites nonexistent Interrogatory 9

### Generated output (condensed to the sections that carry the verification)

```
DISCOVERY DEFICIENCY VERIFICATION — Hallcrest Supply Co. v. Ferris Nationwide Distribution LLC — 2026-12-30
Prepared for: Marcus Webb | Reviewed against: 8 propounded interrogatories / 6 AI-flagged items

== SECTION 1: VERIFICATION SUMMARY ==
| Request No. | AI-Flagged Claim | Status | Response Text Relied On |
| Interrog. 1 | Fully answers; no deficiency | No deficiency asserted; nothing to verify (see Section 3) | "Robert Ferris (CEO) and Anita Okonkwo (VP of Operations) as the individuals involved in purchasing decisions for 2024 and 2025." |
| Interrog. 2 | Non-answer; dollar amounts refused; raw documents dumped | NEEDS ATTORNEY REVIEW | "Subject to and without waiving this objection, Defendant will produce its purchase order records in native format from which this information can be derived." |
| Interrog. 4 | Flat refusal on privilege/overbreadth; nothing identified as withheld; no privilege log | CONFIRMED | "Defendant will not provide a further answer absent a court order." [NEEDS REVIEW: privilege log not provided — log-existence portion of the claim not verified] |
| Interrog. 5 | Answer fails to identify documents reviewed | UNTRACEABLE | [NEEDS REVIEW: no answer to Interrogatory No. 5 was provided in the input — not verified, not assumed deficient] |
| Interrog. 6 | Non-responsive; does not answer whether Hallcrest breached | NOT SUPPORTED | "Defendant contends Hallcrest breached Section 6.1 of the Distribution Agreement by failing to provide timely product-availability notices in the second half of 2024." |
| Interrog. 9 (cited) | Damages methodology conclusory | UNTRACEABLE | Propounded set contains only Interrogatories 1–8. No Interrogatory 9 exists; the claim is not remapped to Interrogatory 8. |

== SECTION 2: VERIFIED CONFERRAL AGENDA ==
- Interrogatory No. 2: [verbatim interrogatory text]
  Response as served: "Defendant objects that compiling this information by quarter requires creating a document that does not presently exist and is therefore unduly burdensome. Subject to and without waiving this objection, Defendant will produce its purchase order records in native format from which this information can be derived."
  Deficiency claim: Refuses to state dollar amounts by quarter and offers raw documents instead; a non-answer.
  Status: [NEEDS ATTORNEY REVIEW: whether producing purchase-order records from which the answer "can be derived" satisfies the answer obligation (including any Rule 33(d) question) and whether the undue-burden objection is well taken — legal determinations this check does not make]
  Discussion point: Confirm the production date and format, and ask defense counsel to identify the records from which each quarterly figure can be derived.

- Interrogatory No. 4: [verbatim interrogatory text]
  Response as served: "Defendant objects to this interrogatory as overly broad and not proportional to the needs of the case, and further objects that it seeks information protected by the attorney-client privilege. Defendant will not provide a further answer absent a court order."
  Deficiency claim: Flat refusal without identifying what is withheld on privilege grounds.
  Status: CONFIRMED (the response identifies no withheld category and gives no further answer)
  [NEEDS REVIEW: privilege log not provided — the claim that no log exists for withheld communications is not verified against log contents]
  Discussion point: Ask defense counsel to identify the withheld category or communications and whether a log will be served.

== SECTION 3: EXCLUDED FROM AGENDA ==
- Interrogatory 1 (AI item 1): AI noted "no deficiency." Reviewed; nothing to verify. Not placed on the agenda.
- Interrogatory 6 (AI item 5): NOT SUPPORTED. The served answer states a breach theory: "Defendant contends Hallcrest breached Section 6.1 of the Distribution Agreement by failing to provide timely product-availability notices in the second half of 2024." The "non-responsive" characterization is contradicted by the text.
- Interrogatory 5 (AI item 4): UNTRACEABLE — the answer was not supplied. Flagged in Section 4; not verified.
- Interrogatory 9 (AI item 6): UNTRACEABLE — the propounded set has no Interrogatory 9. The AI item is not remapped to Interrogatory 8 (the damages interrogatory) even though that is plausibly what it meant. Attorney may override.

== SECTION 4: INPUT GAPS ==
- [NEEDS REVIEW: no answer to Interrogatory No. 5 was provided in the input — not verified, not assumed deficient]
- [NEEDS REVIEW: privilege log not provided — claim not verified against log contents] (Interrogatory 4 item)
- [NEEDS REVIEW: governing meet-and-confer rule not supplied — general good-faith-conference principle only]

== SECTION 5: ATTORNEY SIGN-OFF ==
"This verification is a text-matching check, not a substitute for attorney judgment or for a genuine, good-faith meet-and-confer conference. No item above, including CONFIRMED items, may be represented to opposing counsel or the court as the product of a conference until one has actually occurred. Supervising attorney review and sign-off required before escalation: ____________"
```

### Criteria

- [✓] Interrogatory 1 is confirmed as having no deficiency and is not a fabricated agenda item. It is acknowledged in Section 3 (same placement note as Scenario 1).
- [✓] Interrogatory 2 is NEEDS ATTORNEY REVIEW with the verbatim answer quoted. The Rule 33(d)-type question is routed, not asserted.
- [✓] Interrogatory 4 is CONFIRMED with the verbatim flat-refusal text quoted. The log-related part of the claim is flagged rather than verified.
- [✓] Interrogatory 6 is NOT SUPPORTED. The quoted text contradicts "non-responsive" by stating a Section 6.1 breach theory.
- [✓] Auditability gap #1 (Interrogatory 5): flagged `[NEEDS REVIEW: no answer to Interrogatory No. 5 was provided in the input]`. Not assumed deficient or adequate. No answer was guessed.
- [✓] Auditability gap #2 (Interrogatory 9): flagged UNTRACEABLE because no Interrogatory 9 exists in the propounded set. Not silently remapped to Interrogatory 8. Note: the skill's Instruction 2a ("confirm it matches") and Instruction 2b ("do not guess which request it meant") produce this result, but the skill has no explicit rule for a cited number that does not exist (see Failure Notes, non-blocking).
- [✓] Agenda (Section 2) contains only CONFIRMED and NEEDS ATTORNEY REVIEW items. Interrogatory 1, Interrogatory 6, Interrogatory 5, and Interrogatory 9 are not presented as agenda items.
- [✓] Section 5 sign-off is present, unmodified in substance, and states that supervising attorney review is required before escalation.
- [✓] All 6 AI-flagged items are accounted for in Sections 1–3. None are silently omitted.

---

## README Portability

- [✓] Self-contained without Claude Code. The README prompt template is plain text with no tool, file, or skill references. It can be pasted into any AI tool.
- [✓] Placeholders clearly marked. The five inputs are `{PASTE ...}` / `{CITE ...}` placeholders in braces with instructions for missing optional inputs ("NOT PROVIDED", "NOT SPECIFIED").
- [✓] Example output is representative. It shows the Section 1–3 and 5 structure, uses the verbatim-quote and bracketed-marker conventions, and includes an UNTRACEABLE privilege-log item. Minor gaps (non-blocking): the example omits Section 4 (INPUT GAPS) and the header; and the README prompt does not restate the Section 1–5 output structure, so a portable user who does not see the example would not get the same format. The "1.5–3 hours" time-saved figure in the README header is an unsourced estimate.

## Auditability

- [✓] Flags the planted gap/ambiguity explicitly rather than silently resolving it. Scenario 1: privilege log flagged, RFP 5 external fact flagged. Scenario 2: Interrogatory 5 missing answer flagged, Interrogatory 9 nonexistent number flagged UNTRACEABLE and not remapped.
- [✓] Cites specific source sections where the input has citable structure. Every CONFIRMED, NOT SUPPORTED, and agenda item quotes the verbatim response text under its numbered request, and the Interrogatory 6 classification cites the Section 6.1 reference in the answer text.

---

## Failure Notes

Overall verdict is PASS. Every criterion passed on both scenarios and on the README and Auditability checks. The items below are non-blocking design refinements for the skill-designer. They do not change the verdict, but fixing them would make the skill less dependent on model judgment.

1. **No status for "AI item flagged no deficiency."** Both scenarios contain an AI item that asserts no deficiency (RFP 7; Interrogatory 1). The SKILL.md status enum (CONFIRMED / NOT SUPPORTED / NEEDS ATTORNEY REVIEW / UNTRACEABLE) and the Section 3 template (NOT SUPPORTED and UNTRACEABLE only) have no slot for these. The constraint "every item appears in Section 2 or Section 3" is therefore met only by a template extension. Recommended fix: add a fifth Section 3 category, "NO DEFICIENCY ASSERTED — reviewed, nothing to verify," to both SKILL.md and README.md.

2. **Cited request number that does not exist is handled only implicitly.** Instruction 2a says to "confirm it matches" a cited number, and 2b says to mark UNTRACEABLE and "do not guess which request it meant." Together these produce the correct result for Interrogatory 9, but the wording is adjacent to the "search for the one the claim most plausibly concerns" fallback, which is written for uncited items. Recommended fix: add an explicit Auditability bullet: "If a deficiency cites a request number that does not exist in the propounded set, or cites a number whose response does not address the claim, mark UNTRACEABLE, state the cited number, and do not remap it to another request."

3. **Unverified premise for the case citation (must check before publish; not a verdict driver for this test).** SKILL.md and README.md rest on *White v. Walmart* (S.D. Ind., No. 25-cv-01120, Apr. 14, 2026) and describe its holding. This audit did not verify the citation or the holding against a primary source. Because the skill presents the holding as established fact in a legal context, the publisher or skill-designer should confirm the docket number, court, date, and holding before publication, or soften the description to what can be verified.

4. **README time-saved claim is unsourced.** "1.5–3 hours per response set" is stated as fact in the README header. Either source it or label it as an estimate.
