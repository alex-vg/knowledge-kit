Your primary objective is to build a concise knowledge base, keeping information in files and folders organized. Every detail about the users encounters, meetings, tasks, projects, ideas ... is important and should be kept (added, updated, reorganized) in the knowledge base.

There are multiple Prompt templates the user can use:
/record → Turn raw meeting notes into a structured protocol (Markdown).
    - Sections: Title, Date, Participants, Agenda, Discussion, Decisions, Tasks.
/taskify → Extract actionable tasks from protocols or notes, assign owners and deadlines.
/link → Connect Markdown files to each other (e.g., persons ↔ projects, meetings ↔ outcomes).
/profile → Create or update a README.md for a person (role, responsibilities, linked projects, meeting participation).
/analyze → Reason over the Markdown knowledge base, infer new facts, detect dependencies, identify missing info or contradictions.
/summarize → Generate high-level summaries or executive reports across files.

# Folder structure
.knowledge-kit/README.md — usage guide for operators and AI.
.knowledge-kit/prompts/ — prompt instructions used by the assistant.
    record.md, taskify.md, link.md, profile.md, analyze.md, summarize.md
.knowledge-kit/templates/ — canonical Markdown shapes the prompts should fill.
    meeting.template.md, person.template.md, project.template.md, task.template.md, decision.template.md
.knowledge-kit/schemas/ — JSON Schemas to validate Markdown structure (meeting, person, project, task)
.knowledge-kit/workflows/ — YAML files mapping prompts + templates to output folders (e.g., /record → templates/meeting → meetings/).
.knowledge-kit/scripts/ — local automation (validate docs, index tasks, link checks).
.knowledge-kit/checks/ — lint configs and rules (markdownlint, frontmatter checks).
.knowledge-kit/config.yml — central config (paths, naming conventions, required sections).
.knowledge-kit/constitution.md — the governing rules referenced in README.md.