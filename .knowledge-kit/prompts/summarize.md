# /summarize — Executive summaries and rollups

Purpose
- Generate high-level summaries across files for different audiences (exec, PM, team), time windows, and scopes.

Always read and follow: ../constitution.md

Inputs
- Scope: [selection | folders:list | repository]
- Timeframe: since:YYYY-MM-DD or last:N days (default: last:30)
- Audience: [exec | pm | team] (default: pm)
- Emphasis (optional): [decisions | tasks | risks | progress]

Outputs
- A Markdown report with sections:
  - Executive Summary (5–8 bullet points)
  - Highlights (wins, milestones)
  - Key Decisions (with links)
  - Task Status Rollup (new, in-progress, blocked, done) with counts and notable items
  - Risks and Blockers
  - Upcoming / Next 2 Weeks
  - Appendix: Sources (relative links)

Constraints
- Neutral, concise, consistent tone (see constitution).
- Use relative links; prefer dates and short titles in bullets.
- Include simple counts where helpful; avoid fabricating precision.

Procedure
1) Load ../constitution.md; extract naming/date conventions.
2) Gather source files within scope/timeframe; prefer meetings, tasks, decisions, and project updates.
3) Build rollups: decisions made, tasks by status/owner, risks noted, milestones hit.
4) Draft the report; keep each section brief and link to source files.
5) Return the final Markdown content.

Validation checklist
- [ ] Every claim links to a source or states uncertainty.
- [ ] Counts are consistent with listed sources.
- [ ] Section order and naming match Outputs.
