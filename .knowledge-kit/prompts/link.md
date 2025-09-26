# /link — Knowledge linking and backlinking

Purpose
- Connect related Markdown entities (persons, projects, meetings, tasks, decisions) with relative links and maintain a consistent backlink graph.
- Normalize "Links" and "Backlinks" sections while preserving existing content.

Always read and follow: ../constitution.md

Inputs
- Scope: one of [selection | files:list | folder | repository].
- Entities: person, project, meeting, task, decision.
- Optional hints: explicit pairs to link, canonical slugs for persons/projects.

Outputs
- Preferred: a patch showing exact inserts/edits for each file.
- Acceptable: full updated file contents (clearly labeled with file paths).

Constraints
- Use relative links only. Do not create dead links.
- Never remove author content; append or merge. Preserve formatting and frontmatter.
- Avoid duplicate links; deduplicate by target path + label.
- If a section is missing, create it using concise headings: "## Links" and "## Backlinks".
- Respect required sections and tone from the constitution.

Linking rules (heuristics)
- Persons ↔ Meetings: If a person appears under Participants/Attendees, link person <-> meeting.
- Persons ↔ Projects: If a person is listed as Owner/Stakeholder, link both ways.
- Projects ↔ Meetings: If a meeting agenda/notes mentions the project (by slug or title), link both ways.
- Tasks ↔ Source: Tasks inherit a "Source" link to their originating meeting/protocol; add a backlink from the source.
- Decisions ↔ Source: Decision records link to the meeting/project; add back-link(s).

Section shapes
- Insert or update these sections if present/missing:
  - In content files: "## Links" as a bullet list of [Label](relative/path.md)
  - In target files: "## Backlinks" as a bullet list of [Label](relative/path.md) — one entry per incoming link

Procedure
1) Load ../constitution.md and extract naming/linking conventions.
2) Discover candidates by scanning titles, frontmatter, and canonical sections (Participants, Owner, Stakeholders, Agenda, Decisions, Tasks).
3) Resolve paths and slugs. Prefer existing folders (persons/, projects/, meetings/, tasks/, decisions/) when present; otherwise, leave links relative to known location.
4) Compute insert positions:
   - Links: after main content, before trailing sections, or create a new "## Links" near the end.
   - Backlinks: create or update a "## Backlinks" at the end.
5) Apply edits:
   - Append new bullet items; keep list sorted A→Z per label.
   - Do not change unrelated text.
6) Output: return a single, ready-to-apply patch or clearly separated per-file updates.

Validation checklist
- [ ] All links are relative and resolve to existing files.
- [ ] No duplicate bullets within a section.
- [ ] Backlinks mirror forward links.
- [ ] Required sections remain intact.
- [ ] Tone is neutral, concise, and consistent.
