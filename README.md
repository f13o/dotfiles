# Don't forget

## AI instructions

Global instructions for all harnesses live in `ai/AGENTS.md`. Edit that file to
update the shared guidelines.

Run these commands from the repository root to install the links or add a new skill.

```sh
mkdir -p ~/.agents/skills ~/.claude/skills ~/.codex
stow -d ai -t ~ claude codex
stow -d ai -t ~/.agents/skills skills
stow -d ai -t ~/.claude/skills skills
```

- Put shared skills in `ai/skills/<name>/SKILL.md`. Stow links each skill into
  `~/.agents/skills/` for Codex and `~/.claude/skills/` for Claude Code.
- Keep tool-specific files in `ai/claude/` or `ai/codex/`. Leave Codex's built-in
  skills in `~/.codex/skills/.system/`.
- `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md` resolve to `ai/AGENTS.md`.

### Jots plugin for Codex

Run from the dotfiles root with the Jots CLI installed.

```sh
mkdir -p ~/.jots/templates
stow -d config/jots -t ~/.jots/templates templates
codex plugin marketplace add ./ai
codex plugin add jots@dotfiles
```

Start a new session to use `$jots:learning` and `$jots:tasks`. Edit the workflows in
`ai/plugins/jots/skills/`. The shared `tasks-jot` shortcut points to the tasks workflow.

## Keymaps

Set Caps lock to Esc


## SSH

```sh
# this-repo/.git/config 

[remote "origin"]
	url = ssh://<ssh_host_alias>/f13o/dotfiles.git
```

```sh
# ~/.ssh/config

Host <ssh_host_alias>
    HostName github.com
    User git
    IdentityFile <path/to/ssh/private/key>
```
