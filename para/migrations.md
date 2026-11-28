# Migrations

The vault schema version and what moving a vault to each version changes. `SCHEMA` in
`vault.md` is the version a vault is at; the version below is the one this plugin
expects. `paths.md` compares the two on every run; `/para:init` is the only skill that
migrates.

## Current schema

SCHEMA: 2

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
with it, as for scenarios B and C (`init` Step 4).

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
   (`init` «CLAUDE.md»), a line of its own.
5. **The vault's config names the new paths.** Every cell of `.claude/para/areas.md`
   that spells a path through a renamed folder — `PLACEMENT`, normally
   `Areas/<GROUP>/<title>.md` → `2 Areas/<GROUP>/<title>.md` — and every `IGNORE` entry in
   `vault.md` that lies under a moved or renamed folder (`<PARA_DIR>/Projects/…` →
   `<PARA_DIR>/1 Projects/…`, `<PARA_DIR>/Templates…` → `Templates…`) is a line of its
   own, old → new; the same for `adapter.md` under `TASKS = mcp`, if it names a path.
   Nothing else in the config changes. A path that a file of the vault's own names
   outside the config and the block — the local part of `CLAUDE.md`,
   `.claude/local/planning.md` — is listed under «not done» for the user to change; `init`
   does not edit it.
6. **`SCHEMA` is raised to `2`**, last, only when every line above was applied or had
   nothing to do.

What does not change: the inner folders of a project (`Notes/`, `Resources/`, `Results/`,
`Tasks/`), the project folder names `PROJ-xxxx <title>`, every note's content and name,
and the wikilinks between notes.
