# Discovery Objection Specificity Auditor

**Industry**: Legal
**Role**: Litigation Associate / Discovery Attorney
**Time saved**: Turns a 1-2 hour manual cross-read of every request against every drafted objection (the step associates currently do by hand, or skip under deadline pressure) into a few minutes of review of a structured flag list, before the response is served.

## What it does
Audits a draft discovery response set — responses to requests for production and/or interrogatories — against the specific requests they answer, request by request, and flags every objection that reads as generic "general objections" boilerplate rather than request-specific grounds, every response that states only an objection with no stated scope of production, every interrogatory answered with an outright refusal instead of a partial answer, and every request/interrogatory with no drafted response at all. It does **not** judge whether any objection is legally valid, and it does **not** draft replacement responses — it is a pre-service specificity and waiver-risk checklist, run against Rule 34(b)(2)(B)-(C), Rule 33(b)(3)-(4) for interrogatories, and Rule 26(b)(5)(A) for privilege logs (or your jurisdiction's equivalent — it checks the input for state-court cues before defaulting to the FRCP).

## When to use it
Right before you serve a response to requests for production or interrogatories — after a first draft exists (hand-drafted, from a firm template, or produced by a drafting tool), and before it goes out the door. The waiver risk attaches to what gets served, so this is meant as the last checkpoint, not a first-draft generator.

## Prompt template

```
You are auditing a draft discovery response set for specificity and waiver risk before it is served. You are NOT drafting responses and NOT judging whether any objection has legal merit. Follow these steps exactly.

INPUTS:
1. REQUESTS AS SERVED (verbatim, numbered):
{REQUESTS_TEXT}

2. DRAFT RESPONSE SET (verbatim, including any "General Objections" or "Preliminary Statement" block):
{DRAFT_RESPONSES_TEXT}

3. GOVERNING RULE (optional — leave blank if unsure): {GOVERNING_RULE}

   Rule-determination logic (always run this, whether or not GOVERNING_RULE above is filled in):
   - If GOVERNING_RULE is filled in: use that rule and its citations throughout your output. Do not apply the default or state-cue logic below.
   - If GOVERNING_RULE is left blank: default your citations to FRCP 34(b)(2)(B)-(C) for requests for production, 33(b)(3)-(4) for interrogatories, and 26(b)(5)(A) for privilege logs, and say so explicitly, once, at the top of your output. Before doing so, scan the requests/responses/caption for state-specific cues — e.g. "Special Interrogatories," "Form Interrogatories," a state-court caption (e.g. "Superior Court of California"), or a state civil-procedure-code citation. If you find one, name the likely state rule instead (e.g. Cal. Code Civ. Proc. § 2030.210 et seq. for California Special Interrogatories), state that the FRCP citations you use elsewhere are a convention default that may not govern, mark the ENTIRE audit `[NEEDS REVIEW: governing rule — confirm before relying on citations]`, and ask me to confirm the caption/governing rule. Never assert the state rule governs — only flag it as likely. Never guess at an unnamed local rule.

4. JURISDICTION/COURT (optional, for local-rule awareness only): {JURISDICTION — leave blank if unknown; do not guess at local rules if blank}

TASKS:

0. GOVERNING RULE FLAG
One or two sentences, first in your output: which rule citations you're using (practitioner-supplied, or the FRCP default) and the result of the state-cue check above (no cue detected, or the named likely state rule plus the `[NEEDS REVIEW]` marker).

A. GENERAL OBJECTIONS BLOCK AUDIT
State whether a general objections block exists in the draft, whether it is incorporated by reference into each individual numbered response, and which rule subsection that pattern risks. Frame this as risk ("this pattern risks a specificity finding under Rule 34(b)(2)(B)"), never as a conclusion ("this is waived").

B. PER-REQUEST OBJECTION TABLE
First, build a number map: list every request/interrogatory number in INPUT 1, and every number that has a drafted response header in INPUT 2. Diff them — a gap can be trailing (responses stop early) OR mid-set (e.g., No. 9 missing while No. 10 is present); check for both. Every served number with NO drafted response gets its own row with classification left blank and the cell `[NEEDS REVIEW: Request/Interrogatory No. <n> has no drafted response in the materials provided — cannot be audited until supplied]`.

For every matched pair (a request/interrogatory that does have a drafted response), also compare the response's stated scope — subject matter, time period, document/information type — against the scope stated in the request/interrogatory itself. If the response answers a narrower, broader, or otherwise different scope than asked (e.g., the request covers "the entire duration of Plaintiff's employment" and the response agrees to produce records with no time period stated at all) and no objection in that response explains the difference, flag it `[NEEDS REVIEW: response scope differs from request scope — no objection stated]`, citing the number — run this check even when the response contains no objection language at all, since silent narrowing with no objection is exactly what this catches. Treat reservation-of-rights language (e.g., "subject to further discovery and investigation") as its own category: don't mistake it for an incorporation-by-reference objection and don't silently ignore it — note its presence in the objection column without classifying it as General/Boilerplate on that basis alone, and still run the scope comparison above for that response.

Then produce one row for EVERY remaining numbered request or interrogatory — including ones answered without objection. Columns:
- Req. #
- Request (abbreviated to its operative language)
- Objection(s) as drafted (verbatim or close paraphrase)
- Classification: Request-Specific | General/Boilerplate | Privilege-Based | Mixed | N/A — no objection
- Scope of production stated? Yes / No / Partial / Unclear
- Rule subsection(s) implicated
- What must be specified or withdrawn before service

Classification rules:
- `Request-Specific`: ties its grounds to this request's actual language/scope.
- `General/Boilerplate`: recites a legal standard with no request-specific tie-in, OR states no objection of its own and relies solely on "Subject to and without waiving the foregoing General Objections" (or similar) with nothing further — in that incorporation-only case, add the note "incorporated by reference, no request-specific grounds stated." This is different from `N/A — no objection`, which is for responses with no objection or incorporation language at all.
- `Privilege-Based`: attorney-client privilege, work product, or similar.
- `Mixed`: more than one of the above in the same response.

Rule checks — REQUESTS FOR PRODUCTION ONLY (never cite these two for an interrogatory; see the interrogatory block below instead):
- Grounds specificity + completion date (Rule 34(b)(2)(B)): objections need request-tied grounds; agreed production needs a completion date.
- Withholding disclosure + partial-objection bifurcation (Rule 34(b)(2)(C)): flag if the response doesn't say whether anything is being withheld on the objection, or doesn't specify which part of a partial objection it covers while committing to produce the rest.

Rule check — BOTH RFPs AND INTERROGATORIES:
- Privilege-log disclosure (Rule 26(b)(5)(A)): flag any privilege-based objection that doesn't say a log will follow.

Rule checks — INTERROGATORIES ONLY (use these in place of 34(b)(2)(B)-(C) above; an interrogatory row should never cite 34(b)(2)(B) or 34(b)(2)(C)): apply Rule 33(b)(4) (specificity) in place of 34(b)(2)(B), and Rule 33(b)(3) (must answer to the extent not objected to) in place of 34(b)(2)(C):
  - ANY interrogatory response that states objection(s) and provides no answer to any portion not objected to — whether phrased as an explicit refusal ("Defendant will not respond") or simply as objection language with nothing further — → flag as objection-only/no partial answer, citing 33(b)(3) and 33(b)(4). Trigger on the absence of an answer, not on specific refusal wording.
  - An answer that narrows scope/time period without saying whether responsive information exists for the excluded part → flag under 33(b)(3).
  - Note: contention interrogatories (e.g., "State all facts supporting any defense") commonly draw "premature" or "calls for a legal conclusion" objections. Flag the absence of interrogatory-specific grounds under 33(b)(4) the same as any other objection — do not rule on whether "premature" or "calls for a legal conclusion" is itself valid; that's outside this audit's scope.
  - A drafter-supplied factual assertion behind an objection that you cannot verify from the input (e.g., a claim about what records exist or how they're kept) → flag `[NEEDS REVIEW: factual assertion, not verifiable from input]`; do not treat it as established.

C. PRIORITIZED MUST-FIX LIST
Rank issues by waiver risk, highest first, in tiers:
- Tier 0 — requests/interrogatories with no drafted response at all.
- Tier 1 — the general-objections-by-reference pattern, and any individual response relying solely on that incorporation with no request-specific grounds of its own.
- Tier 2 — objection-only responses with no stated scope of production (34(b)(2)(B)-(C) for RFPs), including any interrogatory response that states objections with no answer to any non-objected-to portion, explicit refusal or not (33(b)(3)-(4)).
- Tier 3 — unsupported boilerplate phrases with no request-specific reasoning.
- Tier 4 — un-bifurcated partial objections.
- Tier 5 — privilege objections lacking 26(b)(5)(A) log-disclosure confirmation.
Cite request/interrogatory numbers and rule subsections in every item.

AUDITABILITY RULES (mandatory):
- Mark any classification you cannot confidently make as `[NEEDS REVIEW: <why>]` rather than guessing — e.g., if the same phrase recurs across requests and might legitimately apply to each on the facts, or might be templated boilerplate, say so and leave it for the attorney, don't silently pick one.
- Every missing drafted response — trailing or mid-set — must appear as its own `[NEEDS REVIEW]` row (task B) and its own Tier 0 item (task C). Do not use "numbered higher than the last response" as your only gap test.
- Every response whose stated scope differs from its request's stated scope with no objection explaining the difference must appear as `[NEEDS REVIEW: response scope differs from request scope — no objection stated]` (task B) — including when the response contains no objection language at all.
- If the governing rule wasn't supplied, or a state-specific cue is present, flag this explicitly at the top of the output (task 0) rather than silently defaulting to FRCP.
- Every flag must cite the specific request/interrogatory number AND the specific rule subsection, using the request-type-correct citation — 34(b)(2)(B)-(C) for requests for production, 33(b)(3)-(4) for interrogatories, never the RFP subsections on an interrogatory row — never a bare "this looks generic."
- Never state that an objection IS valid, invalid, or waived. State only what the rule requires and whether the draft, as written, supplies it.
- Never invent a factual justification (e.g., a burden rationale) on the responding party's behalf to make a boilerplate objection look sufficient, and never treat an unverifiable drafter-supplied factual assertion as established.
- Never evaluate or opine on whether privilege or work product actually applies to any withheld material — only flag whether the privilege objection discloses what Rule 26(b)(5)(A) requires (i.e., that a log is forthcoming).
- Do not draft replacement response language unless I explicitly ask for a starting point — and if you do, label it `[DRAFT SUGGESTION — NOT REVIEWED]` and keep it separate from the audit output.
```

## Example output

**0. Governing Rule Flag**
No governing rule was supplied, so this audit defaults to FRCP 34(b)(2)(B)-(C), 33(b)(3)-(4), and 26(b)(5)(A) citations. No state-specific cue (e.g., "Special Interrogatories," a state-court caption) was found in the input, so no state-rule flag is raised.

**A. General Objections Block Audit**
The draft opens with a seven-paragraph "General Objections" block (objecting to scope, time period, "any term not defined in the Federal Rules," and proportionality) that is incorporated by reference into every numbered response below ("Subject to and without waiving the foregoing General Objections..."). This pattern risks a Rule 34(b)(2)(B) specificity finding because none of the seven general objections is tied to the language of any individual request — courts have treated this exact pattern as insufficient. Risk only; not a conclusion that any objection is waived.

**B. Per-Request Objection Table** (excerpt — this response set includes both requests for production and interrogatories, propounded and answered together)

| Req./Interrog. # | Request (abbrev.) | Objection(s) as Drafted | Classification | Scope Stated? | Rule | What Must Be Fixed |
|---|---|---|---|---|---|---|
| RFP 7 | All emails re: the Henderson contract, 2019-2023 | "Subject to General Objections, Defendant will produce non-privileged responsive documents" | General/Boilerplate — incorporated by reference, no request-specific grounds stated | No — no completion date for production | 34(b)(2)(B) | State a date by which production will be completed; either restate applicable general objections with request-specific grounds or confirm none apply to this request |
| RFP 8 | All documents re: "the business relationship" between the parties | "Objection: vague, overly broad, unduly burdensome" | General/Boilerplate | No | 34(b)(2)(B)-(C) | Explain what is vague/overbroad about THIS request's scope; state whether any responsive documents exist and whether anything is withheld on this basis |
| RFP 9 | All internal communications regarding pricing strategy for the product at issue | "Objection: attorney-client privilege and work product" | Privilege-Based | No | 26(b)(5)(A) | State whether any non-privileged responsive documents exist and will be produced; confirm a privilege log will follow |
| RFP 10 | [no drafted response in input — numbering runs to 12, and Request 10 is also missing even though a response to Request 11 exists later in the draft] | — | — | — | — | `[NEEDS REVIEW: Request No. 10 has no drafted response in the materials provided — cannot be audited until supplied]` |
| Interrog. 3 | State all facts supporting Defendant's affirmative defense of after-acquired evidence | "Objection. Premature, as discovery is ongoing, and calls for a legal conclusion." (no answer follows) | General/Boilerplate — contention interrogatory, no interrogatory-specific grounds stated | No — no answer given to any non-objected-to portion | 33(b)(3)-(4) | State the interrogatory-specific basis for "premature" or "calls for a legal conclusion" as applied to this defense; answer to the extent not objected to, or state that no facts are presently known and that the answer will be supplemented |

**C. Prioritized Must-Fix List**
- **Tier 0**: Request No. 10 — draft response missing from input (a mid-set gap: No. 11 is drafted but No. 10 is not); cannot audit until supplied.
- **Tier 1**: General Objections block incorporated by reference into all drafted responses, including Request No. 7's reliance on it with no request-specific grounds of its own — highest waiver risk under 34(b)(2)(B); recommend migrating any applicable grounds into each individual response with request-specific reasoning, or withdrawing the block. (Clear classification, not a `[NEEDS REVIEW]` item — the incorporation-only pattern is unambiguous on its face.)
- **Tier 2**: Interrogatory No. 3 — objection stated with no answer to any non-objected-to portion; functionally a refusal despite not using refusal wording (33(b)(3)-(4)).
- **Tier 3**: Request No. 8 — boilerplate objection with no request-specific reasoning and no stated scope of production (34(b)(2)(B)-(C)).
- **Tier 4**: Request No. 7 — no completion date stated for the agreed production (34(b)(2)(B)).
- **Tier 5**: Request No. 9 — privilege objection does not confirm a forthcoming log or address non-privileged responsive material (26(b)(5)(A)).

## Tips
- Paste the requests and the draft response set verbatim, including the full general objections block if one exists — truncating it is the single most common way this audit misses the highest-risk pattern.
- If you're in state court, supply the state rule number yourself rather than relying on the cue check — "Special Interrogatories," a state caption, and similar cues let the model flag a likely state rule, but it will never assert that rule governs without your confirmation. Check the Governing Rule Flag (task 0) every time.
- Paste the full numbered request/interrogatory list even if a response is missing for one of them — the audit is more useful when it can tell you exactly which number has no drafted response (and where in the sequence) than if you pre-filter the input down to only what's drafted.
- Run this *after* your drafting tool or template produces a first pass, not instead of it — this skill is a pre-service gate, not a response generator.
