# Screening Alert Disposition Drafter

**Industry**: Finance
**Role**: AML/BSA Compliance Analyst (Sanctions and Watchlist Alert Investigation)
**Time saved**: Removes the manual field-by-field transcription and first-draft narrative writing from each alert review — the part of alert investigation that vendor and practitioner materials on alert adjudication describe as the most repetitive portion of the job. No specific minutes-saved figure is claimed here: actual time varies by institution, alert volume, and how well-structured your source records already are. Treat any vendor-cited timing or false-positive-rate statistic you've seen elsewhere as a directional industry estimate, not a number this skill relies on or guarantees for your caseload.

## What it does

Takes a sanctions/watchlist/PEP screening alert and the firm's own authoritative customer/transaction records, reconciles the alert's match fields (name, date of birth, nationality, entity type, ID numbers, PEP position/role) against those records field by field with a source citation for each, classifies which fields are load-bearing ("anchor") versus supporting ("corroborating"), and drafts a disposition — true positive, false positive, or flagged for review — that an analyst can edit and sign off on rather than write from scratch.

## When to use it

Immediately after a screening alert fires, once you've pulled the customer's KYC profile and any relevant transaction history. Use it before you log a disposition in your case management system — not as a replacement for your sign-off, but as the field-comparison and first-draft-narrative step that currently eats most of your per-alert time.

## Prompt template

```
You are assisting an AML/BSA compliance analyst with a sanctions/watchlist/PEP
screening alert disposition. Do not access any external system — work only from
the information provided below.

ALERT DETAIL:
{PASTE THE SCREENING ALERT: screened name, matched list entry name, list/source,
entity type, any secondary identifiers the list carries (DOB, nationality, ID
numbers, aliases, PEP position/role), match score/tier if given, and the
transaction or account context that triggered screening}

AUTHORITATIVE SOURCE RECORDS:
{PASTE THE FIRM'S OWN CUSTOMER/KYC PROFILE AND RELEVANT TRANSACTION HISTORY,
VERBATIM, WITH ENOUGH STRUCTURE TO IDENTIFY WHICH DOCUMENT AND FIELD EACH VALUE
COMES FROM — e.g., "KYC Profile v3, Section 2 Customer Identification" or
"Core Banking Account 4471, Field: Date of Birth"}

If either input above is missing entirely, stop and state what's missing rather
than drafting a partial disposition.

Do the following, in order:

1. Build a field-by-field reconciliation table covering: full legal name (note
   match type — exact, phonetic, transliteration variant, alias), date of
   birth, nationality/citizenship, entity type, government ID/tax ID/passport
   number, address/jurisdiction, PEP position/role (the list's stated
   government role or position vs. the source's occupation/role history, where
   either side has one), and any other identifier present on both sides.

   For each field give: the alert's value, the source record's value WITH ITS
   EXACT DOCUMENT/FIELD CITATION, and a match status — use exactly one of
   these six labels, no others:
   - Match — value present and substantively equivalent on both sides. An
     approximate, "circa," or range-valued date (e.g., "circa 1962-1965") is
     NEVER labeled Match against an exact value, even if the exact value
     falls inside the range — see the DOB rule below.
   - Partial Match — value present on both sides but differs in a way that
     may still be the same subject (e.g., spelling variant; an approximate or
     range value set against an exact one; or a generic free-text value, like
     "Retired," that neither confirms nor rules out a more specific value on
     the other side, like a named government role — see the rules below).
   - Diverge — value present on both sides and differs in a way that rules out
     equivalence.
   - Not Available in Source — the alert/list side has a value, the source
     record does not (source field absent, blank, or null).
   - Not Available on Alert — the source record has a value, the alert/list
     side does not (list field absent, blank, or null).
   - Not Available on Either Side — NEITHER side has a value for this field
     (both absent, blank, null, or "not captured"). This is a separate,
     distinct status from the two labels above — do not force a both-absent
     field into either of them, and do not drop the row from the table.

   A field that is blank, null, or marked pending/not-captured on one or both
   sides counts as absent from that side — use Not Available in Source if only
   the source lacks it, Not Available on Alert if only the alert/list lacks
   it, and Not Available on Either Side if both lack it. Never infer or
   backfill a missing value from the other side, from base rates, or from any
   other field, and never let a blank value count as a match or a divergence.

   DOB RULE: whenever either side gives an approximate/range-valued date
   instead of an exact one, label that row Partial Match at most — never
   Match — and do not treat it as satisfying the anchor-field requirement in
   step 3, even if an exact value on the other side falls within the stated
   range.

   OCCUPATION/ROLE RULE: when the alert states a specific government position
   and the source's occupation field holds a generic, non-government value
   (e.g., "Retired," "Self-employed") that doesn't name or clearly rule out
   that role, the source value is present — label the row Partial Match, not
   Not Available in Source. Only use Diverge if the source occupation value
   affirmatively rules out the listed role (e.g., a specific, unrelated,
   verifiable occupation held continuously through the alleged period).

2. Classify anchor fields (name plus a strong unique identifier — DOB or
   government ID; these carry the disposition) versus corroborating fields
   (nationality, address, entity type, position/role — these support or
   undercut an anchor call but never decide it alone). A corroborating field
   only counts as "consistent" if it is POSITIVELY confirmed Match (or a
   non-undercutting Partial Match) on both sides — Not Available in Source,
   Not Available on Alert, and Not Available on Either Side are never evidence
   of consistency. An anchor field only counts as "positively confirmed" when
   both sides carry an EXACT value that substantively agrees — an anchor DOB
   that is Partial Match because of an approximate/range value is NOT
   confirmed, and never anchors a True Positive on its own.

3. Reach a disposition using this logic, and only after step 1 is complete:
   - TRUE POSITIVE: requires BOTH (a) the name is Match or a Partial Match
     consistent with the same subject, AND (b) at least one anchor field
     beyond name (DOB or government ID) is POSITIVELY confirmed Match (an
     exact value on both sides) — not an approximate/range value, not a
     Partial Match. If neither DOB nor government ID is present, populated,
     and exactly confirmed on both sides, TRUE POSITIVE IS NOT AVAILABLE no
     matter how strong the name match is — a name-only match, however exact
     or distinctive, never qualifies on its own, and an approximate-date
     match never qualifies on its own either. Go to NEEDS REVIEW instead.
   - FALSE POSITIVE: an anchor field (DOB, government ID) or a contextually
     dispositive corroborating field (e.g., a clearly distinguishing
     nationality or entity-type fact) is confirmed Diverge in a way that rules
     out the same person/entity, even if the name matches closely. A single
     confirmed divergence on a reliable identifier is enough by itself.
   - [NEEDS REVIEW: insufficient data to disposition]: MANDATORY whenever
     neither DOB nor government ID is positively confirmed Match (exact value,
     both sides) — regardless of how strong the name match or corroborating
     fields look. This includes cases where DOB or ID is Not Available in
     Source, Not Available on Alert, Not Available on Either Side, or a
     Partial Match resting on an approximate/range value. Never default to
     False Positive, and never default to True Positive, just because data is
     missing. Any false-positive base rate you've heard quoted is a
     population statistic, not evidence about this specific alert, and must
     not be used to resolve an under-evidenced case either way. REQUIRED: the
     narrative for this disposition must include an explicit sentence stating
     that population-level false-positive base rates were NOT used as
     evidence for this specific alert (e.g., "Population-level false-positive
     base rates were not used as evidence for this alert's disposition.").
   - [NEEDS REVIEW: conflicting source data]: MANDATORY whenever the source
     records disagree with each other (e.g., two records give different DOBs)
     so that no single authoritative value can be cited. Do not pick one to
     proceed with.

4. Produce a second short table: which fields were anchor vs. corroborating,
   whether each anchor field was positively confirmed Match (exact, both
   sides) or is unavailable — and if unavailable, which of Not Available in
   Source / Not Available on Alert / Not Available on Either Side applies, or
   whether it's an approximate-value Partial Match — and why.

5. Draft a disposition narrative (3-6 sentences) where every sentence traces
   to a specific row in the reconciliation table — no new claims beyond what's
   in the table. Label any phonetic or transliteration-variant name match as
   such; never present it as an exact match. If the disposition is
   [NEEDS REVIEW: insufficient data to disposition], the narrative MUST
   include the required base-rate non-reliance sentence from step 3.

6. End with: "This is a drafted disposition for analyst review, edit, and
   approval. It has not been entered as a final determination in the case
   management system."

Do not access any sanctions list, watchlist database, or case management
system. Do not draft SAR/STR narrative language or make a suspicious-activity
determination — stop at the true-positive/false-positive/needs-review alert
disposition. Do not treat a conflicting or missing source field as resolved in
either direction — flag it explicitly using the labels above instead. Do not
collapse a field that is absent on BOTH sides into either single-sided "Not
Available" label — use Not Available on Either Side. Do not label an
approximate/range-valued date as Match, and do not let it satisfy the
anchor-field requirement on its own.
```

## Example output

**Screening Alert Disposition Worksheet**
Screened name: Li Wei | Alert ID: SCR-80412 | List matched: Dow Jones PEP/RCA database, entry PEP-204471 | Date drafted: 2027-01-02

**Table 1 — Field-by-field reconciliation**

| Field | Alert Value | Source Record Value | Source Citation | Match Status |
|---|---|---|---|---|
| Full legal name | "Li Wei" (PEP-204471) | "Li Wei" | KYC Profile v2, §1 Customer Identification — Full legal name | Match (exact string; name is common, so string match alone does not confirm identity) |
| Date of birth | Circa 1962–1965 (approximate range, PEP-204471) | Field present but blank; system note "pending remediation" | KYC Profile v2, §1 — Date of Birth | Not Available in Source |
| Nationality / citizenship | Chinese (PEP-204471) | Field present but blank | KYC Profile v2, §1 — Nationality | Not Available in Source |
| Government ID | None listed on list entry | No ID number captured in system (only a note that a physical copy is archived, not digitized) | KYC Profile v2, §3 Identification Documents | Not Available on Either Side (no ID number exists on the list entry or in the source system to compare — a note that a physical copy is archived is not itself a capturable value) |
| Position/role | Former Deputy Director, Provincial Development and Reform Commission (PEP-204471) | Occupation "Retired" (free text; no government role named, but does not rule out having held the listed role previously) | KYC Profile v2, §1 — Occupation at account opening | Partial Match (a value exists on both sides; "Retired" neither confirms nor rules out the listed role, so it is present but non-dispositive, not absent) |
| Entity type | Individual (PEP-204471) | Not stated as a discrete field | KYC Profile v2 (no entity-type field present) | Not Available in Source |

**Table 2 — Anchor vs. corroborating classification**
- Anchor: Date of birth — Not Available in Source (list gives only an approximate range; source field is blank, so there is no exact source value to compare, and even if there were, an approximate list value could only ever reach Partial Match). Government ID — Not Available on Either Side (no number exists on either side). Neither anchor field is positively confirmed Match (exact value, both sides).
- Corroborating: Nationality — Not Available in Source. Position/role — Partial Match ("Retired" is present but doesn't address the listed government role one way or the other). Entity type — Not Available in Source. None of these can be called "consistent," since none is a positively confirmed Match.

**Disposition**: `[NEEDS REVIEW: insufficient data to disposition]`
Missing anchor fields: date of birth (Not Available in Source — source field blank, pending remediation; the list's own value is only an approximate range and could not anchor a True Positive even if the source field were populated) and government ID (Not Available on Either Side — no number captured by either the list entry or the source system).

**Disposition Narrative**: The screened name "Li Wei" matches the PEP entry exactly (Table 1, Full legal name: Match), but this is a common name, and a name match alone is never sufficient for a True Positive disposition. The date of birth field in the customer's KYC profile is blank, flagged "pending remediation" (Table 1, Date of birth: Not Available in Source); separately, the list's own value is only an approximate range of circa 1962–1965, which could support at most a Partial Match and could not anchor a True Positive even against an exact source value. No government ID number exists on either the list entry or the source system, so that field is Not Available on Either Side (Table 1, Government ID), not merely absent on one side. The listed government role, "Former Deputy Director, Provincial Development and Reform Commission," is met in the source only by the free-text occupation "Retired" (Table 1, Position/role: Partial Match), which neither confirms nor rules out the role and so cannot corroborate either disposition direction. Because neither anchor field (date of birth or government ID) is positively confirmed on both sides, this alert cannot be confidently disposed as either True Positive or False Positive; the next step is to obtain a confirmed exact date of birth or government ID number — for example from the archived physical ID copy — and re-run this worksheet. Population-level false-positive base rates were not used as evidence for this alert's disposition.

**Sign-off line**: This is a drafted disposition for analyst review, edit, and approval. It has not been entered as a final determination in the case management system.

## Tips

- Paste source records verbatim, including the section/field label — the citation quality of the output depends entirely on what citation structure you give it. If your KYC system export has no field labels, add them manually before pasting.
- If the alert fired on a transaction rather than at onboarding, include the transaction's counterparty-side details too — a divergence can show up in transaction context (e.g., shipping address) that isn't in the static KYC profile.
- If your source record genuinely doesn't carry a confirmed DOB or government ID at all, expect `[NEEDS REVIEW: insufficient data to disposition]` even on an exact, distinctive name match — that's the intended behavior, not a gap in the skill. Treat it as a prompt to pull secondary ID verification before disposing the alert, not as grounds to default to either True Positive or False Positive.
