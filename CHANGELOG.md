# Changelog

What changed, newest first. Before `0.1.0` this tooling was a vault template whose skills
lived inside the vault (`.claude/skills/`, `.claude/para/`); from `0.1.0` it is the
Claude Code plugin `para`. Each entry says what a vault has to do about it.

## 0.5.1 — vault-lint checks field values

Nothing to do in a vault.

- **`/para:vault-lint`** reports project management fields outside their allowed set
  (`status`, `health`, `outcome`, `version`, `estimate`, by the note's type; blank is
  never a finding) and matches a plan's `supersedes` against the previous version's file
  basename, not its `title`.
- `estimate` is written with a dot (`1.5`).

## 0.5.0 — vault schema 5: the closing retro

A project ends with a retro. **Breaking:** a vault at schema 4 must be migrated.

- **`/para:projects retro`** writes `Retro/<retro.title>.md`, one per project: the
  outcome against the expected result, plan versus actual (milestone dates in v1, the
  last version and in fact; estimates; why each plan version came), what worked, what
  did not, causes, lessons, actions. What the notes cannot know is asked once; actions
  that name an area or a resource are offered as notes there.
- **`/para:archive`** offers the retro before archiving a project that has none, and
  draws the knowledge to keep from its actions. It never waits on it.
- **`overview`** shows the retro's outcome when there is one; `vault-lint` treats
  `Retro/` as optional.
- **`/para:init`** migrates a schema-4 vault (`para/migrations.md` «5»): the `Retro.md`
  template and the `CLAUDE.md` block; no note or folder changes.

## 0.4.0 — vault schema 4: steerable projects

Projects get what is needed to steer them: a research note to plan from, a versioned plan
with milestones, a note per task, and a journal of check-ins against the
plan. This walks back part of 0.3.0: the plugin tracks a project's work again, but only
inside the project's folder. **Breaking:** a vault at schema 3 must be migrated.

- **Project folder**: the overview plus `Research/`, `Plan/`, `Tasks/`, `Journal/`,
  `Notes/`, `Resources/`, `Results/`, all made by `create` (`para/paths.md` «Map»).
- **Overview**: the first note of a project, kept simple — a short `project.context`,
  the `project.goal` and the `project.expected_result` in one sentence each, and links;
  the new `plan` field links the current plan version. Dates and steps come later, from
  the research.
- **Sources** are notes of their own in the project's `Resources/` (from `Resource.md`),
  linked from the research note.
- **New templates** `Research.md`, `Plan.md`, `Journal.md`; `Task.md` gains `milestone`,
  `due`, `estimate`, `time_type` and body sections (goal, result, steps,
  blockers, notes). The note types and their values are in `para/note-format.md`.
- **`/para:projects`** gains `plan` (a new atomic plan version, the chain kept through
  `supersedes` and the overview's `plan`), `task` (a task note, linked from the plan; the
  note is the task — no task app is involved) and `log` (a journal entry pre-filled
  from the task notes against the current plan). `overview` shows the current
  milestone, health, blocked and overdue tasks. `list` is unchanged.
- **`/para:vault-lint`** checks the plan chain (one current version, `supersedes`
  intact, the overview pointing at it) and all seven subfolders of an active project.
- **`/para:init`** migrates a schema-3 vault (`para/migrations.md` «4»): empty subfolders
  for active projects, the new templates, the changed ones offered line by line, the
  `CLAUDE.md` block refreshed. No note is rewritten.

## 0.3.0 — vault schema 3: knowledge only, task management leaves the plugin

The plugin keeps to what Tiago Forte's PARA is: a way to organise knowledge. Everything
that tracked execution is gone. **Breaking:** a vault at schema 2 must be migrated.

- **No task backend.** `para/tasks.md`, the adapters (`todoist`, `files`, `mcp-generic`)
  and `config.example/adapter.md` are removed, and so are the `TASKS` key of `vault.md`
  and `AREA_TASK_PROJECTS` of `areas.md`. Nothing pairs a project with a project in a task
  app: `tasks_ref`, unpaired and orphan-pair findings, and `/para:projects task` are gone.
- **The inbox is `Inbox/`**, one note per capture. `/para:inbox add` writes a note there,
  `list` reads it, and `process` **moves** each capture into a project's `Notes/` or
  `Tasks/`, a new project, an area, a resource or the archive, shaping it to the
  destination's template — or sends it to the Trash. `/para:vault-lint` no longer reports
  files in `Inbox/`.
- **Projects are notes.** The Project template keeps the goal, `deadline`, `area` and the
  links; Problem, Value, Expected result, Scope of work, the Definition of Done and the
  `short` field are dropped. `list` orders by deadline, then title; `overview` shows the
  goal, the area, the deadline, a digest of the project's notes and its links. No task
  counts, no countdowns, no staleness signals, no research task.
- **Task notes stay** as plain knowledge notes about a piece of a project's work, in the
  project's `Tasks/` folder: `Templates/Task.md` loses `due` and `duration` and gains
  `project`, and is seeded in every vault. Nothing tracks their `status`.
- **Archiving** no longer applies a Definition of Done or records an outcome: before a
  project goes to the archive, `/para:archive` offers to move the knowledge that outlives
  it into Areas or Resources. `archive list` shows no outcome. `para/dod.md` is removed.
- **`/para:areas review`** reports structure only — misplaced notes, project-like work in
  an area, empty groups, notes without frontmatter — and no longer how long an area has
  been quiet. `para/thresholds.md` keeps only scenario B's «untouched» span, the project
  order and the overview's reading cap.
- **Extra frontmatter** (`status`, `priority`, `value`, `estimate`, `tasks_ref`, `short`)
  is the user's own: no longer read as legacy, never reported.
- **Scenario C** of `/para:init` (the old embedded tooling) and its planning hand-off are
  removed, as is init's task-backend question.
- **`/para:init`** creates schema 3 in scenarios A and B and migrates a schema-2 vault
  (`para/migrations.md` «3»), and a schema-1 vault through 2 and 3 in one plan: it removes
  the `TASKS` and `AREA_TASK_PROJECTS` rows, moves `.claude/para/adapter.md` to the Trash,
  refreshes the `CLAUDE.md` block, offers the new Project and Task templates, offers —
  as its own yes/no — to strip `tasks_ref`, `todoist` and `short` from the overviews, and
  raises `SCHEMA` last. **Your tasks stay in the task app (or in the `Tasks/` notes)
  untouched;** the plugin simply stops managing them.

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
