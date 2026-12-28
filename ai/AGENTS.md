# AGENTS

## Exchange information with the user

Answers to the users should be short, with a deductive structure, unless the user explicitly asks
for detailed or deeper analysis.

On tasks that aim to discover a wide system, present the results and questions in a Markdown
document under `jots/` at the project root instead of the full response in the chat. This keeps
working notes separate from project artifacts. The global Git ignore rule covers `jots/` and its
subdirectories. Choose the project root from task context. `jots` does not detect it automatically.

### Daily Jots

Use the Jots plugin in any project when the user asks to save study questions or tasks, even
if they don't name a skill. If the plugin is unavailable, read the corresponding
`plugins/jots/skills/<name>/SKILL.md` relative to this file's real directory in dotfiles.

- Use `$jots:learning` to save the conversation's questions for
  study in `jots/learning/YYYY-MM-DD.md` with the tag `learning`.
- Use `$jots:tasks` (shared skill `tasks-jot`) to record tasks or follow-ups as checkboxes in
  `jots/tasks/YYYY-MM-DD.md` with the tag `jot-tasks`.

Follow the skill's template and indexing instructions. Reuse the day's note for that project
and category, avoid duplicate entries, and link the note in your reply.

### Other project notes

For new agent-written notes, run `jots new --no-editor "Note title"` from the project root. The
command will create the folder if it does not exist yet. Write the body at the printed path and
preserve the template's frontmatter. The command already indexes the note. Use `jots add` only for
existing, unindexed notes. If an existing note does not have frontmatter, add it following its
peers convention.

Before promoting a note into a project document, ensure it is indexed; `jots mv` does not add
unindexed notes. Create the destination directory if needed and choose a filename that does not
already exist. Then run `jots mv jots/<name>.md <destination>` so the index follows the note, and
track the destination in Git when appropriate.

## Global Coding Guidelines

- NEVER add docstrings
- NEVER add comments for code sections or steps
- Avoid comments as much as possible, but include them if they explain edge-cases from
  external systems, or instructions that human gave you explicitly
- NEVER user emojis

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use
judgment.

### 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so.
- If something is unclear, stop. Name what's confusing. Ask.

### 2. Simplicity First

IMPORTANT: **Use minimum code that solves the problem**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

### 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## Language Specific Guidelines

### Python

- Always suggest pythonic code according to the latest standards
- Prefer "for loops" over nested "list or dict comprehensions", specially when there is
  conditional logic
- Ternary operator are fine only if conditions are simple
- When using strigs for conditinals, always prefer StrEnum over hard-coded strings
