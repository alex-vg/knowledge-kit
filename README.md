# Knowledge Kit – Project Specification
## Overview

Knowledge Kit is an adaptation of GitHub’s Spec Kit concept, but for knowledge work instead of software development.
It provides a structured workflow and a set of prompt-templates that integrate with AI assistants (e.g., Copilot Chat, GPT, Claude, Cursor).

## The purpose:
Capture, structure, and reason over company knowledge stored in Markdown files.

Automate common tasks of knowledge workers: meeting notes, task extraction, linking knowledge, building profiles, analyzing context/facts.

Enable AI to act as a controlled assistant by following rules from a central constitution.md.

## Constitution
Knowledge Kit uses a constitution.md file that defines:
Formatting rules for notes, tasks, profiles, and knowledge links.

Required sections for documents (e.g., meetings must include agenda, participants, decisions, tasks).

Tone/style (neutral, concise, consistent).

General principles (clarity > fluff, all items linkable, always create Markdown).

The constitution is injected into every AI prompt.

