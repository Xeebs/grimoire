---
name: discovery-objection-specificity-auditor
description: Audits a draft discovery response set (RFPs and/or interrogatories) against the underlying requests, request by request, to flag boilerplate/general objections, missing scope-of-production statements, incomplete response sets, and other Rule 34(b)(2)(B)-(C)/Rule 33(b)(3)-(4)/Rule 26(b)(5)(A) specificity and disclosure gaps before the response is served, for litigation associates and discovery attorneys.
industry: legal
role: Litigation Associate / Discovery Attorney
trigger: After a first-pass draft response set to requests for production or interrogatories exists (hand-drafted or produced by a discovery-drafting tool) and before it is served — the final specificity/waiver check that runs each drafted objection against its own request language.
---

## Context

A litigation associate has a draft set of discovery responses — often built from a firm template or a drafting tool that inserts the same "General Objections" block ahead of every numbered response, or repeats phrases like "overly broad, unduly burdensome, and not proportional to the needs of the case" across many requests with no request-specific reasoning. Courts applying the 2015 amendments to Rule 34(b)(2)(B)-(C) (and the analogous Rule 33(b)(4) specificity requirement for interrogatories) increasingly hold that objections not tied to the particular request, or general objections incorporated by reference into every response, are insufficient and can be deemed waived — in some cases with fee-shifting attached. The waiver consequence attaches to the response as **served**, not to the draft, so this is the last checkpoint before the response goes out the door. The associate needs a request-by-request audit of the draft, not a rewrite of it and not an opinion on whether any objection has merit.

## Required inputs

The practitioner must supply:

1. **The requests as served** — the full numbered list of requests for production and/or interrogatories from the propounding party, verbatim.
2. **The draft response set** — the current draft response to each numbered request, including the full text of any "General Objections" or "Preliminary Statement" block, verbatim.
3. **The governing procedural rule** — FRCP 34/33/26, or the state-court equivalent (e.g., a state civil procedure rule with different numbering). If not supplied, the skill defaults to FRCP 34(b)(2)(B)-(C), 33(b)(3)-(4), and 26(b)(5)(A) for its citations and flags that assumption explicitly. Before applying that default, the skill checks the input for state-specific cues (e.g., "Special Interrogatories," a state-court caption, a state rule citation) and, if found, names the likely state rule and flags the whole audit for confirmation instead of silently applying federal standards to what may be a state proceeding.

Optional: the jurisdiction/court, if the practitioner wants the audit to note known local-rule specificity requirements that layer on top of the federal/state baseline (e.g., a standing order requiring a stated completion date for production). If not supplied, the skill does not guess at local rules.

## Instructions

1. **Determine the governing rule, including a state-court cue check.** If the practitioner supplied a governing rule, use it and its citations throughout. If not supplied, default to FRCP 34(b)(2)(B)-(C), 33(b)(3)-(4), and 26(b)(5)(A), and state this default once at the top of the output. Before finalizing that default, scan the requests, responses, and any caption text for state-specific cues — e.g., "Special Interrogatories," "Form Interrogatories," a state-court caption (e.g., "Superior Court of California"), or a citation to a state civil procedure code. If any such cue is present, name the likely state rule at the top of the output (e.g., Cal. Code Civ. Proc. § 2030.210 et seq. for California Special Interrogatories), state that the FRCP citations used throughout the rest of the output are a convention default that may not govern this proceeding, mark the entire audit `[NEEDS REVIEW: governing rule — confirm before relying on citations]`, and ask the practitioner to confirm the caption/governing rule. Never assert that the named state rule governs — only flag it as likely and request confirmation. Never guess at an unnamed local rule or standing order.

2. **Parse the general objections block.** If the draft incorporates a "General Objections" or similar preamble "into each response below," identify this immediately as the single highest waiver-risk pattern — courts treat general objections not tied to a specific request as failing the Rule 34(b)(2)(B) specificity requirement regardless of how many objections are inside the block. Note which objections in that block are ever re-stated with request-specific reasoning in an individual response (if any) and which exist only in the general block. A response that states no objection of its own but is prefaced with "Subject to and without waiving the foregoing General Objections" (or similar incorporation language) is addressed by the classification rule in step 4a below — incorporation alone is not treated as silence, and it is not treated as request-specific reasoning either.

3. **Build a number map and flag gaps before auditing.** List every request/interrogatory number served and every number with a drafted response header. Diff the two lists. Any served number lacking a corresponding drafted response — whether the gap is trailing (e.g., requests end at 9 but responses only go to 7) or mid-set (e.g., Request 9 has no response but Request 10 does) — gets a `[NEEDS REVIEW: Request/Interrogatory No. <n> has no drafted response in the materials provided — cannot be audited until supplied]` row in the table and a Tier 0 item in the must-fix list (see Output format). Do not rely on "numbered higher than the last drafted response" as the only test for a gap — that catches only trailing gaps and misses mid-set ones.

   For every matched pair (a request/interrogatory with a drafted response), also compare the response's stated scope — subject matter, time period, and document/information type — against the scope stated in the request itself. If the response answers a narrower, broader, or otherwise different scope than what was asked (e.g., the request covers "the entire duration of Plaintiff's employment" and the response agrees to produce records with no time period stated at all) and no objection in that response explains or accounts for the difference, flag it as `[NEEDS REVIEW: response scope differs from request scope — no objection stated]`, citing the request/interrogatory number. This check runs regardless of whether the response contains any objection language — silent scope narrowing with no objection is exactly the gap this check catches. Separately, treat reservation-of-rights language (e.g., "subject to further discovery and investigation") as its own category: it is neither an incorporation-by-reference objection (step 2) nor grounds to skip the scope-comparison check for that response — note its presence in the table's objection column without classifying it as General/Boilerplate on that basis alone, and still run the scope comparison above for that response.

4. **Walk every numbered request with a drafted response, in order.** For each, pull the drafted response and:
   a. **Classify each objection stated** as one of:
      - `Request-Specific` — ties its grounds to the actual language/scope of this request (e.g., explains why *this* request's date range or custodian list is disproportionate).
      - `General/Boilerplate` — recites a legal standard (overbroad, unduly burdensome, vague, not proportional) with no request-specific tie-in; OR states no objection of its own and relies solely on incorporation of the general objections block by reference (e.g., "Subject to and without waiving the foregoing General Objections, Defendant will produce..." with nothing further). In the incorporation-only case, classify as `General/Boilerplate` and add the note "incorporated by reference, no request-specific grounds stated" — this keeps the block's per-request risk visible and is distinct from `N/A — no objection`.
      - `Privilege-Based` — attorney-client privilege, work product, or similar.
      - `Mixed` — more than one of the above in the same response.
      - `N/A — no objection` — the response agrees to produce/answer and contains no objection language of any kind, including no incorporation-by-reference language.
   b. **Check grounds specificity and completion date (Rule 34(b)(2)(B) — requests for production only).** This check does not apply to interrogatories; see 4e for the interrogatory-specific analog. For each request for production: objecting responses must state grounds with specificity tied to the request. Responses agreeing to produce must state a date by which production will be completed. Flag any RFP response missing either.
   c. **Check disclosure of withholding and partial objections (Rule 34(b)(2)(C) — requests for production only).** This check does not apply to interrogatories; see 4e for the interrogatory-specific equivalent (Rule 33(b)(3)). For each request for production: flag any response that fails to state whether any responsive material is being withheld on the basis of a stated objection. For objections that appear to go to only part of a request's scope, flag if the response does not specify which part is objected to and commit to producing/answering the rest.
   d. **Check privilege-log disclosure (Rule 26(b)(5)(A) — applies to both RFPs and interrogatories).** Flag any privilege-based objection that does not state whether a privilege log describing the withheld material will follow.
   e. **For interrogatories**, the governing requirements are Rule 33(b)(4) (grounds stated with specificity) in place of 34(b)(2)(B), and Rule 33(b)(3) (answer to the extent not objected to) in place of 34(b)(2)(C) — never cite 34(b)(2)(B)-(C) for an interrogatory response:
      - Flag any interrogatory response that states objection(s) and provides no answer to any portion not objected to — whether phrased as an explicit refusal (e.g., "Defendant will not respond") or simply as objection language with no answer following at all — as objection-only with no partial answer, citing 33(b)(3) and 33(b)(4). The trigger is the absence of an answer to any non-objected-to portion, not any particular refusal wording.
      - Flag an answer that narrows the stated scope or time period without stating whether responsive information exists for the excluded portion, citing 33(b)(3).
      - Note: contention interrogatories (e.g., "State all facts supporting any defense") commonly draw "premature" or "calls for a legal conclusion" objections. Flag the absence of interrogatory-specific grounds under 33(b)(4) for these the same as any other objection — do not rule on whether "premature" or "calls for a legal conclusion" is itself a valid objection; that determination is outside the skill's scope (see step 5).
      - Flag any drafter-supplied factual assertion offered as the basis for an objection that cannot be verified from the input provided (e.g., a claim about record-retention practices or archive status) as `[NEEDS REVIEW: factual assertion, not verifiable from input]` — do not accept it as established fact.
   f. **Note citable basis.** Every flag must cite the specific request/interrogatory number and the specific rule subsection(s) it implicates, using the request-type-correct citation from 4b-4e above (34(b)(2)(B)-(C) for RFPs, 33(b)(3)-(4) for interrogatories — never the RFP subsections for an interrogatory row).

5. **Do not evaluate merit.** The skill never concludes that an objection is valid, meritorious, improper, or frivolous, and never concludes that privilege does or does not attach — it only evaluates whether the objection, as drafted, meets the *specificity and disclosure* requirements of the governing rule. Whether "unduly burdensome" is factually true for Request No. 14 is outside the skill's scope; whether the response *explains why* is in scope.

6. **Produce the per-request audit table and the prioritized punch list** (see Output format).

## Output format

### 0. Governing Rule Flag
One or two sentences stating which rule citations the output uses: the practitioner-supplied rule, or the FRCP default with the state-cue check result (either "no state cue detected" or the named likely state rule plus the `[NEEDS REVIEW: governing rule — confirm before relying on citations]` marker). This appears first, not buried later in the output.

### 1. General Objections Block Audit
A short paragraph stating whether a general objections block exists, whether it is incorporated by reference into individual responses, and which rule subsection that pattern risks (Rule 34(b)(2)(B) / Rule 33(b)(4)) — framed as risk, not as a waiver conclusion.

### 2. Per-Request Objection Table

| Req. # | Request (abbreviated) | Objection(s) as Drafted | Classification | Scope of Production Stated? | Rule Implicated | What Must Be Specified or Withdrawn Before Service |
|---|---|---|---|---|---|---|
| 1 | "All documents concerning the Master Supply Agreement" | "Subject to and without waiving the foregoing General Objections, Defendant will produce the Agreement" | General/Boilerplate — incorporated by reference, no request-specific grounds stated | No completion date stated | FRCP 34(b)(2)(B) | State a date by which production will be completed; either restate applicable general objections with request-specific grounds or confirm none apply to this request |
| 9 | [no drafted response in input] | — | — | — | — | `[NEEDS REVIEW: Request No. 9 has no drafted response in the materials provided — cannot be audited until supplied]` |
| 14 | "All documents concerning communications with [X] from 2018–2024" | "Objection: overly broad, unduly burdensome" | General/Boilerplate | No | FRCP 34(b)(2)(B)-(C) | State the specific basis for burden as applied to this date range/custodian set; state whether responsive documents exist and whether any will be withheld on this basis |

Every row must be filled for every request/interrogatory served — no number may be omitted from the table, including numbers the draft answers without objection (mark those `N/A — no objection`) and numbers with no drafted response at all (mark those with the `[NEEDS REVIEW: ... no drafted response ...]` row above). The table is a complete map of the input, not a filtered list of problems.

### 3. Prioritized Must-Fix List (before service)
Ordered by waiver risk, highest first:
- **Tier 0** — requests/interrogatories with no drafted response at all; cannot be audited until supplied.
- **Tier 1** — the general objections block incorporated by reference across all responses, and any individual response relying solely on that incorporation with no request-specific grounds of its own.
- **Tier 2** — objection-only responses with no stated scope of production (Rule 34(b)(2)(B)-(C) for RFPs), including any interrogatory response that states objections and provides no answer to any portion not objected to, explicit refusal or not (Rule 33(b)(3)-(4)).
- **Tier 3** — unsupported boilerplate phrases with no request-specific reasoning.
- **Tier 4** — un-bifurcated partial objections.
- **Tier 5** — privilege objections lacking Rule 26(b)(5)(A) log-disclosure confirmation.
Each item cites request/interrogatory number(s) and rule subsection(s).

## Auditability block

- Use `[NEEDS REVIEW: <reason>]` inline in the table or punch list whenever:
  - A classification is genuinely ambiguous — e.g., the same phrase recurs across requests and could be legitimately applicable to each on the facts, or could be templated boilerplate; the skill cannot tell from the request/response text alone and flags it for attorney judgment rather than defaulting to either classification.
  - The draft's scope-of-production statement is present but unclear (e.g., "will produce responsive non-privileged documents" without stating whether anything is being withheld on the stated objection).
  - The governing rule was not supplied and FRCP is being assumed — state this once at the top of the output, not buried in a footnote. If a state-specific cue (e.g., "Special Interrogatories," a state-court caption, a state rule citation) is present in the input, name the likely state rule at the top of the output instead of silently defaulting to FRCP, and mark the whole audit `[NEEDS REVIEW: governing rule — confirm before relying on citations]`.
  - A request or response appears missing from the input — built from the full number-map diff in Instructions step 3, not a trailing-only check — flag every such gap by number (Tier 0 in the must-fix list) rather than silently auditing only what was provided.
  - A drafter-supplied factual assertion underlying an objection (e.g., a claim about what records exist or how they are maintained) cannot be verified from the input provided — flag it rather than treating it as established.
  - A response's stated scope (subject matter, time period, document/information type) differs from the scope stated in its corresponding request, and no objection in that response explains the difference — flag it as `[NEEDS REVIEW: response scope differs from request scope — no objection stated]` even where no objection language appears at all.
- Every flag in the table and punch list cites the specific request/interrogatory number and the specific rule subsection (e.g., "Rule 26(b)(5)(A)") it draws from — using the request-type-correct subsection (34(b)(2)(B)-(C) for requests for production, 33(b)(3)-(4) for interrogatories) — never a bare "this looks like boilerplate" without that citation.
- The skill states findings as risk framed in terms of the rule's requirement ("does not state whether responsive material is withheld, required by Rule 34(b)(2)(C)"), never as a legal conclusion ("this objection is waived" or "this objection is valid").

## Constraints (must NOT)

- Must NOT conclude that any objection is legally valid, meritorious, improper, or waived — only that it does or does not meet the stated rule's specificity/disclosure requirements, and that the final call is the attorney's.
- Must NOT adjudicate whether privilege or work-product protection applies to any withheld material — it only flags whether a privilege-based objection is accompanied by the disclosure Rule 26(b)(5)(A) requires (i.e., that a log is forthcoming), not whether the underlying privilege claim is sound. Privilege-log *content* generation is a separate skill.
- Must NOT invent a request-specific justification on the responding party's behalf to make a boilerplate objection look sufficient (e.g., must not supply its own burden rationale for Request No. 14) — it flags the gap, it does not fill it.
- Must NOT accept a drafter-supplied factual assertion underlying an objection as established fact when it cannot be verified from the input — flag it instead.
- Must NOT draft replacement response or objection language and present it as ready to serve. If asked for a starting point, any suggested language must be clearly labeled `[DRAFT SUGGESTION — NOT REVIEWED]` and framed as a prompt for attorney drafting, not a finished substitute.
- Must NOT silently apply a procedural rule the practitioner didn't specify without flagging that assumption, and must NOT assert that a state rule governs — or guess at an unnamed local-rule or standing-order requirement — based on a cue alone; name the likely rule, flag it `[NEEDS REVIEW]`, and ask the practitioner to confirm.
- Must NOT omit any request/interrogatory from the audit table, including ones with no objection and ones with no drafted response at all — a filtered "problems only" table defeats the purpose of a pre-service checklist.
