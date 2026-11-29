# Migrations

The vault schema version and what moving a vault to each version changes. `SCHEMA` in
`vault.md` is the version a vault is at; the version below is the one this plugin
expects. `paths.md` compares the two on every run; `/para:init` is the only skill that
migrates.

## Current schema

SCHEMA: 5

## How a migration runs

`/para:init` on a vault whose `SCHEMA` is lower than the current one. It runs every
version section below from the vault's `SCHEMA` + 1 up to the current one, in order, as
**one plan** (`init`'s plan → one «yes» → apply, the same order as a first run):

- A step that changes a file the vault owns lists that file and the change as its own
  plan line. Nothing is written before the «yes».
- **A step that moves or renames a folder** is a plain `mv` of the whole folder (`move.md`),
  never a copy and never a merge. It runs only while its source exists and its target
  does not; a target that is already there **holds that step**: the plan says which
  path is in the way (the `init.migrate.held` string), the step is not applied, and the
  user is asked what to do with it — `init` never pours one folder into another and never
  renames the user's folder to make room. An empty target folder is not in the way:
  `rmdir` it first.
- **The moves come first** in `init`'s Step 5, before Step 5.1, and «Re-run and migration»
  step 3 checks the other pieces against the layout as the moves leave it: a folder a
  move brings into place is not «missing», and `init` never creates an empty folder at a
  path a move is about to fill.
- **A move never edits a note.** Wikilinks resolve by basename, so a moved note's links
  keep working; a link that spells a path through a moved folder may not, and the plan
  lists every such link as `init`'s scenario B does (`init.b.links`, the survey's link
  command), without changing it.
- **A step that changes a template** compares the plugin's new seed
  (`templates/<LANG>/`) with the vault's `TEMPLATES_DIR` file — which is the source of
  truth and may carry the user's edits — and shows the diff in the plan. The vault's
  file is replaced only on a «yes» to that line; a «no» keeps it, and the report says
  so. A template is never replaced silently, and never because a «yes» was given in
  advance.
- **A run that spans several versions** shows one line per file, against the state the
  last version leaves: a template is compared once, with the current seed, and its line
  sits in the last section that changes it; the `CLAUDE.md` block is refreshed once. A
  line an earlier section would show and a later one undoes or restates is not shown —
  each section names those cases.
- `SCHEMA` in `vault.md` is raised to the new version **last**, after every other step
  has been applied, so an interrupted migration runs again from the start. A step that
  was held or failed keeps `SCHEMA` where it was: the skills go on stopping with
  `common.schema_behind`, and the next run of `init` picks the step up again. A step
  already done (its source gone, its target there) is not a plan line on that run.
- A vault whose `SCHEMA` is **higher** than the current one is not migrated: `init`
  stops as `paths.md` «Schema version» says.

## Versions

A section per version: `### <n>` and the list of what migrating to it changes. A
version with nothing to change still gets its section, saying so.

### 1

The first schema. A vault reaches it only through `/para:init` creating or adopting it;
there is nothing to migrate.

### 2

The inbox and the templates move up out of `PARA_ROOT` into `REPO_ROOT`, and the four
PARA folders take numbers. The inbox is not one of the four categories but the staging
area above them, and the templates are tooling, not PARA content; the numbers keep the
categories in PARA order in Obsidian's file explorer. `paths.md` «Map» is the new
layout. Schema 1, which this section is the only place to spell out, had everything in
`PARA_ROOT`: `Inbox/`, `Projects/`, `Areas/`, `Resources/`, `Archive/`, `Templates/`.

One plan line per step, in this order, the moves under the `init.migrate.moves` heading.
Every line changes or moves something that
exists, so the plan is Tier 2 (`confirm.md`) and `init` waits for a «yes» even with an
approval given in advance (`init` «Answers given in advance»); the snapshot is offered
with it, as for scenario B (`init` Step 4).

1. **The four PARA folders are renamed**, one line each, inside `PARA_ROOT`:
   `Projects` → `1 Projects`, `Areas` → `2 Areas`, `Resources` → `3 Resources`,
   `Archive` → `4 Archive` (the id journal `.removed-ids` goes with it). A source that
   is missing is no line: `init` creates the new folder empty, as on any run. Both
   present → held, asked about («How a migration runs»).
2. **The inbox and the templates move up**: `PARA_ROOT/Inbox` → `REPO_ROOT/Inbox` and
   `PARA_ROOT/Templates` → `REPO_ROOT/Templates`, each folder with everything in it, one
   line each. With `PARA_DIR = .` they are already there: no line. A target already in
   `REPO_ROOT` — the user's own `Templates/` from before the plugin, often listed in
   `IGNORE` — holds that step and is asked about; it is never merged with the plugin's
   templates and never renamed by `init`. The templates move as they are: a migration to
   2 changes no template's content.
3. **Obsidian**: in `.obsidian/app.json` `newFileFolderPath` `"<PARA_DIR>/Inbox"` →
   `"Inbox"`; in `.obsidian/templates.json` `folder` `"<PARA_DIR>/Templates"` →
   `"Templates"`; one line each, merged as `init` «Obsidian» says. A key holding some
   other value is the ordinary Tier 2 line of «Obsidian» (old → new). With `PARA_DIR = .`
   the values are already right: no line.
4. **The `CLAUDE.md` block** is refreshed: the block of `claude-md-block.md` changed with
   this schema, so the vault's block differs and is replaced between the markers
   (`init` «CLAUDE.md»), a line of its own. When the same run goes on to 3, the block is
   refreshed once, to the current one.
5. **The vault's config names the new paths.** Every cell of `.claude/para/areas.md`
   that spells a path through a renamed folder — `PLACEMENT`, normally
   `Areas/<GROUP>/<title>.md` → `2 Areas/<GROUP>/<title>.md` — and every `IGNORE` entry in
   `vault.md` that lies under a moved or renamed folder (`<PARA_DIR>/Projects/…` →
   `<PARA_DIR>/1 Projects/…`, `<PARA_DIR>/Templates…` → `Templates…`) is a line of its
   own, old → new. Nothing else in the config changes. A path that a file of the vault's
   own names outside the config and the block — the local part of `CLAUDE.md`, say — is
   listed under «not done» for the user to change; `init` does not edit it.
6. **`SCHEMA` is raised to `2`**, last, only when every line above was applied or had
   nothing to do.

What does not change: the inner folders of a project (`Notes/`, `Resources/`, `Results/`,
`Tasks/`), the project folder names `PROJ-xxxx <title>`, every note's content and name,
and the wikilinks between notes.

### 3

The plugin is about organising knowledge only. Task management leaves it: there is no
task backend, no pairing of a project with a project in a task app, no Definition of
Done and no tracking of activity, dates or open tasks. The inbox is `INBOX_DIR`, one note
per capture (`paths.md` «The inbox»). Schema 2, which this section is the only place to
spell out, had a `TASKS` key in `vault.md` (`todoist`, `files` or `mcp`), an adapter
file `.claude/para/adapter.md` under `mcp`, an `AREA_TASK_PROJECTS` key in `areas.md`,
and the project overview fields `tasks_ref` (the paired project's id in the task app)
and `short` (a conversational label).

One plan line per step, in this order. Lines 2–5 change files that exist, so the plan is
Tier 2 and `init` waits for a «yes» even with an approval given in advance. Nothing moves,
so no snapshot is offered unless the same run also migrates to 2.

1. **Tasks stay where they are.** The first line of this part of the plan is the
   `init.migrate.tasks_stay` string, `{where}` naming where the tasks are by the
   vault's `TASKS` value — the app (Todoist, or the app `adapter.md` names) under
   `todoist` or `mcp`, the projects' `Tasks/` folders under `files`: tasks in a task app
   stay there untouched, and the plugin no longer creates, lists, moves or closes them.
   Under `files` the task notes stay in their `Tasks/` folders as ordinary notes (those
   of an area, `AREAS_DIR/<group>/Tasks/`, are area notes now, and `/para:vault-lint`
   may name them), and a capture in `INBOX_DIR` stays a capture —
   including one the old inbox had closed (`status: done`), which `/para:inbox` now lists
   again: the line says how many there are. It changes nothing and needs no answer.
   When the same run goes on to 4, the line adds that from schema 4 a project's tasks are
   notes in its `Tasks/` folder; the tasks in the app are not brought over.
2. **The config loses the task keys**, one line each: the `TASKS` row of `vault.md`
   (old value shown), the `AREA_TASK_PROJECTS` row of `areas.md` with the sentence about
   it in that file's «Where these values are used», and, when it exists,
   `.claude/para/adapter.md` — moved to the macOS Trash (`move.md`). A key or a file
   already gone is no line. Nothing else in the config changes.
3. **The `CLAUDE.md` block** is refreshed (`init` «CLAUDE.md»), a line of its own.
4. **Templates** (when the run stops at 3; going on to 4, these are «4» line 3): the plugin's seed `Project.md` dropped `short`, `tasks_ref` and every
   section but `project.goal` and `common.links`, and the seed `Task.md` dropped `due`
   and `duration` and gained `project`. Each is compared with the vault's file and
   replaced only on a «yes» to its own line, as «How a migration runs» says; the grouping
   changes of `init` «Templates» (`area:` removed under `GROUPING = none`) are applied to
   the seed before comparing. A vault without `Task.md` gets it as any missing template.
5. **Overview fields, offered.** List every overview in `PROJECTS_DIR` and `ARCHIVE_DIR`
   whose frontmatter carries `tasks_ref`, `todoist` or `short`, and ask once, as its own
   yes/no line, with the `init.migrate.fields` string: on «yes», those lines — and only
   those — are removed from those notes; on «no», they stay, harmless, and no skill
   reads them again. The sections the new template dropped (problem, value, expected
   result, scope, Definition of Done, what changed) are the user's text where an
   overview has them, and are never touched. No overview carrying the fields → no line.
6. **`SCHEMA` is raised to `3`**, last, only when every line above was applied or had
   nothing to do. A «no» to line 4 or 5 is an answer, not a failure: `SCHEMA` is raised.

What does not change: every note's content and name (except the lines of step 5 on a
«yes»), every folder, the task notes in `Tasks/` folders, the captures in `INBOX_DIR`,
and the tasks in the task app.

### 4

Projects become steerable: a project folder gains `Research/` (one research note),
`Plan/` (one note per plan version), `Tasks/` (one note per task) and `Journal/` (one
note per check-in), beside `Notes/`, `Resources/` and `Results/` (`paths.md` «Map»). The
overview gains the `plan` field and the `project.context` and `project.expected_result`
sections; the task note gains `milestone`, `due`, `estimate`, `time_type` and its body
sections, and becomes the task itself — its `status` and `due` are where the task stands.
Schema 3, which this section is the only place to spell out, had projects with `Notes/`,
`Resources/`, `Results/` and an optional `Tasks/`, an overview with `project.goal` and
`common.links` only, and a task note with `status: open | done` and no dates.

One plan line per step, in this order. Line 1 only makes empty folders; lines 3 and 4
change files that exist, so the plan is Tier 2 and `init` waits for a «yes». Nothing
moves, so no snapshot is offered unless the same run also migrates to 2.

1. **Active projects get their subfolders.** The `init.migrate.project_layout` string,
   then one line per project in `PROJECTS_DIR` naming the subfolders it lacks. Only empty
   folders are made: no note is written and no existing note moves — a folder of the
   user's own already named `Research/` or `Plan/` stays as it is and is said in the
   report. The research note is not made here: `/para:projects plan` makes it the first
   time a project is planned. Archived projects are not touched; one restored later gets
   its subfolders from `/para:archive restore`.
2. **New templates**: `Research.md`, `Plan.md` and `Journal.md` are missing in the
   vault's `TEMPLATES_DIR` and are copied as any missing template.
3. **Changed templates**: the seed `Project.md` gained `plan` and the `project.context`
   and `project.expected_result` sections; the seed `Task.md` gained `milestone`, `due`,
   `estimate`, `time_type` and its body sections. Each is compared with the vault's file
   and replaced only on a «yes» to its own line, as «How a migration runs» says.
4. **The `CLAUDE.md` block** is refreshed (`init` «CLAUDE.md»), a line of its own (when
   the same run goes on to 5, this is «5» line 2).
5. **`SCHEMA` is raised to `4`**, last, only when every line above was applied or had
   nothing to do. A «no» to a line of 3 is an answer, not a failure: `SCHEMA` is raised.

What does not change: every note's content and name — overviews keep their sections and
are never rewritten to the new template; task notes keep their fields (`status: open`
and `done` stay valid values); the config.

### 5

A project closes with a retro: one note in the project's `Retro/`, written by
`/para:projects retro` and offered by `/para:archive` (`note-format.md`, Retro). Schema 4,
which this section is the only place to spell out, had no Retro type, no `Retro.md`
template and no `Retro/` subfolder.

One plan line per step, in this order. Line 2 changes a file that exists when the vault
has a `CLAUDE.md` — then the plan is Tier 2 and `init` waits for a «yes»; without one,
every line adds a file and the plan is applied as any additive plan. Nothing moves, so no snapshot is offered unless the
same run also migrates to 2.

1. **New template**: `Retro.md` is missing in the vault's `TEMPLATES_DIR` and is copied
   as any missing template.
2. **The `CLAUDE.md` block** is refreshed (`init` «CLAUDE.md»), a line of its own. When
   the same run comes from below 4, the block is refreshed once, to the current one.
3. **`SCHEMA` is raised to `5`**, last, only when every line above was applied or had
   nothing to do.

What does not change: every note and folder. No `Retro/` folder is made — `retro` makes
it when the project is looked back on, and `/para:vault-lint` never asks for it.
