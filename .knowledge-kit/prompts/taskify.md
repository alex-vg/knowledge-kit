# /taskify — Extract actionable tasks from notes or protocols

Purpose
- Identify actionable tasks in meetings/protocols/notes and materialize them as standalone task files.
- Assign owners and deadlines when explicitly present; otherwise include TODO markers without guessing.

Always read and follow: ../constitution.md

Inputs
- Scope: [selection | files:list | folder]
- Optional defaults: owner:@person, deadline:YYYY-MM-DD, priority:[low|med|high]

Outputs
- Create tasks in tasks/ as: {YYYY-MM-DD}-{short-slug}-task.md
- Update source files with links to created tasks under "## Tasks" and ensure backlinks in task files to their source

Constraints
- Use relative links only; do not delete or rewrite author content
- Keep one task per file; single-responsibility wording
- Status lifecycle: open → in-progress → blocked → done (default: open)

Task template (minimal)
- Title, Owner, Deadline, Status, Priority, Source
- Sections: What, Acceptance Criteria, Notes

Heuristics to detect tasks
- Imperatives ("Do X", "Create Y", "Update Z")
- Owner patterns ("Alice to", "@alice", "Assigned to: Bob")
- Dates as deadlines ("by 2025-10-15", "due next week" → keep as TODO if ambiguous)

Procedure
1) Load ../constitution.md and, if present, templates/task.template.md
2) Scan scope; extract candidate tasks with title-quality phrasing
3) Resolve owner → person-slug if profile exists; else keep plain text owner
4) Create task files in tasks/ with frontmatter/headers per template
5) Insert forward link in source under "## Tasks" (or create section); add backlink in task file to source
6) Return a patch set describing created files and in-source edits

Validation checklist
- [ ] Each task has Title and Source; Owner/Deadline set when explicit
- [ ] No duplicates (same title+source)
- [ ] Links are relative and resolve; backlinks exist
- [ ] Tone/style per constitution; lists remain tidy

