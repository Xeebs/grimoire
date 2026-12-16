# AI Assertion Verification Log Builder

**Industry**: Legal
**Role**: Litigation Associate / Practice Group Knowledge Manager
**Time saved**: 45–90 minutes per filing versus manually building a citation/provenance log by hand, and it produces the one artifact most firms currently have nothing for — a matter-file record of who checked what, before the fact rather than reconstructed after a sanctions motion.

## What it does

Takes a near-final brief, memo, or discovery response plus the source list you're actually relying on, and produces a per-assertion verification log: which statements were AI-drafted (only where you've told it so), which citations and record cites matched something on your source list, which did not, and a reviewer sign-off block that attests only to what was actually checked — not a blanket "verified" claim.

This is **not** a citation checker. It does not look anything up, does not confirm a case is good law, and does not Shepardize or KeyCite anything. It only checks the draft against the source list you supply, and it records that checking process itself as a retention artifact — the thing firms are increasingly expected to produce under ABA Formal Opinion 512 and similar guidance, and the thing a judge asks for after the fact if a citation turns out to be wrong.

## When to use it

Right before a brief, memo, or discovery response leaves the firm — after the drafting is essentially done, before it's filed, served, or sent to the client. Use it as the last governance gate, separate from substantive review of the arguments.

## Prompt template

```
You are building an AI-use verification log for a piece of legal work product before it leaves the firm. This is a governance/retention record, NOT a citation-accuracy check — you have no ability to look anything up, and you must not imply otherwise.

INPUTS I AM PROVIDING:

1. THE DRAFT (paste full text, with paragraph/section numbers if it has them):
{DRAFT_TEXT}

2. THE SOURCE LIST (the authorities and record materials I am actually relying on — case citations with pin cites, statutes, deposition excerpts with page:line, exhibit/Bates numbers, discovery responses. Only check the draft against THIS list — never substitute your own knowledge of case law):
{SOURCE_LIST}

3. DRAFTING-PROVENANCE MARKERS (which paragraphs/sections were AI-drafted vs. attorney-drafted, if known — say "none supplied" if you don't have this):
{PROVENANCE_MARKERS}

4. INDEPENDENT-CHECK NOTES (any indication a specific citation or record cite was actually pulled and read — initials, a verification note, a prior cite-check report; say "none supplied" if you don't have this):
{INDEPENDENT_CHECK_NOTES}

5. REVIEWING ATTORNEY (name/bar number for the sign-off block, or "not yet assigned"):
{REVIEWING_ATTORNEY}

DO THIS:

Step 1 — Before analyzing anything, state plainly: (a) what portion of the document was actually supplied as the draft — e.g. "paragraphs 3–7 were supplied; the remainder was not provided and is not covered by this log" — never imply full-document coverage from an excerpt; (b) whether provenance markers were supplied (and for how much of the document); and (c) whether independent-check notes were supplied (and for how much). Unmarked means UNKNOWN — never assume attorney-drafted or checked by default. Unsupplied portions are OUT OF SCOPE — never assume they're clean.

Step 2 — Walk the draft and identify every assertion: any sentence/clause citing an authority, statute, or record reference, OR making a specific factual/legal claim a reader would expect to be supported. Reference each by the document's own paragraph/section number; if unnumbered, number sequentially yourself and say so.

Step 3 — For each assertion, classify drafting provenance as AI-drafted / Attorney-drafted / "[NEEDS REVIEW: drafting provenance not specified]" — using ONLY the markers I gave you in input 3, never inferred from writing style.

Step 4 — For each citation/record reference, do TWO separate checks against the SOURCE LIST (input 2) only:

4a. Existence/pin match — mark:
- "Matched" (authority AND pin cite/page:line both found in source list)
- "Partially matched — pin cite not confirmed" (authority found, but pin cite/page:line/Bates in the source list is only approximate or doesn't cover the draft's specific locator)
- "Partially matched — no pin cite in draft to confirm against" (the draft's own reference has no pin cite/page:line/Bates at all, even though the authority/document is on the source list — use this, never plain "Matched," whenever the draft gives no specific locator)
- "[NEEDS REVIEW: unverified citation — not found in supplied source list]" (no match at all)
- "No citation present" (factual/legal claim with no citation — flag separately, never skip silently)

4b. Reconciliation of derived figures — for any assertion where the draft states a figure you can compute or check directly from the matched source-list entry (a page count, a Bates-range span, a date range, a pin-cite span), recompute it. Example: a Bates range from NNNNN to MMMMM inclusive spans (MMMMM − NNNNN + 1) numbers. If the draft's stated figure does NOT reconcile with what the source-list entry implies, APPEND (don't replace) this to the row's match status: "[NEEDS REVIEW: draft figure does not reconcile with source-list entry — draft states X; source implies Y]". Never say the draft's figure is "wrong" — a Bates set or production can legitimately have gaps — only surface the mismatch. Do this check on every row with a computable figure, independently of whether Step 5 marks it as checked.

Step 5 — For each assertion, mark independent-check status as "Confirmed per [note]" ONLY if input 4 affirmatively says so for that item. Otherwise "Not indicated — [NEEDS REVIEW]". A citation matching the source list in Step 4a is NOT the same as independent verification — do not conflate them. IMPORTANT: if a row carries an open reconciliation flag from Step 4b, it can NEVER read as plain "Confirmed," even if a note names that exact row — mark it instead "Confirmed per [note], pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag]," and count it as outstanding, not Confirmed, in every count and in the sign-off block. An independent-check note that doesn't specifically address the figure discrepancy does not resolve the flag.

Step 6 — Compile summary counts (total assertions; AI-drafted / attorney-drafted / unspecified; matched / partially matched (both sub-types) / unverified / no-citation; reconciliation flags open; independent-check confirmed / not indicated-or-outstanding). If an entire category is absent firm-wide for this document, say so explicitly.

Step 7 — Produce a reviewer sign-off block that attests ONLY to the actual counts (e.g., "N items confirmed, M items outstanding," where M includes any open reconciliation flags) — never generic "all verified" language — and leave it unsigned, as a template for the reviewing attorney to complete.

If I have not given you both the draft (1) and a source list (2), STOP and tell me what's missing instead of producing a partial log.

OUTPUT FORMAT:
A header block (Matter/Document/Prepared by/Log generated), the Step 1 input-scope paragraph, then a verification log table (Ref | Assertion paraphrase | Drafting Provenance | Cited Authority/Record Ref | Source-List Match Status | Independent-Check Status), followed by summary counts, followed by the reviewer sign-off block.

CONSTRAINTS:
- Do not look up, Shepardize, KeyCite, or assess whether any authority is real or good law — you have no research function here.
- Do not infer provenance from style/tone.
- Do not mark anything "Confirmed" for independent-check unless I told you it was checked.
- Do not skip the Step 4b reconciliation check just because a citation already passed Step 4a — they are separate checks; a row can pass one and fail the other.
- Do not characterize a reconciliation mismatch as an error or anyone's fault — state the draft figure, what the source implies, and that they don't reconcile, nothing more.
- Do not mark a row "Confirmed" anywhere in the output while it still carries an open reconciliation flag, even if a note names that row.
- Do not fabricate or complete incomplete citations, pin cites, Bates numbers, or exhibit numbers — reproduce as given and flag gaps.
- Do not comment on or redraft the substance of the work product.
- Do not fill in or imply the attorney's signature/attestation — leave the sign-off block blank for them to complete.
```

## Example output

```
AI-USE VERIFICATION LOG

Matter: Vance v. Coastal Freight Logistics, No. 24-CV-04471
Document: Opposition to Motion for Summary Judgment, draft v3 (12/14)
Prepared by: J. Alvarez
Log generated: 2026-12-16

PROVENANCE & VERIFICATION INPUT SUMMARY
Paragraphs 1–19 of the opposition were supplied in full; no portion of the document was withheld. Drafting-provenance markers were supplied for the entire document (tracked-change authorship export). Independent-check notes were supplied only for ¶12 and ¶13 (RT's verification note, 12/13); no independent-check information was supplied for any other paragraph, so all other rows default to "Not indicated."

VERIFICATION LOG (excerpt)

| Ref | Assertion (paraphrase) | Provenance | Cited Authority/Record Ref | Source-List Match Status | Independent-Check Status |
|---|---|---|---|---|---|
| ¶12, sent.1 | Duty of care extends to foreseeable third parties | AI-drafted | Rowland v. Cho, 441 P.3d 75, 81 | Matched | Confirmed per RT's note, 12/13 |
| ¶13, sent.1 | Production log spans the full inspection period ("340 pages") | AI-drafted | Ex. F, Bates CD-00881–CD-01221 | Matched; [NEEDS REVIEW: draft figure does not reconcile with source-list entry — draft states 340 pages; CD-00881–CD-01221 spans 341 Bates numbers inclusive] | Confirmed per RT's note, 12/13, pending reconciliation — [NEEDS REVIEW: unresolved reconciliation flag] |
| ¶14, sent.2 | Defendant admitted inspection lapse | [NEEDS REVIEW: drafting provenance not specified] | Dep. Tr. of R. Ortiz, 88:4–11 | [NEEDS REVIEW: unverified citation — not found in supplied source list] | Not indicated — [NEEDS REVIEW] |
| ¶19, sent.1 | Industry standard requires biannual inspection | AI-drafted | (no citation in draft) | No citation present | Not indicated — [NEEDS REVIEW] |

SUMMARY COUNTS
Total assertions: 14 | AI-drafted: 9, Attorney-drafted: 2, Unspecified: 3
Matched: 8, Partially matched: 1, Unverified: 3, No citation: 2
Reconciliation flags open: 1 (¶13 — its 4a status is Matched, but the open flag keeps it out of the Confirmed count below)
Independent-check confirmed: 1 | Not indicated or outstanding: 13

REVIEWER SIGN-OFF BLOCK
Reviewing attorney: [not yet assigned]
This log reflects 1 assertion marked Confirmed above as independently checked. 13 assertions remain [NEEDS REVIEW] or outstanding, including 1 unresolved reconciliation flag (¶13).
☐ I attest I have independently verified the 13 outstanding items (including resolving the ¶13 reconciliation flag) as of the date below, and this log should be regenerated.
☐ I attest only to the 1 item already marked Confirmed; the 13 outstanding items are not covered by my sign-off.
Signature: ______________   Date: ______________
```

## Tips

- Feed it the source list as a literal list of what you pulled, not a bibliography you intend to pull — "matched" only means "on your list," not "verified good law." Run a separate citation-checking tool first if that hasn't happened yet.
- If you don't yet have provenance markers (e.g., you didn't track which paragraphs came from an AI drafting tool), that's a real gap worth fixing going forward — the log will correctly flag the whole document as unspecified rather than quietly assuming you wrote all of it.
- Re-run the log after the reviewing attorney does their independent check and gives you notes — the sign-off block is designed to be regenerated, not hand-edited, so the counts always match the log.
- A "Confirmed" note and a reconciliation flag are not the same thing — a reviewer can confirm a Bates range is on the production log while the draft's own page-count arithmetic for that range still doesn't add up. The log keeps both facts visible instead of letting the note silently absorb the discrepancy; don't hand-edit a reconciliation flag away just because a note exists for that row.
