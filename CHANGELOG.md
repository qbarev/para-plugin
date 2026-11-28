# Changelog

What changed, newest first. Before `0.1.0` this tooling was a vault template whose skills
lived inside the vault (`.claude/skills/`, `.claude/para/`); from `0.1.0` it is the
Claude Code plugin `para`. Each entry says what a vault has to do about it.

## 0.2.0 — vault schema 2: the inbox and the templates move up, the PARA folders get numbers

The layout follows Tiago Forte's original PARA more closely: the inbox is not one of the
four categories but the staging area above them, and the templates are tooling, not
PARA content.

- **`Inbox/` and `Templates/` move from `PARA_ROOT` up into `REPO_ROOT`**, names
  unchanged. `PARA_ROOT` now holds only the four categories, numbered so that Obsidian's
  file explorer keeps them in PARA order: `1 Projects/`, `2 Areas/`, `3 Resources/`,
  `4 Archive/`. The id journal is `4 Archive/.removed-ids`. The folders inside a project
  (`Notes/`, `Resources/`, `Results/`, `Tasks/`) and the project folder names
  `PROJ-xxxx <title>` do not change. With `PARA_DIR` = `.` all six folders sit side by
  side in `REPO_ROOT`.
- **`para/paths.md` names every folder once** — `INBOX_DIR`, `TEMPLATES_DIR`,
  `PROJECTS_DIR`, `AREAS_DIR`, `RESOURCES_DIR`, `ARCHIVE_DIR`, and `NOTE_ROOTS` for the
  checks that walk every note — and the skills use those names instead of spelling a
  folder out. The path-safety rule allows writes under `PARA_ROOT`, `Inbox/` (captures,
  `TASKS` = `files`) and `Templates/`; «no note in `REPO_ROOT`» becomes «no note in
  `REPO_ROOT` outside `Inbox/`, `Templates/` and `PARA_ROOT`», and `/para:vault-lint`'s
  root and extra-folder checks follow it.
- **Obsidian**: `newFileFolderPath` is `Inbox` and the templates `folder` is `Templates`,
  relative to `REPO_ROOT` whatever `PARA_DIR` is. The `CLAUDE.md` block names the new
  layout; `PLACEMENT` in `areas.md` reads `2 Areas/…`.
- **`/para:init`** creates the new layout at `SCHEMA` 2 in every scenario (A, B and C), and
  migrates a schema-1 vault (`para/migrations.md` «2»): one plan, one «yes» — renames the
  four folders, moves `Inbox/` and `Templates/` up with their contents, updates the two
  Obsidian keys, the `CLAUDE.md` block and the paths in `areas.md` and `IGNORE`, and raises
  `SCHEMA` last. Moves only: no note is edited. A target that is already there (a
  `Templates/` of your own in `REPO_ROOT`, say) holds that step and is asked about, never
  merged.
- **A vault at schema 1:** every skill but `/para:init` stops and asks for a migration. Run
  `/para:init` from the vault root, check the plan, answer «yes». Links that spell a path
  through a moved folder are listed in the plan for you to fix in Obsidian; wikilinks by
  name keep working. Paths in your own files (the local part of `CLAUDE.md`,
  `.claude/local/planning.md`) are listed, not edited.

## 0.1.0 — the tooling becomes a plugin

The skills and the base layer leave the vault and become the plugin `para`
(`/para:inbox`, `/para:projects`, `/para:areas`, `/para:resources`, `/para:archive`,
`/para:remove`, `/para:vault-lint`, and the new `/para:init`).

- **Config** moves from `.claude/para/local/` to `.claude/para/`: `vault.md` (`REPO_ROOT`,
  `PARA_DIR`, `LANG`, `TASKS`, `SCHEMA`, `IGNORE`), `areas.md`, and `adapter.md` when
  `TASKS` is `mcp`. `PARA_DIR` is configurable (`.` puts the PARA folders in
  `REPO_ROOT`). `TODOIST_AREA_PROJECTS` is renamed `AREA_TASK_PROJECTS`.
- **`/para:init`** sets a vault up and keeps it current: an empty folder (A), an existing
  Obsidian vault sorted into PARA by moves only (B), or a vault that still carries the old
  embedded tooling (C). One plan, one «yes»; a re-run fills in what is missing; `SCHEMA`
  drives migrations.
- **Task backends.** Tasks go through a backend-neutral contract (`para/tasks.md`) and an
  adapter: `todoist`, `files` (tasks as notes in the vault) or any other MCP app
  (`mcp`, an adapter generated per vault). The overview field `todoist` is renamed
  `tasks_ref`; the old key is still read and `/para:vault-lint` reports it.
- **Languages.** Skills and the base layer are English; every string that reaches a note
  or the chat comes from `lang/<LANG>.md` (`ru`, `en`). Seed templates per language in
  `templates/<LANG>/`; the vault's own `Templates/` stays the source of truth.
- **Planning leaves the plugin**: the sprint, capacity, the rhythms and the planning
  exception to the confirmation tiers. A vault that used them keeps them in a file of
  its own (`.claude/local/planning.md`; scenario C writes it). The «in the sprint» count
  becomes «scheduled»: open tasks dated today or later.
- `/para:vault-lint` names each finding (the `lint.*` strings) and leaves `IGNORE`'d paths
  out of every check except duplicate names.
- **A vault on the old template:** enable the plugin at project level and run
  `/para:init` from the vault root (scenario C). It moves the config, renames the
  overview key, writes the planning file, and moves the old skills, base layer,
  `local.example/`, `CLAUDE.md` and the template's README and CHANGELOG to the Trash.

## Template — tasks move to Todoist

Tasks leave the vault. Todoist holds every task, its duration and its date; the vault
keeps what a project means.

- New `todoist.md`: pairing a project folder with a Todoist project (`todoist:` holds the
  id), area projects for tasks outside any project, what a task is, the two-week sprint,
  plan vs fact, and the planning rhythms followed on request.
- Removed from projects: `status`, `priority`, `value`, `estimate`, the `Tasks/` folder,
  the readiness gate. Existing projects keep these as **legacy** until migrated by hand;
  `/vault-lint` lists them.
- `/review` is removed. `/projects create` creates the Todoist project with one research
  task, whose result is the overview's scope section; `/projects task` writes to Todoist.
- `/archive` archives and restores the Todoist pair.
- `/vault-lint` adds the pairing checks, the legacy-format list and sync-conflict copies.
- `local/areas.md` gains `TODOIST_AREA_PROJECTS`.

## Template — folders lose their numbers

- `0. Inbox/` … `4. Archive/` become `Projects/`, `Areas/`, `Resources/`, `Archive/`.
- The inbox moves to the Todoist inbox. `Inbox/` stays only as Obsidian's folder for
  files made by hand; `/vault-lint` reports anything in it.
- The Inbox note type and its template are gone.

## Template — readiness gate and computed priority

- A project status `Idea`, a Definition of Ready, a research task per project, a value
  section and a `value` field; `priority` computed from `value` and `estimate`. (All of
  this was removed again when tasks moved to Todoist.)

## Template v1

First release: nine skills, an eight-file base layer, six note templates, an empty PARA
structure, and `.claude/para/local/` for the vault-specific config.
