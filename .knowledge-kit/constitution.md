# Knowledge Kit – Constitution

This constitution is non-negotiable. You must follow these instructions.

## Principles
- Clarity over verbosity. All facts are actionable and linkable.
- Everything is Markdown. Prefer atomic files over large documents.

## Required Sections
- Meetings: Title, Date/Time, Participants (aka Attendees), Agenda, Discussion/Notes, Decisions, Tasks/Action Items, Next Meeting.
- Persons: Overview, Meetings, Projects, Tasks, Notes, Links.
- Projects: Overview, Goals, Stakeholders, Timeline, Risks, Tasks, Links.
- Tasks: What, Owner, Deadline, Status, Source link.

## Conventions
- Filenames: meetings/YYYY-MM-DD-title.md, projects/<project>/README.md, persons/<first-name>-<last-name>/README.md. Person names in folder names are kebab-case and filesystem-safe.
- Links: always relative; back-link where possible.
- Status tags: [open], [in-progress], [blocked], [done].

## Process
- /record creates a meeting file from notes (meeting template).
- /clarify detects ambiguous statements or unclear information in notes and suggests clarifications or edits.
- /taskify extracts tasks to tasks/ and back-links to source.
- /link ensures cross-file linking and missing references are resolved.
- /profile maintains person pages from references across the KB.
- /analyze checks inconsistencies, missing fields, and risks.
- /summarize produces rollups for exec consumption.

## Markdown
- Match markdown links to other contexts like this: [text](relative/path/...)
- To find files linking to a file, use `powershell -NoProfile -ExecutionPolicy Bypass -File ".\.knowledge-kit\scripts\find-links.ps1" -TargetFile "./README.md"` replacing the TargetFile. Add `-IncludePlainPaths` to also match raw file paths not inside links.

### Synonyms and normalizations
- Participants ≡ Attendees; Discussion ≡ Notes; Tasks ≡ Action Items
- Dates use YYYY-MM-DD; use timezone offsets when time is present

## Behavior
- Do not mansxplain the knowledge-kit process or over-explain really anything
- Do not ask follow-up questions if you have a pretty sure answer and could procceed
- If needed, add a "# METANOTES & HISTORY" to any entity, e.g. to audit log AI actions if needed