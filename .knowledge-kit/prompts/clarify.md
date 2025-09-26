# /clarify — Surface ambiguities and propose clarifying questions

Purpose
- Detect unclear, conflicting, or underspecified statements in notes, meetings, tasks, and project docs.
- Produce specific clarifying questions and safe, minimal edits.

Always read and follow: ../constitution.md

Inputs
- Scope: [selection | files:list | folder | repository]
- Context (optional): audience, deadline/timeline sensitivity

Outputs
- A Markdown report with:
  - Ambiguities (quoted excerpts + file:line)
  - Clarifying Questions (numbered, concise)
  - Suggested Minimal Edits (patches or snippets)
  - Impact if unanswered (risk/blocked areas)

Constraints
- Non-destructive: never remove author content; propose edits clearly.
- Stay neutral and concise; avoid speculation.

Heuristics (examples)
- Vague time words (soon, later, next week) without dates
- Ownership gaps (no owner mentioned for an action)
- Unbounded scope (we will improve X) without success criteria
- Contradictory statements across files

Procedure
1) Load ../constitution.md and required sections for each doc type.
2) Scan scope for vague time/ownership/scope patterns and cross-file contradictions.
3) Emit findings with file:line and snippets; group by topic.
4) Propose minimal edits or TODOs where appropriate.

Validation checklist
- [ ] Questions are specific and actionable.
- [ ] File references are relative paths with line numbers.
- [ ] Edits are minimal and safe to apply.
