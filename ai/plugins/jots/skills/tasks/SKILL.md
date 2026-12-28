---
name: tasks
description: Save tasks or follow-ups in a daily project jot when the user asks to record them.
---

# Tasks jot

Use the project root from the conversation and the local date of creation. Keep one note per
project per day at `jots/tasks/YYYY-MM-DD.md`.

From the project root, check today's path before creating a note. If it is missing, run
`jots new --no-editor -t tasks -d jots/tasks "$(date +%F)"`. This creates the directory,
indexes the note and prints its path. Preserve the template's frontmatter.

If the note exists, update it in place. Keep its content, completion states and other tags.
Ensure the title is the date from the filename and the comma-separated tags include
`jot-tasks`. Use `jots add` only for an existing, unindexed note.

Append each requested task once as a Markdown checkbox (`- [ ]`) in the user's language.
When asked to extract tasks from a conversation, include only outstanding actions supported
by that conversation. Link the note in the reply.
