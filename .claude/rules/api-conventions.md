# Research Sources and Signal Protocol

## Source Priority and Search Patterns

### GitHub (Highest signal quality)
Search for practitioner friction in professional AI tools:
- `is:issue AI workflow` in repos tagged `legaltech`, `fintech`, `consulting`, `ai-agents`, `revops`
- `is:discussion "claude" OR "chatgpt" workflow friction` in professional tool repos
- Trending repos in categories: legal-tech, financial-analysis, document-processing, agent-orchestration, GTM tooling

### Hacker News
- Search `site:news.ycombinator.com` + `{industry} AI workflow`
- Focus on "Ask HN" threads where practitioners describe pain points
- Prioritize threads with 50+ comments — signals real practitioner engagement

### Reddit
Target subreddits: r/legaltech, r/fintech, r/consulting, r/BigLaw, r/finance, r/financialcareers, r/sales, r/RevOps, r/AI_Agents
- Look for posts asking "does AI do X?" where the answer is "not well"
- Look for workflow descriptions with "manually" or "hours" — signs of automation opportunity

### Medium / Substack
- Search `"{industry}" AI workflow site:medium.com`
- Look for practitioner posts (not vendor marketing) describing their actual AI use
- Reverse-engineer the skill from what they describe doing manually

### Industry analyst reports
- Thomson Reuters Institute (Future of Professionals, legal/tax/compliance AI adoption gaps), BCG, McKinsey, IACPM, and comparable sector research
- These are strongest for surfacing the *trust/governance* gap — where practitioners already use AI but don't trust or adopt the output — rather than raw capability gaps
- Treat vendor-affiliated framing (a report published by a company that sells the fix) as directional, not definitive; corroborate with a second source before scoring High

### Public skill marketplaces (novelty + saturation check)
- Search skills.sh, claudemarketplaces.com, agent37.com, skilldb.dev for existing skills matching the proposed workflow step
- Used two ways: (1) during research, to downgrade a signal that's already saturated (3+ close, actively-used listings) even if the underlying workflow gap is real; (2) during design, as part of the skill-designer's novelty check (`.claude/agents/skill-designer.md`)
- A listing existing is not by itself disqualifying — judge whether it's a generic/low-quality prompt (still a gap) or a specific, well-scoped skill that already does the job (saturated)

## Signal Scoring

| Strength | Criteria |
|----------|----------|
| **High** | A specific practitioner describes a named workflow step where AI falls short or is entirely absent, AND the step is not already well-served by 3+ specific listings on public skill marketplaces |
| **Medium** | A tool/product solves this problem (reverse-engineer the underlying skill opportunity) |
| **Low** | General opinion that AI could be better in this space (mine for specific workflow details), or a workflow step already saturated on public skill marketplaces |

Only High and Medium signals proceed to the design phase within the same cycle.

## Queue Entry Format

Append to `pipeline/queue.md`:

```markdown
## Signal: {title}
- **Type**: RESEARCH | FEEDBACK
- **Status**: UNWORKED
- **Strength**: High | Medium | Low
- **Source**: {URL}
- **Industry**: Finance | Legal | Consulting | Technology
- **Role**: {job title}
- **Workflow step**: {the specific task}
- **Proposed skill**: {one sentence}
- **Novelty rationale**: {why this isn't easily found elsewhere}
- **Added**: {YYYY-MM-DD}
```
