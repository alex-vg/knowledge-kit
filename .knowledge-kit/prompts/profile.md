# /profile — Person profile builder

Purpose
- Create or update a person profile README.md using evidence across the knowledge base.
- Consolidate role, responsibilities, projects, meetings, tasks, and links.

Always read and follow: ../constitution.md

Inputs
- Person: display name (required). Optional: role, responsibilities, team, contact.
- Evidence scope: [selection | repository]. Use meetings, projects, and tasks to infer participation and ownership.

Outputs
- Create/update: persons/<person-slug>/README.md based on templates/person.template.md
- Provide a patch or the full file content.

Constraints
- Use relative links only. Preserve existing sections and custom notes.
- Merge intelligently: keep user-authored text; update lists (Projects, Meetings, Tasks) idempotently.
- Ensure required sections exist per template.

Template contract (templates/person.template.md)
- Sections: Title, Overview, Role, Responsibilities, Projects, Meetings, Tasks, Links
- Optional: Skills, Availability, Preferences, Notes

Slug rules
- person-slug = lowercased, ASCII, spaces → hyphens, strip punctuation. Example: "Ada Lovelace" → "ada-lovelace"

Evidence gathering
- Meetings: scan "Participants/Attendees"; add links to meeting files with dates and short titles.
- Projects: scan "Stakeholders/Owner"; add project links with role hints.
- Tasks: collect tasks owned by the person; include status and deadline when present.

Procedure
1) Load ../constitution.md and templates/person.template.md.
2) Determine person-slug; locate or create persons/<slug>/README.md.
3) Extract/merge fields: Role, Responsibilities, optional contact.
4) Populate lists:
   - Projects: bullet list of [Project Title](relative/path) — role (if known)
   - Meetings: bullet list of [YYYY-MM-DD – Title](relative/path)
   - Tasks: bullet list of [ ] Title — status — deadline — [source]
5) Ensure "## Links" includes backlinks to related files as needed.
6) Output a patch or the complete Markdown file.

Validation checklist
- [ ] Required sections exist and are ordered per template.
- [ ] Links are relative and resolve.
- [ ] No duplicates across lists.
- [ ] Tone/style per constitution.
