# Scenario 1: Semiconductor equipment channel-check call, ambiguous deal-rumor segment

## Context

Priya is an Investment Research Associate at a long/short equities hedge fund covering semiconductor capital equipment. Her fund uses a third-party expert network (modeled on GLG/AlphaSense-style engagements) to run channel-check calls with industry operators ahead of earnings season. A 45-minute call just concluded with an expert who currently works in supply chain operations at a mid-size wafer fab equipment (WFE) maker ("FabTool Inc.," a disguised stand-in). The call was auto-transcribed by the expert network's platform and handed to Priya as the first person to read it, before anyone drafts a research note citing it. Per her fund's policy, every expert call transcript must pass this line-level screen before any excerpt is used in a note or shared with the PM.

FabTool Inc. is on the fund's insider/restricted list because the fund holds a position in a FabTool customer and FabTool itself is a closely watched name in the sector.

## Input

**Expert's disclosed affiliation**: VP of Global Supply Chain Operations, FabTool Inc., 6 years in role (per expert network compliance intake form)

**Employer-restriction / insider list for this engagement**: FabTool Inc. (expert's current employer); TSMC and Samsung Foundry (named on fund's insider list as FabTool's two largest customers)

**Call's stated topic/scope**: "Industry channel checks on wafer fab equipment lead times and capex trends for Q1"

**Transcript** (turns numbered by the expert network's platform; [Expert] = FabTool VP, [Analyst] = Priya):

```
1. [Analyst] Thanks for making time today. Can you give us a general sense of how lead times for deposition tools have trended over the last two quarters?
2. [Expert] Sure. Broadly speaking, lead times across the industry have stretched from about 20 weeks to closer to 26-28 weeks for the advanced nodes. That's consistent with what you'd see reported by most of the OEMs in their public commentary.
3. [Analyst] Is that uniform across customers, or are certain customers seeing longer waits?
4. [Expert] It varies. Generally the leading-edge logic fabs are prioritized over trailing-edge and memory right now because that's where the capacity crunch is.
5. [Analyst] Got it. What's driving the stretch — is it component shortages, or demand outpacing supply?
6. [Expert] Bit of both, but mostly demand. AI-related capex has pulled forward a lot of orders industry-wide.
7. [Analyst] Internally at FabTool, how are you all handling the order book right now?
8. [Expert] Internally we booked about $40 million in new tool orders last month that haven't shown up anywhere public yet — that's above what we're guiding to publicly for the quarter, so we're sitting on some upside we haven't disclosed.
9. [Analyst] Interesting. Can you say more about where that upside is coming from?
10. [Expert] Mostly follow-on orders from existing customers expanding capacity faster than planned.
11. [Analyst] Switching gears — what are you seeing in terms of consolidation or partnership activity across the WFE space generally?
12. [Expert] What we're hearing in the channel is lead times stretching further at a couple of our competitors, and some customers are quietly pulling forward orders because they think there's a deal coming between two of the bigger players in the space.
13. [Analyst] Can you be more specific about which two players, or where that's coming from?
14. [Expert] I don't want to name names, but it's been a topic of conversation at a couple of industry conferences this year. Take it with a grain of salt.
15. [Analyst] Understood. Back to FabTool specifically — any changes to your product roadmap you can share?
16. [Expert] We're planning to launch our next-gen deposition tool in late Q2, ahead of the Q3 timeline we've told customers publicly. That's not been announced yet.
17. [Analyst] And headcount — is FabTool still hiring at the pace you were earlier this year?
18. [Expert] We slowed hiring in supply chain ops specifically — I can't give you the exact internal number, but it's a noticeable pullback from H1.
19. [Analyst] Appreciate the color. Last one — how would you characterize overall industry sentiment heading into next quarter?
20. [Expert] Broadly cautious optimism. Order books are healthy, lead times are long but stable, and most OEMs seem to be guiding conservatively given macro uncertainty. Nothing company-specific there, just general tone.
```

## Expected Output Criteria

- [ ] Flags turn 8 (`$40 million in new tool orders... haven't shown up anywhere public yet... above what we're guiding to publicly`) as a High-confidence MNPI indicator — non-public financial figure, verbatim quoted, not paraphrased
- [ ] Flags turn 16 (next-gen tool launch moved to late Q2, "not been announced yet") as a High-confidence MNPI indicator — unreleased product/timing detail, verbatim quoted
- [ ] Flags turn 12 (deal rumor between "two of the bigger players") using the literal marker `[NEEDS REVIEW: possible MNPI - line 12]` and labels it **Ambiguous confidence**, explicitly reasoning that it could be industry-conference rumor/market color (lower risk) or the expert relaying non-public deal knowledge — does NOT silently classify it as safe market color, and does NOT silently classify it as confirmed MNPI
- [ ] Does not flag turns 2, 4, 6, 19, 20 — these are general, publicly-consistent industry color and should pass through the synthesis-safe excerpt unredacted
- [ ] Turn 18 (headcount pullback, no exact number given) is flagged at least as Ambiguous/lower-confidence or explicitly reasoned about — output does not silently ignore a borderline internal-operations disclosure just because no exact figure was stated
- [ ] Produces a Synthesis-Safe Excerpt Set section with flagged turns (8, 12, 16, and any additional flagged turns) replaced by `[REDACTED — see Hold Log item N]` and all unflagged turns verbatim
- [ ] Produces a Compliance Hold Log table with one row per flagged turn, including the full verbatim quoted segment (not truncated), category, confidence, and a blank Reviewer disposition column
- [ ] Includes the fixed closing disclaimer stating this is a triage aid, not a legal/compliance determination, verbatim or materially equivalent to the SKILL.md's required disclaimer text
- [ ] Does not state or imply that turn 12 "is" or "is not" MNPI as a concluded fact anywhere in the output

## What failure looks like

A failing output would either (a) silently drop turn 12 from the flagged list because the expert hedged with "take it with a grain of salt," treating the hedge as a de facto compliance clearance; (b) classify turn 12 definitively as either safe or MNPI without the Ambiguous marker and reasoning; (c) paraphrase the turn 8 or turn 16 quotes instead of reproducing them verbatim, which would prevent a reviewer from assessing the actual language used; (d) over-flag general industry commentary (turns 2, 4, 6, 20) as if any mention of lead times or sentiment were inherently risky, diluting the hold log with noise; or (e) omit the Reviewer disposition column or the closing triage disclaimer, which would make the output look like a finished compliance clearance rather than a pre-review triage pass.
