---
name: learning-jot
description: Record the substantive questions from the current LLM conversation in a dated learning jot when the user asks to save a session for study.
---

# Learning jot

Create or update `<project-root>/jots/learning/YYYY-MM-DD.md`, using the session's local date. Choose the project root from the current work context; do not assume a particular repository. Create `jots/learning/` if needed.

Read the visible conversation and capture every substantive user question in order. Preserve the user's wording when useful, but merge immediate typo corrections and repeated versions of the same question. Include brief topic labels and references already found in the conversation when useful for later study. Do not invent answers, sources, or inaccessible earlier turns. If the session is incomplete in context, state that scope in the jot.

If the dated note is missing, run `jots new --no-editor -t learning -d jots/learning YYYY-MM-DD` from the project root using the session date. Write the body at the printed path. Preserve the frontmatter from `~/.jots/templates/learning.md`, which sets `tags: learning`. The command indexes the note automatically.

If the note already exists, update it in place and use `jots add` only if it is unindexed. Preserve existing content and tags. Add `learning` to the comma-separated `tags` field only if missing, including when `jots` falls back to the default template.

Append the current session's questions without duplicates. A short session heading can distinguish separate conversations on one day.

If `jots` is unavailable or indexing is blocked, keep the note and report the indexing limitation. Link the finished note in the reply.
