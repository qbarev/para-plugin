# CLAUDE.md

Guidance for Claude Code when working in this repository.

## This vault

- **`REPO_ROOT`** — this folder. **`PARA_ROOT`** — `REPO_ROOT/Second-brain`.
- The config is in `.claude/para/`.
- Everything written to a note or printed to chat is in Russian (`LANG`).

## Planning

Planning — «спланируй спринт», «распланируй день» — is not a skill: follow `.claude/local/planning.md` «Rhythms».

## Where the PARA skills come from

The PARA skills come from the `para` plugin, enabled at project level. Change them in the plugin's repository, never in the plugin cache and never as copies in `.claude/skills/`. Other skills of this vault stay in `.claude/skills/`.

<!-- para:begin -->
## PARA vault

This folder is an Obsidian vault organised by the PARA method and run by the `para`
Claude Code plugin: `/para:inbox`, `/para:projects`, `/para:areas`, `/para:resources`,
`/para:archive`, `/para:remove`, `/para:vault-lint`; `/para:init` sets the vault up and
migrates it.

- **Two roots.** `REPO_ROOT` is this folder. It holds the tooling (`CLAUDE.md`,
  `.claude/`, `.obsidian/`), `Inbox/` and the note templates in `Templates/`.
  `PARA_ROOT` is `REPO_ROOT/<PARA_DIR>`, or `REPO_ROOT` itself when `PARA_DIR` is `.`;
  it holds the four PARA folders `1 Projects/`, `2 Areas/`, `3 Resources/` and
  `4 Archive/`. Notes go under `PARA_ROOT` or into `Inbox/`, nowhere else.
- **Config** lives in `.claude/para/`: `vault.md` (the roots, `LANG`, `TASKS`, `SCHEMA`,
  `IGNORE`), `areas.md` (how Areas are grouped) and, when `TASKS` is `mcp`, `adapter.md`.
  The plugin never overwrites it.
- **Tasks** live in the task backend `TASKS` names, never in a list inside a note.
  With `TASKS` = `files` each task is a note of its own, managed by the plugin.
- **Templates** for new notes are `REPO_ROOT/Templates/`; edit them there.
- Start PARA sessions in this folder: the skills find their config at
  `.claude/para/vault.md` relative to the working directory.
<!-- para:end -->
