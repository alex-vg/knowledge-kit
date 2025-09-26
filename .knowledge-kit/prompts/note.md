# /note — Add a fact, note, or arbitrary information to the knowledge base

Purpose
- Allow users to quickly add a fact, note, or any information to the knowledge base (KB).
- Ensure the note is stored, indexed, and sorted appropriately for later retrieval and linking.

Always read and follow: ../constitution.md

Inputs
- Content: freeform text (required)
- Optional: tags, related entities (person, project, meeting, etc.), date

Outputs
- Create or update: notes/{YYYY-MM-DD}-{short-slug}-note.md
- Ensure the note is sorted in the notes/ folder by date and slug
- Optionally, link to related entities if provided

Constraints
- Use relative links only; do not delete or overwrite author content
- Keep one note per file; single-responsibility
- Neutral, concise tone; preserve factual accuracy
- Detect if the provided string is a note, or is a fact or anything that belongs to another entity-type. Also check if entity exists and can be altered.

Note template
- Title, Date, Tags, Related Entities
- Sections: Content, Links, Backlinks

Slug rules
- short-slug = lowercased, ASCII, spaces→hyphens, strip punctuation. Example: "Quick Fact!" → "quick-fact"

Procedure
1) Load ../constitution.md and, if present, templates/note.template.md
2) Parse content and optional metadata (tags, related entities, date)
3) Create a note file in notes/ with frontmatter/headers per template
4) Insert forward links to related entities under "## Links" (if any); add backlinks in those entities to this note
5) Ensure notes/ is sorted by date and slug
6) Return a patch set describing created files and in-source edits

Validation checklist
- [ ] Each note has Title and Date
- [ ] Links and Backlinks are present and correct when related entities are provided
- [ ] File is placed and sorted correctly in notes/
