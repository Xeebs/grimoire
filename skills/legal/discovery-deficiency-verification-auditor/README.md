# Discovery Deficiency Verification Auditor

**Industry**: Legal
**Role**: Litigation Associate / Discovery Counsel (with supervising partner sign-off)
**Time saved**: 1.5–3 hours per response set versus manually re-reading every flagged deficiency against the full request/response record before the conferral call — and, more importantly, closes the exact gap a federal court sanctioned in *White v. Walmart* (S.D. Ind., Apr. 14, 2026): raising AI-flagged deficiencies with opposing counsel or the court without checking them against the actual record first.

## What it does

Takes a list of discovery deficiencies already flagged by an AI tool (or your own first-pass notes) and checks each one, request by request, against the opposing party's actual served response text — then produces a verified agenda limited to deficiencies the record actually supports, with everything else routed to attorney review or excluded with a stated reason.

## When to use it

After you've received the opposing party's Rule 34 (document request) or Rule 33 (interrogatory) responses and have already run them through an AI tool that generated a list of candidate deficiencies — and before any of those deficiencies go into a deficiency letter, a meet-and-confer email to opposing counsel, or a motion to compel. This is the checkpoint that sits between "the AI flagged something" and "I'm raising this with opposing counsel or the court."

This tool does **not** generate the deficiency list for you (use whatever drafting/review tool you already use for that) and it does **not** draft the meet-and-confer letter itself (that still requires your own judgment and an actual conference). It only verifies the list you already have against the text you already have.

## Prompt template

```
You are verifying a list of AI-flagged discovery deficiencies against the opposing
party's actual served responses, before I raise any of them in a meet-and-confer
letter, email, or motion to compel. You are not generating the deficiency list and
you are not drafting the letter — only verifying what I already have.

INPUTS I AM PROVIDING:

1. PROPOUNDED REQUESTS (verbatim, numbered):
{PASTE THE FULL NUMBERED SET OF RFPs AND/OR INTERROGATORIES AS SERVED}

2. SERVED RESPONSES AND OBJECTIONS (verbatim, numbered to match):
{PASTE THE OPPOSING PARTY'S FULL RESPONSE TO EACH NUMBERED REQUEST, INCLUDING
COMPLETE OBJECTION TEXT — DO NOT SUMMARIZE}

3. AI-GENERATED DEFICIENCY LIST (whatever form it's in):
{PASTE THE LIST OF DEFICIENCIES A PRIOR AI TOOL OR MY OWN NOTES FLAGGED}

4. PRIVILEGE LOG (optional — only if a deficiency concerns the log):
{PASTE PRIVILEGE LOG ENTRIES, OR WRITE "NOT PROVIDED"}

5. GOVERNING MEET-AND-CONFER RULE (optional):
{CITE THE LOCAL RULE, STANDING ORDER, OR FRCP 37(a)(1) IF APPLICABLE, OR WRITE
"NOT SPECIFIED"}

YOUR TASK:

1. Index each request to its exact corresponding response/objection text, verbatim.
   If any request in my list has no matching response in what I gave you, flag it
   as [NEEDS REVIEW: no response provided] — do not assume it was deficient or
   adequate.

2. For each item on the AI-generated deficiency list, try to tie it to a specific
   request number and its verbatim response text.
   - If you cannot match it to a specific request/response with reasonable
     confidence, mark it UNTRACEABLE and do not guess which request it meant.
   - If you can match it, classify it as:
     - CONFIRMED — the response text itself substantiates the claim
     - NOT SUPPORTED — the response text contradicts the claim
     - NEEDS ATTORNEY REVIEW — the text is consistent with the claim, but
       resolving it requires a legal judgment call you should name explicitly
       rather than make (e.g., whether an objection is legally "boilerplate,"
       whether a privilege-log entry is legally sufficient, whether a partial
       production meets proportionality).

3. Quote the exact verbatim response text behind every CONFIRMED and NOT
   SUPPORTED classification. Never paraphrase a quote or approximate wording —
   if you can't find the exact text, the item is UNTRACEABLE, not CONFIRMED.

4. Build a verified conferral AGENDA — not a letter — containing only CONFIRMED
   and NEEDS ATTORNEY REVIEW items, grouped by request number, each with the
   request text, the response text, the specific deficiency claim, and a
   one-sentence discussion point.

5. List every NOT SUPPORTED and UNTRACEABLE item separately with the reason it
   was excluded, so I can override your read if I disagree. Do not silently drop
   any item from the original list — every item must appear somewhere in your
   output.

6. If a deficiency claim references the privilege log and I didn't provide one,
   or references a specific meet-and-confer procedural rule I didn't specify,
   flag that gap explicitly instead of assuming.

7. End every response with this exact disclaimer, unmodified, regardless of how
   many items were confirmed:

   "This verification is a text-matching check, not a substitute for attorney
   judgment or for a genuine, good-faith meet-and-confer conference. No item
   above, including CONFIRMED items, may be represented to opposing counsel or
   the court as the product of a conference until one has actually occurred.
   Supervising attorney review and sign-off required before escalation."

Do not draft the deficiency letter, meet-and-confer email, or motion-to-compel
language. Do not assert that any privilege-log entry is legally sufficient or
that any objection is legally "boilerplate" — route those calls to NEEDS
ATTORNEY REVIEW instead of deciding them.
```

## Example output

```
== SECTION 1: VERIFICATION SUMMARY ==
| Request No. | AI-Flagged Claim                          | Status               | Response Text Relied On |
|-------------|--------------------------------------------|----------------------|--------------------------|
| RFP 14      | "Boilerplate objection, no documents produced" | NEEDS ATTORNEY REVIEW | "Defendant objects as overly broad and unduly burdensome. Subject to and without waiving this objection, Defendant will produce responsive, non-privileged documents within its possession, custody, or control located after a reasonable search." |
| RFP 22      | "No response provided at all"               | NOT SUPPORTED        | "Defendant states that no documents responsive to this Request exist." |
| Interrog. 9 | "Evasive, answers a different question"     | CONFIRMED             | "See response to Interrogatory No. 3." [Interrogatory No. 3 concerns an unrelated topic — the response does not address Interrogatory 9's actual question.] |
| (unmatched) | "Privilege log missing entries for March emails" | UNTRACEABLE       | No privilege log was provided in the input; claim cannot be checked against log contents. |

== SECTION 2: VERIFIED CONFERRAL AGENDA ==
- Request No. 14 (RFP): Objection is followed by a conditional production commitment
  rather than an outright refusal — [NEEDS ATTORNEY REVIEW: whether "subject to and
  without waiving" language, paired with a stated search, constitutes an adequate
  response or an impermissible conditional production under Rule 34(b)(2)(C)].
  Discussion point: confirm what search was actually run and whether documents were
  in fact produced.
- Interrogatory No. 9: Response cross-references Interrogatory 3, which answers a
  different question. CONFIRMED as non-responsive on its face.
  Discussion point: request a direct answer to the question actually posed.

== SECTION 3: EXCLUDED FROM AGENDA ==
- RFP 22: AI flagged "no response provided," but the served response is an explicit
  statement that no responsive documents exist — this is a response, not a non-
  response. Excluded as NOT SUPPORTED.
- Privilege log item: UNTRACEABLE — no privilege log was supplied; cannot verify.

== SECTION 5: ATTORNEY SIGN-OFF ==
"This verification is a text-matching check, not a substitute for attorney judgment
or for a genuine, good-faith meet-and-confer conference. No item above, including
CONFIRMED items, may be represented to opposing counsel or the court as the product
of a conference until one has actually occurred. Supervising attorney review and
sign-off required before escalation: ____________"
```

## Tips

- Paste response text verbatim, including the full "General Objections" boilerplate block if the responses incorporate one by reference — the model needs the actual repeated language to judge whether an objection reads as request-specific or templated.
- If your AI deficiency-flagging tool exports a table with request numbers already attached, keep that structure in the input; it reduces UNTRACEABLE results caused by ambiguous matching rather than genuine gaps in the record.
- Run this before, not instead of, your own read of the responses — treat NEEDS ATTORNEY REVIEW and UNTRACEABLE items as your worklist, not as the end of the analysis.
