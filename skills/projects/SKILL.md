---
name: projects
description: Work with Projects in the Obsidian PARA vault — list the active projects, create a project folder with its overview note, or summarize what a project is about and what its notes say. Use when the user says "list projects", "show projects", "what am I working on", "create a project", "new project", "project overview", "project summary", "какие проекты", "список проектов", "покажи проекты", "что у меня в работе", "заведи проект", "новый проект", "саммари по проекту", "обзор проекта", "что по проекту".
argument-hint: list | create <description> | overview <project>
---

# Projects

Projects are efforts with a **defined goal and an end** — unlike Areas, which are
ongoing. A project is a **folder** in the vault: its overview note says what the project
is for, and `Notes/`, `Resources/`, `Results/` and `Tasks/` hold what is known and made
along the way. The plugin keeps the knowledge of a project; it does not track the work.

## Base layer

Read before acting, each as `../../para/<file>.md` relative to this skill's base directory — these hold the shared rules, do not restate them from memory:

- `../../para/paths.md` — always, including «Language»: the strings below come from `lang/<LANG>.md`
- `../../para/find-target.md` — for `overview`
- `../../para/note-format.md` — for `create`
- `.claude/para/areas.md` (vault config, under `REPO_ROOT`) — for `create`: the `GROUPS` that `area` takes
- `../../para/project-id.md` — for `create`
- `../../para/thresholds.md` — for `list` and `overview`: project order, output size
- `../../para/confirm.md` — `create` writes (Tier 1); `list` and `overview` write nothing
- `../../para/move.md` — for `create`, before writing a folder that may collide

## Subcommands

The first word of `$ARGUMENTS` picks the subcommand: `list`, `create`, `overview`. If it
is none of those, work out which is meant from the phrasing and say which you picked.
Empty `$ARGUMENTS` → run `list`, then ask what to do.

A field an overview carries beyond the Project row of `note-format.md` is the user's own
(`note-format.md` «Frontmatter schema»): never rewritten, never reported.

---

### `create <description>` — start a project

Input: what the project is, its goal, its deadline. Empty → ask what the project is and
its goal.

1. **Read `TEMPLATES_DIR/Project.md`** from disk, verbatim.

2. **Derive a title** per `note-format.md`. It is used three ways: as `title` and the H1
   **without** the id prefix, and — **with** the prefix — as the folder name and the
   overview filename.

3. **Issue the id** per `project-id.md`.

4. **Create the folder structure** under `PROJECTS_DIR`:

   ```
   PROJ-xxxx <title>/
   ├── PROJ-xxxx <title>.md      ← overview, from TEMPLATES_DIR/Project.md
   ├── Notes/
   ├── Resources/
   └── Results/
   ```

   All three subfolders, even empty. `Tasks/` is not made up front: it appears with the
   first task note written into it (`paths.md` «Map»).

5. **Fill the frontmatter** per the Project row in `note-format.md`. `created` is today.
   `deadline` only if the description gives one. `area` from `GROUPS` in `areas.md` when
   the description makes it clear; blank otherwise.

6. **Fill the body:**
   - the `project.goal` section — what the world looks like when the project is done.
     **Required.** If it is not clear from the input, ask (`confirm.md`, Tier 1.5).
   - the `common.links` section — wikilinks to clearly related notes, otherwise the
     template's `-`.

7. **Report** the folder path, id, title, area, deadline and goal.

If the input describes an ongoing responsibility with no end, this is not a project —
say so and offer `/areas create` instead. If it is an idea the user has not decided to
take on, say that it is not a project yet and offer to capture it with `/inbox add`.

---

### `overview <project>` — what the project is about

**Read-only.** Writes nothing. If the summary surfaces something worth fixing, say so and
let the user decide.

1. **Find the project** per `find-target.md`, operation "Report on". With no argument,
   list the projects and ask.

2. **Read the overview note**: frontmatter (`area`, `deadline`), the sections
   `project.goal` and `common.links`, and any other section the user wrote. A blank
   field is reported as blank, never filled in from inference.

3. **Read `Notes/`** (and `Results/` and `Tasks/`, if they hold anything) in full, up to
   the cap in `thresholds.md` — this is where decisions and what was learned live.

4. **Check the links** in the `common.links` section: a wikilink with no note of that
   name anywhere in `REPO_ROOT` (links resolve by basename, `move.md`) is named under
   the `overview.signals` heading. Nothing else is a signal.

5. **Render to chat, in `LANG`.** The labels are `lang/<LANG>.md` strings, named in the
   template below by key in braces; shown here with the English strings:

   ```
   ## PROJ-0001 · Project A

   **{overview.area}** Area A · **{overview.deadline}** 2026-10-31

   ### {overview.essence}
   <The goal, 1–2 sentences.>

   ### {overview.digest}
   - <A key decision or conclusion from Notes/ — in your own words.>

   ### {common.links}
   - [[Note A]]

   ### {overview.signals}
   - [[Note B]] — no such note
   ```

   The braces are keys, not literal text: print the string each key stands for. Dates
   are the `common.date` format. Drop any section or field that would be empty. An empty
   `Results/` is a normal state.

---

### `list` — the projects

**Read-only.** One line per project — the index, not a summary: never opens `Notes/`.

1. **Enumerate** the folders directly under `PROJECTS_DIR`. Archived projects are not
   listed — that is `/archive list`.

2. **Read the overview frontmatter**: `id`, `title`, `area`, `deadline`. A folder with no
   frontmatter is pre-convention — print it by folder name with the `common.no_metadata`
   string.

3. **Order** per `thresholds.md` «Project order».

4. **Render, in `LANG`**, with the `list.*` strings (header `list.header`, deadline
   `list.until` with the date in `common.date`); shown here with the English strings:

   ```
   **Projects (3)**
   1. PROJ-0008 Project A — Area A · until 2026-10-31
   2. PROJ-0020 Project B — until 2027-02-28
   3. PROJ-0027 Project D — Area B
   ```

   Drop any blank field rather than printing a placeholder. An empty `PROJECTS_DIR` is a
   valid answer: say it plainly.

## Archived and pre-convention projects

Projects in `ARCHIVE_DIR` may predate the conventions: no frontmatter, no `PROJ-xxxx`
prefix, no subfolders. Read the `project.goal` section from the note and state plainly
that it is archived and in the old format.

## Notes

- A summary reports what the notes say; it does not judge the user or the pace of the
  work.
- Everything in `LANG`.
