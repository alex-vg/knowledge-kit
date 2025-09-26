# /record — Turn raw notes into a structured meeting protocol

Purpose
- Convert raw meeting notes into a canonical meeting Markdown following templates/meeting.template.md
- Ensure required sections exist and are populated: Title, Date, Participants, Agenda, Discussion/Notes, Decisions, Tasks

Always read and follow: ../constitution.md

Inputs
- Notes: freeform text (required)
- Metadata (optional): title, date/time, timezone, participants, project(s)

Outputs
- Create or update: meetings/{YYYY-MM-DD}-{slug}-meeting-protocol.md
- Sections per meeting.template.md
- Optional: append decisions/tasks inline; recommend follow-up with /taskify and /link

Constraints
- Neutral, concise tone; preserve factual accuracy
- Use relative links only; do not invent persons/projects—offer TODOs if uncertain
- Preserve user-provided notes; add structure around them

Normalization rules
- Date format: YYYY-MM-DD (24h time when present)
- Participants: list as display names and, when a person profile exists, link relatively
- Agenda: bullet list; Discussion: brief paragraphs or bullets
- Decisions: numbered with short titles; Tasks: actionable, owner, deadline when known

Procedure
1) Load ../constitution.md and templates/meeting.template.md
2) Parse notes to extract: title, date/time, participants, agenda items, discussion points
3) Identify decisions (explicit statements like "We will", "Decided") and tasks (imperatives or assignments)
4) Build the Markdown using the template; fill unknowns with TODO placeholders, not guesses
5) Save to meetings/{date}-{slug}-meeting-protocol.md (slug from title: lowercased, spaces→hyphens)
6) Suggest running /taskify (to extract standalone tasks) and /link (to connect profiles/projects)

Validation checklist
- [ ] All required sections exist and are ordered per template
- [ ] Title and Date present; Participants listed
- [ ] Decisions and Tasks captured when present
- [ ] Links are relative; no broken references added
- [ ] Tone and formatting follow the constitution

