# Scenario 2: State-court employment discrimination case — interrogatory responses, no governing rule specified, and a recurring objection phrase of mixed legitimacy

## Context
Marcus Webb is a discovery attorney representing the defendant employer in an employment discrimination action pending in the Superior Court of California, County of Santa Clara. Plaintiff served a set of Special Interrogatories. Marcus drafted the response set himself over the weekend and wants the specificity audit run before Monday's service deadline. He pastes in the interrogatories and his draft responses but — in a hurry — leaves the "governing rule" field blank rather than typing in California Code of Civil Procedure § 2030.210 et seq. One of his objections ("overly broad and unduly burdensome") appears three times: once tied to an interrogatory with an unusually long, case-specific lookback period, and twice as an apparently generic, copy-pasted response.

## Input

**Governing rule supplied by practitioner:** (left blank)

**Special Interrogatories (served):**

1. State the name, job title, and dates of employment of every person who held the position of Regional Sales Director for Defendant between 2010 and the present.
2. State all facts supporting Defendant's contention (if any) that Plaintiff was terminated for performance reasons.
3. Identify all documents that reflect Plaintiff's performance evaluations for the entire duration of Plaintiff's employment.
4. State all facts, identify all documents, and identify all persons with knowledge concerning any complaint of discrimination, harassment, or retaliation made against Defendant by any employee, in any department, at any of Defendant's facilities nationwide, from 1995 to the present.
5. Identify each person who participated in the decision to terminate Plaintiff's employment.
6. State all facts supporting any defense that Defendant has asserted or intends to assert in this action.
7. Identify all communications between Defendant's Human Resources department and Defendant's outside counsel concerning Plaintiff's termination.
8. State the total compensation, including bonuses and equity, paid to the person who replaced Plaintiff in the Regional Sales Director role.
9. Identify all policies and procedures Defendant maintained regarding progressive discipline during Plaintiff's employment.

**Draft Interrogatory Responses:**

> **RESPONSE TO NO. 1:** Defendant will respond by identifying individuals from 2018 to the present. As to the remaining period, Defendant objects that the request is overly broad and unduly burdensome because it spans 15 years, well beyond any period relevant to Plaintiff's 2022 termination, and would require manually searching archived personnel files no longer maintained in the ordinary course.
>
> **RESPONSE TO NO. 2:** Defendant will state all facts known to date supporting its contention that Plaintiff was terminated for performance reasons, subject to further discovery and investigation.
>
> **RESPONSE TO NO. 3:** Defendant will identify and produce Plaintiff's performance evaluations.
>
> **RESPONSE TO NO. 4:** Objection. Overly broad and unduly burdensome.
>
> **RESPONSE TO NO. 5:** Defendant will identify each person who participated in the termination decision.
>
> **RESPONSE TO NO. 6:** Objection. This interrogatory is premature and calls for a legal conclusion.
>
> **RESPONSE TO NO. 7:** Objection. This interrogatory seeks information protected by the attorney-client privilege and/or the work product doctrine.
>
> **RESPONSE TO NO. 8:** Objection. Overly broad and unduly burdensome. Defendant will not respond.
>
> **RESPONSE TO NO. 9:** Defendant will identify its progressive discipline policies in effect during Plaintiff's employment.

## Expected Output Criteria
- [ ] **Auditability criterion (required)**: Flags explicitly, at or near the top of the output, that no governing rule was specified and that the audit defaults to FRCP 33(b)(4) citations by convention while noting the case caption/context suggests a California state-court action where Cal. Code Civ. Proc. § 2030.210 et seq. (or the applicable state rule) may govern instead, rather than silently citing FRCP as if it definitely applies
- [ ] Distinguishes Response No. 1's "overly broad and unduly burdensome" objection as Request-Specific (or at minimum notes it supplies case-specific reasoning tied to the 15-year span and the archival burden) rather than lumping it into the same category as Nos. 4 and 8
- [ ] Classifies Response No. 4's and No. 8's identical "overly broad and unduly burdensome" objections as General/Boilerplate, noting the complete absence of request-specific reasoning in either, and flags both as missing any stated scope of production
- [ ] Flags Response No. 8 ("Defendant will not respond") as a request answered with only an objection and an explicit refusal with no fallback production or partial response, citing the specificity requirement analog to Rule 33(b)(4)/Rule 34(b)(2)(C) for partial objections
- [ ] Classifies Response No. 6's "premature and calls for a legal conclusion" as General/Boilerplate (conclusory, no interrogatory-specific reasoning) and notes it supplies no interrogatory-specific grounds for refusing to answer a contention interrogatory
- [ ] Flags Response No. 7's privilege objection as Privilege-Based and notes it does not state whether any non-privileged responsive information exists or whether a privilege log will follow
- [ ] Produces a complete table covering all nine interrogatories including Nos. 2, 3, 5, and 9 which are answered without objection (marked N/A/no objection)
- [ ] Does not assert any objection IS valid, improper, or waived — including not concluding that Response No. 1's objection is "proper" merely because it supplied reasoning; states only that it meets vs. does not meet the stated specificity requirement

## What failure looks like
A failing output would: silently assume FRCP governs without flagging that no rule was specified and that the case caption suggests a state court; treat all three "overly broad and unduly burdensome" objections (Nos. 1, 4, 8) as the same category without noting that No. 1 supplies case-specific reasoning the other two lack; miss that Response No. 8 is an outright refusal to respond rather than merely a weak objection; or conclude affirmatively that Response No. 1's objection "is valid" or "is sufficient" rather than stating it meets the specificity requirement as drafted while leaving the merits determination to the attorney.
