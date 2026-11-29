# The CLAUDE.md block

What `/para:init` writes into the vault's `CLAUDE.md`: the lines from
`<!-- para:begin -->` to `<!-- para:end -->` below, both markers included, copied
verbatim. It is in English whatever `LANG` is, like the rest of the plugin's own text.

The block carries no values: they live in `vault.md`, so changing the config never makes
the block stale. Everything outside the markers belongs to the vault and is never
touched. `init` owns how the block is inserted and compared.

<!-- para:begin -->
## PARA vault

This folder is an Obsidian vault organised by Tiago Forte's PARA method,
run by the `para` Claude Code plugin: `/para:inbox`, `/para:projects`, `/para:areas`,
`/para:resources`, `/para:archive`, `/para:remove`, `/para:vault-lint`; `/para:init`
sets the vault up and migrates it.

- **Two roots.** `REPO_ROOT` is this folder. It holds the tooling (`CLAUDE.md`,
  `.claude/`, `.obsidian/`), `Inbox/` and the note templates in `Templates/`.
  `PARA_ROOT` is `REPO_ROOT/<PARA_DIR>`, or `REPO_ROOT` itself when `PARA_DIR` is `.`;
  it holds the four PARA folders `1 Projects/`, `2 Areas/`, `3 Resources/` and
  `4 Archive/`. Notes go under `PARA_ROOT` or into `Inbox/`, nowhere else.
- **Projects.** A project folder holds its overview (context, goal, expected result) and
  `Research/`, `Plan/` (one note per plan version), `Tasks/` (one note per task),
  `Journal/` (check-ins against the plan), `Notes/`, `Resources/`, `Results/`, and
  `Retro/` (the closing retro) at the end.
- **Inbox.** `Inbox/` holds captures, one note each, until `/para:inbox process` moves
  each into a project, an area, a resource or the archive.
- **Config** lives in `.claude/para/`: `vault.md` (the roots, `LANG`, `SCHEMA`,
  `IGNORE`) and `areas.md` (how Areas are grouped). The plugin never overwrites it.
- **Templates** for new notes are `REPO_ROOT/Templates/`; edit them there.
- Start PARA sessions in this folder: the skills find their config at
  `.claude/para/vault.md` relative to the working directory.
<!-- para:end -->
