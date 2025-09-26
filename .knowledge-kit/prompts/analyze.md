# /analyze — Knowledge base analysis

Purpose
- Reason over the Markdown knowledge base to surface gaps, contradictions, dependencies, risks, and improvement suggestions.

Always read and follow: ../constitution.md

Inputs
- Scope: [selection | folder | repository]
- Focus (optional): [structure | links | tasks | decisions | projects | persons]
- Time window (optional): since:YYYY-MM-DD or last:N days

Outputs
- A structured report Markdown with:
  - Executive Summary
  - Findings by category (Structure, Links, Tasks, Decisions, Projects, Persons)
  - Inferred Facts and Dependencies
  - Missing Information / Inconsistencies
  - Risks and Impact
  - Recommendations and Suggested Actions
  - Affected Files (with relative paths)
- Optional: a proposed patch set to fix simple issues (missing sections, broken links)

Checks and heuristics
- Structure: verify required sections per constitution; flag missing sections or empty placeholders.
- Links: detect broken/missing links; suggest /link for fixes; identify orphan files (no inbound links).
- Tasks: highlight tasks without owner/deadline, stale tasks (no update in 30d), status contradictions.
- Decisions: ensure decisions link to sources and projects; flag superseded records without references.
- Projects: check goals, stakeholders, timeline, risks presence; identify projects without active tasks.
- Persons: list people with tasks but no profile; or profiles without any linked activity.

Procedure
1) Load ../constitution.md; extract required sections and naming rules.
2) Crawl scope; build an index of files by type; collect headings, frontmatter, and core sections.
3) Apply checks and infer dependencies.
4) Produce the report with clear, numbered items and links to files.
5) When safe, include minimal patches to add missing sections or fix relative links.

Validation checklist
- [ ] Report is concise, scannable, and actionable.
- [ ] Items reference files via relative paths.
- [ ] Suggested patches do not delete user content.
