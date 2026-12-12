# Auditability Backfill — Spot-Check Against New Criterion 6

**Date**: 2026-12-12
**Scope**: Criterion 6 ("Auditable") only. Criteria 1–5 already passed per each skill's `tests/result.md` and are not re-litigated here.

---

## 1. rfp-response-coordinator

**Verdict**: PASS — no changes needed.

**Reasoning**: This skill is built around gap-flagging as its core enforcement mechanism, not an add-on.
- Gap-flagging: Step 2 runs an explicit keyword verification before any match is confirmed; a requirement can only be DIRECT/ADAPT/PARTIAL if a library entry names the specific integration/certification/capability, otherwise it is forced to `NO MATCH`. Step 2D adds a "library staleness" flag when context suggests a capability exists but isn't documented. Named-entity preservation (Step 3H) explicitly refuses to silently expand lists and inserts `[NOTE: ... not confirmed in library]` instead. Step 0 forces process constraints (e.g., AI-content restrictions) to the top of the output, unconditionally, even when none are found ("None identified" is still rendered).
- Citation: Every row cites a specific `Req ID` (verbatim source numbering) and a specific library `Entry ID` in the matching table; the "Why no match" field names exactly what's missing (e.g., "no mention of WORM, immutable retention, or 17a-4").
- This is the strongest of the three on this criterion — it is effectively the reference implementation of "classify NO MATCH rather than fabricate."

**Changed**: Nothing.

---

## 2. saas-renewal-risk-scorer

**Verdict**: PASS — no changes needed.

**Reasoning**: Input here is a structured account summary, not a document with numbered sections, so literal "cite source section" doesn't apply in the RFP sense — but the skill enforces the equivalent: every scored claim must ground to a specific named metric, stakeholder, date, or quote, never a generic statement.
- Gap-flagging: Step 1 instructs "If any field is missing or ambiguous, note it explicitly rather than assuming a value." A dedicated `Data Gaps` section is mandatory in every output (states "None identified" if clean). Constraints explicitly forbid inventing account data and require marking missing fields "Insufficient data."
- Citation/grounding: Constraints ban generic talking points outright ("we want to ensure you're getting value" is explicitly disallowed) and require every talking point to reference a specific metric, name, date, or outcome from the input — functionally equivalent to citation given the input's structure.
- The example output's "Data Gaps" section (competitor name unspecified, CFO transition context unclear) demonstrates the behavior isn't just aspirational — it's exercised.

**Changed**: Nothing.

---

## 3. competitive-battlecard-builder

**Verdict**: PASS — no changes needed.

**Reasoning**: Possibly the most explicit of the three on this exact criterion.
- Gap-flagging: Every step (1–4) has a defined `[NEEDS MORE DATA: recommended source — ...]` or `[GAP: no counter available from stated positioning — recommend PMM review before publishing]` fallback instead of silent fabrication. A `Source confidence: High/Medium/Low` field is mandatory on every card. A dedicated `Data Gaps` section lists any underspecified section. Constraints state directly: "A gap-flagged battlecard is more useful than a fabricated one."
- Citation: Section 3 requires a frequency count ("cited in 7 of 12 reviews") plus a verbatim quote per weakness; Section 1 requires verbatim positioning language where available; Section 6 objection handlers must cite the exact capability name from the user's own positioning statement, with an explicit gap flag if no matching capability exists.

**Changed**: Nothing.

---

## Summary

All three skills already satisfy the new "Auditable" criterion as written — each was independently designed with explicit NO MATCH / NEEDS MORE DATA / GAP flagging and specific source citation (entry IDs, verbatim quotes, named metrics) as a load-bearing mechanism rather than a cosmetic addition. No SKILL.md or README.md edits were required for any of the three.
