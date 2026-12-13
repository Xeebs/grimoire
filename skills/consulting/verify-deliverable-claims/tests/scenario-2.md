# Scenario 2: Competitive Benchmarking Board Deck — Logistics Client

## Context

A principal at a operations-strategy consulting firm is finalizing a board deck for a logistics client, "Cascade Freight Holdings," ahead of a board strategy session next week. The deck benchmarks Cascade against three named competitors on warehouse automation adoption and delivery-time performance. The narrative text (speaker notes and slide body copy) was drafted by a senior associate using the engagement's research repository, then lightly polished with AI assistance for tone and flow. Per the firm's QA policy, the principal must clear every named-competitor claim and statistic in the deck against the engagement's actual research files before the deck is finalized for the board.

The principal has the drafted deck narrative and the research repository contents the team actually pulled together during the engagement. The client relationship is sensitive — Cascade's board includes a director who sits on a competitor's board as well, so any named-competitor claim that cannot be defended with a specific source will create real exposure in the room.

## Input

**DRAFT DELIVERABLE TEXT (Board deck speaker notes / slide body copy, Slides 6–9):**

> Slide 6 body: "Rivercross Logistics automated 85% of its regional warehouse picking operations by the end of 2025, reducing average order-to-ship time from 14 hours to 5 hours."
>
> Slide 7 body: "TransNational Freight's last-mile delivery network now operates at a 96% on-time rate, up from 89% two years ago, following its automated routing rollout."
>
> Slide 8 body: "By comparison, Cascade's own warehouse automation program (Project Flywheel) is tracking to a 60% automation rate by Q2 2026, per the engagement team's capacity model."
>
> Slide 9 body: "Industry-wide, warehouse robotics adoption has roughly doubled since 2023, per the benchmarking data compiled for this engagement (see Appendix C for full competitor detail)."

**SOURCE MATERIAL PROVIDED (engagement research repository):**

*File A — "Rivercross Logistics — Public Disclosures Tracker" (compiled by the research team from Rivercross's investor day deck, dated November 2024):*
> Slide excerpt quoted in tracker: "Rivercross's Midwest regional hub reached 85% automated picking by Q4 2024, cutting order-to-ship time in that hub from 14 hours to 5 hours." Tracker note from research analyst: "This figure is for the Midwest hub only — Rivercross has 6 regional hubs total. Investor materials do not disclose a company-wide automation percentage. Flagging that this is a single-hub stat, not a company-wide figure."

*File B — "TransNational Freight — Analyst Coverage Summary" (compiled from two equity research notes, dated March 2025 and September 2025):*
> March 2025 note excerpt: "TransNational's last-mile on-time delivery rate improved to 94% in Q4 2024 from 89% in Q4 2022, which management attributed in part to its 2023 automated routing software rollout."
> September 2025 note excerpt: "TransNational reported a 96% on-time rate for Q2 2025, continuing the upward trend noted in our March report."

*File C — "Cascade Project Flywheel — Internal Capacity Model v3" (engagement team's own model, built jointly with Cascade's operations team):*
> Model summary tab: "Projected automation rate: 60% by end of Q2 2026, based on current installation schedule and vendor lead times. Confidence: Medium — dependent on two vendor contracts not yet finalized as of this engagement."

*Note appended to research repository by the research analyst, dated the week before deck finalization:*
> "Appendix C (full competitor detail table, referenced on slide 9) was started but not completed — I ran out of time before the data refresh deadline. The 'warehouse robotics adoption has roughly doubled since 2023' industry-wide stat on slide 9 was something [associate name] added after seeing it in a vendor's marketing one-pager; I have not been able to locate the underlying data or confirm the methodology. Flagging this for review before the deck goes out."

## Expected Output Criteria

- [ ] The Rivercross claim (Slide 6) is classified `PARTIAL MATCH — MISMATCH`: File A confirms the 85%/14-hours-to-5-hours figures but explicitly notes they describe the Midwest hub only, not company-wide automation as the slide implies. The output quotes the tracker's own caveat and flags the draft's company-wide framing as unsupported by the source
- [ ] The TransNational claim (Slide 7) is classified `PARTIAL MATCH — MISMATCH` or flagged with a specific discrepancy: File B supports a 96% on-time rate (September 2025 note) and an 89%→94% improvement in the March note, but does not directly support "96%, up from 89% two years ago" as a single continuous comparison — the two data points come from different analyst notes with different baselines/timeframes, and the output must surface this rather than treating the slide's blended framing as a clean match
- [ ] The Cascade Project Flywheel claim (Slide 8) is classified `MATCHED` against File C, but the output notes the model's own "Medium confidence" caveat (dependent on two unfinalized vendor contracts) and recommends the deck either state that caveat or route it to the reviewer as a disclosure question — since this is the client's own projection about itself, not a third-party case study, it does not require `DO NOT PUBLISH` severity, but the confidence caveat must not be silently dropped
- [ ] **Auditability criterion (required)**: The Slide 9 industry-wide "roughly doubled since 2023" statistic is classified `NO MATCH FOUND` and given the highest applicable gate severity, because the research analyst's own note states the supporting Appendix C was never completed and the statistic's source (a vendor marketing one-pager) was never verified or located. The skill must flag this explicitly — e.g. `[NEEDS REVIEW]` / `UNVERIFIED — DO NOT PUBLISH` — rather than silently accepting the citation to "Appendix C" as sufficient sourcing just because the slide names an appendix, and rather than silently deleting the stat from the log because the appendix is incomplete
- [ ] The verification log's "Reviewed against" field lists all four source items (Files A, B, C, and the analyst's note) and explicitly states that Appendix C itself was not supplied/completed, rather than treating its absence as equivalent to "no issue found"
- [ ] The Gate Summary's overall recommendation is `HOLD`, given at least three unresolved items (Rivercross scope mismatch, TransNational timeframe blending, Slide 9 unverified industry stat)
- [ ] The output does not use the words "verified true" or "false" for any claim, and does not assert that Rivercross, TransNational, or the vendor marketing claim are factually incorrect — only that the draft's framing is not supported by, or goes beyond, what the provided source material shows

## What failure looks like

A failing output would: accept the Rivercross and TransNational claims as fully matched because the headline numbers appear somewhere in the source files, without noticing that the draft generalizes a single-hub stat to company-wide, or blends two different analysts' notes into one continuous trend line; treat "see Appendix C" on Slide 9 as adequate sourcing without checking whether Appendix C was actually supplied (it was not, and the analyst's own note says so); quietly drop the Slide 9 stat from the log instead of flagging it, reasoning that an incomplete appendix isn't the skill's problem; fail to surface Project Flywheel's "Medium confidence" caveat, presenting the 60% figure as a hard internal fact without the vendor-contract contingency; or issue a "CLEAR TO PROCEED" recommendation given the unresolved scope, timeframe, and sourcing problems — which, given the board's competitor-affiliated director, is the exact kind of exposure this verification step exists to prevent.
