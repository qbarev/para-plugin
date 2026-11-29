---
name: projects
description: Work with Projects in the Obsidian PARA vault — list the active projects, create a project folder, draw up or revise its plan, add a task note, write a journal entry that checks the project against its plan, hold the closing retro, or summarize where a project stands. Use when the user says "list projects", "show projects", "what am I working on", "create a project", "new project", "make a plan", "revise the plan", "add a task", "log progress", "project check-in", "retro", "project retrospective", "project overview", "project status", "какие проекты", "список проектов", "покажи проекты", "что у меня в работе", "заведи проект", "новый проект", "составь план", "обнови план", "новая версия плана", "добавь задачу", "заведи задачу", "запиши в журнал", "сверка по проекту", "что сдвинулось", "ретро", "ретро по проекту", "подведи итоги проекта", "саммари по проекту", "обзор проекта", "что по проекту", "статус проекта", "где я по проекту".
argument-hint: list | create <description> | plan <project> | task <project> <description> | log <project> | retro <project> | overview <project>
---

# Projects

Projects are efforts with a **defined goal and an end** — unlike Areas, which are
ongoing. A project is a **folder** in the vault (`paths.md` «Map»): the overview says why
the project exists, what it must achieve and when it is done; `Research/` holds what the
plan is drawn up from; `Plan/` the plan, one note per version; `Tasks/` the pieces of
the plan; `Journal/` the check-ins against the plan; `Notes/`, `Resources/`, `Results/`
what is learned, gathered and made along the way. The chain is research → plan →
tasks, and the journal compares where the project is with the current plan; at the
end, the retro in `Retro/` looks back at the whole of it.

A task note is the task: its `status` and `due` are where it stands, and the plugin
uses no task app.

## Base layer

Read before acting, each as `../../para/<file>.md` relative to this skill's base directory — these hold the shared rules, do not restate them from memory:

- `../../para/paths.md` — always, including «Language»: the strings below come from `lang/<LANG>.md`
- `../../para/find-target.md` — for every subcommand that names a project
- `../../para/note-format.md` — for every subcommand that writes a note
- `.claude/para/areas.md` (vault config, under `REPO_ROOT`) — for `create`: the `GROUPS` that `area` takes
- `../../para/project-id.md` — for `create`
- `../../para/thresholds.md` — for `list` and `overview`: project order, output size, overdue
- `../../para/confirm.md` — writing a new note is Tier 1; changing an existing plan's
  `status`, the overview's `plan` field, a task's `status` and linking a task from the
  plan are Tier 1 (announced); `list` and `overview` write nothing
- `../../para/move.md` — for `create`, before writing a folder that may collide

## Subcommands

The first word of `$ARGUMENTS` picks the subcommand: `list`, `create`, `plan`, `task`,
`log`, `retro`, `overview`. If it is none of those, work out which is meant from the phrasing and
say which you picked. Empty `$ARGUMENTS` → run `list`, then ask what to do.

A field an overview carries beyond the Project row of `note-format.md` is the user's own
(`note-format.md` «Frontmatter schema»): never rewritten, never reported.

Every note below starts from its template (`paths.md` «Templates by destination») and
carries `project` — the quoted wikilink to the overview — and `created`, today.

---

### `create <description>` — start a project

Input: why the project exists, its goal and deadline, what done looks like. Empty → ask
what the project is and its goal.

1. **Read `TEMPLATES_DIR/Project.md`** from disk, verbatim.

2. **Derive a title** per `note-format.md`. It is used three ways: as `title` and the H1
   **without** the id prefix, and — **with** the prefix — as the folder name and the
   overview filename.

3. **Issue the id** per `project-id.md`.

4. **Create the folder structure** under `PROJECTS_DIR`: the overview and all seven
   subfolders of `paths.md` «Map», even empty.

   ```
   PROJ-xxxx <title>/
   ├── PROJ-xxxx <title>.md      ← overview, from TEMPLATES_DIR/Project.md
   ├── Research/
   │   └── <research.title>.md   ← from TEMPLATES_DIR/Research.md, status: draft
   ├── Plan/
   ├── Tasks/
   ├── Journal/
   ├── Notes/
   ├── Resources/
   └── Results/
   ```

5. **Fill the overview frontmatter** per the Project row in `note-format.md`. `created`
   is today. `deadline` only if the description gives one. `area` from `GROUPS` in
   `areas.md` when the description makes it clear; blank otherwise. `plan` blank — there
   is no plan yet.

6. **Fill the overview body.** The overview is written first, before anything is
   researched, so it stays short and simple: dates, numbers and steps that are not
   known yet are not asked for — they are found in the research and land in the plan.
   - the `project.context` section — why the project exists, in a few sentences: the
     situation and the problem;
   - the `project.goal` section — what is to be achieved, **one sentence**. **Required.**
     If it is not clear from the input, ask (`confirm.md`, Tier 1.5);
   - the `project.expected_result` section — what exists when the project is done,
     **one sentence**; it is how the user knows the project can be closed;
   - the `common.links` section — the wikilink to the research note, then wikilinks to
     clearly related notes.

   Context and expected result are written from what the user said; a section with
   nothing to go on stays empty (never invented) and the report says so.

7. **Report** the folder path, id, title, area, deadline and goal, and that the next step
   is the research, then `plan`.

If the input describes an ongoing responsibility with no end, this is not a project —
say so and offer `/areas create` instead. If it is an idea the user has not decided to
take on, say that it is not a project yet and offer to capture it with `/inbox add`.

---

### `plan <project>` — draw up a plan, or a new version of it

A version is atomic (`note-format.md`): revising a plan always means a new note.

1. **Find the project** per `find-target.md`. Read the overview, the research note and,
   when there is one, the current plan version and the journal entries written since it.
   No research note yet (a project created before schema 4, or adopted by `init`) →
   write `Research/<research.title>.md` from its template first (Tier 1, announced),
   `status: draft`, filled from what the overview and `Notes/` already say, and plan
   from it.

2. **Work out the version** `n`: one more than the highest `version` under `Plan/`, 1 if
   `Plan/` is empty.

3. **Draft the plan with the user**, in `LANG`, from the research and what the user says:
   - the `plan.changes` section — for v1 the `plan.first_version` string; otherwise what
     changed against v(n−1) and why, linking the journal entry that prompted it;
   - the `plan.milestones` section — the table: number, milestone, done-when criterion,
     due date;
   - the `plan.tasks` section — under each milestone, the tasks it breaks into, each with
     its estimate and due date; a task that already has a note is its wikilink;
   - the `plan.assumptions`, `plan.risks` and `plan.total` sections — the total is the
     sum of the estimates, the critical path and the final date.

   Each source the research draws on is a note of its own in the project's `Resources/`
   (`note-format.md`, Research), linked from the `research.sources` section; a source
   found while planning is written there first.

   A research note still in `draft` is no reason to refuse: say what is missing from it
   (an empty `research.*` section, an open question) and plan from what there is.
   Milestones, dates and estimates come from the research and the user, never invented;
   one the input does not settle is left blank and named in the report.

4. **Write** `Plan/<plan.title>.md`: `version` n, `status: current`, `supersedes` the
   wikilink to v(n−1) or blank, `based_on` the wikilink to the research note.

5. **Update the chain** (Tier 1, announced): v(n−1) gets `status: superseded` — its
   body is never touched; the overview's `plan` field gets the wikilink to vn.

6. **Bring the task notes in line with vn** (Tier 1, announced, one list): every task
   note vn lists gets `milestone` and `due` as vn gives them — the task note's `due` is
   the task's date (`note-format.md`, Task), and a new version is how it changes on
   purpose. A task note that is not `done` or `dropped` and that vn no longer lists is
   offered as `dropped`; on the user's «no» it stays as it is and the report names it.

7. **Offer the tasks:** the tasks of the plan that have no note yet, listed; on the
   user's word each is written as `task` writes it.

8. **Report** the path, the milestones with their dates, the total, and what was left
   blank.

---

### `task <project> <description>` — add a task

1. **Find the project** per `find-target.md`; read the current plan.

2. **Write** `Tasks/<title>.md` from `TEMPLATES_DIR/Task.md` — the short title of the
   task; when that basename is already taken in the vault, `<title> — <project title>`
   instead, and the report says so (`note-format.md` «Title and filename»): `milestone` — the
   milestone of the current plan the task belongs to, when the description or the plan
   settles it; `status: open`; `due`, `estimate` (hours) and `time_type` from the
   description, blank when it does not give them. The body: the `task.goal`,
   `task.result`, `task.steps` and `task.blockers` sections from the description; what
   it does not give stays empty.

3. **Link it from the plan** when the current plan lists the task by name: replace that
   name with the wikilink (Tier 1, announced). A task outside the plan is not added to
   it — the next plan version decides.

4. **Report** the path, milestone, due and estimate.

---

### `log <project>` — a journal entry

1. **Find the project** per `find-target.md`. Read the overview, the current plan, every
   task note, and the previous journal entry. No current plan → say the
   `overview.no_plan` string and stop: a journal checks against a plan.

2. **Compare** what the notes say with the plan and pre-fill, as a draft for the user:
   - `journal.done` — tasks `done` that no earlier entry names in its `journal.done`
     section (a task note carries no completion date), and milestones whose tasks are
     now all done;
   - `journal.moved` — tasks whose `due` differs from the date the current plan gives
     them, milestones whose date the plan's tasks no longer meet, and what is overdue
     (`thresholds.md` «Overdue»): what, was → is;
   - `journal.blocked` — tasks with `status: blocked`, with their `task.blockers` section;
   - `journal.dropped` — tasks with `status: dropped` that no earlier entry names in its
     `journal.dropped` section;
   - `journal.next` — the open tasks of the current milestone (`note-format.md`, Plan),
     earliest `due` first.

   A task the user says is done, blocked or dropped gets that `status` in its note
   (Tier 1, announced) before the entry is written.

3. **Ask the user** for what the notes cannot know — the why behind each move, the
   blocker's way out, risks now, open questions, the `health` verdict — and take the
   answers into the draft. Ask once, all together; what the user leaves out stays empty.

4. **Write** `Journal/<journal.title>.md`: `plan` the wikilink to the current version,
   `health` as the user gave it, and the `journal.summary` section — one or two
   sentences on where the project stands against the plan, written from the sections
   above. An entry for today already there → add to it rather
   than writing a second (Tier 1.5 if that is not what the user meant).

5. **Answer `journal.replan`:** yes when a milestone date moved, a milestone was dropped,
   or the user says the plan no longer holds — and offer `plan`. Otherwise no.

6. **Report** the path and the summary.

---

### `retro <project>` — the closing retro

One retro per project, at its end (`note-format.md`, Retro). A project not yet done is
no reason to refuse: say what is still open and hold it if the user wants.

1. **Find the project** per `find-target.md` (in `PROJECTS_DIR`, or in `ARCHIVE_DIR`
   when the user names an archived one). Read the overview, every plan version, every
   journal entry, every task note, each plan version's `plan.assumptions` and
   `plan.risks` sections and the research note's `research.risks` section. A
   note already in `Retro/` → add to it rather than writing a second (Tier 1.5 if that
   is not what the user meant).

2. **Draft** from the notes, in `LANG`:
   - `retro.outcome` — the expected result, and what the notes say came of it;
   - `retro.plan_vs_actual` — a table of milestones, matched across versions **by
     name**, not by row number: date in v1, date in the current version
     (`status: current`), actual (the journal entry that first names it done, or
     blank); a milestone in only one of the two is marked added or dropped. Then the
     tasks with an `estimate` and what is known of the actual; then the plan versions,
     one line each, with the reason from its `plan.changes` section. A project with no
     plan (created before schema 4, or adopted by `init`): say so, leave `plan` blank,
     and draw the section from the journal and the task notes alone;
   - `retro.causes` — what the `journal.moved` and `journal.blocked` sections say pushed
     the dates, and which `plan.assumptions` and `plan.risks` came true, in the notes'
     words, as candidates for the user to confirm.

3. **Ask the user**, once and all together, for what the notes cannot know: what worked,
   what did not, the causes as the user sees them, the lessons, the actions, and the
   `outcome` verdict. What the user leaves out stays empty — never invented.

4. **Write** `Retro/<retro.title>.md` (the folder made if missing), `plan` the wikilink
   to the current plan version (blank without a plan), `outcome` as the user gave it.

5. **Offer the knowledge:** for each action that names an area or a resource, offer to
   write or update that note (as `/areas` and `/resources` do, on the user's word) and
   link it from `retro.actions`. An action handled here — written, or turned down — is
   not offered again by `/para:archive`.

6. **Report** the path, the outcome and the actions. If the project is still in
   `PROJECTS_DIR` and its expected result is met, say `/para:archive` is the next step —
   unless `retro` was run from `/para:archive`, which goes on by itself.

---

### `overview <project>` — where the project stands

**Read-only.** Writes nothing. If the summary surfaces something worth fixing, say so and
let the user decide.

1. **Find the project** per `find-target.md`, operation "Report on". With no argument,
   list the projects and ask.

2. **Read the overview note**: frontmatter (`area`, `deadline`, `plan`), the sections
   `project.context`, `project.goal`, `project.expected_result`, `common.links`, and any
   other section the user wrote. A blank field is reported as blank, never filled in from
   inference.

3. **Read the management notes**: the current plan (the `plan` field, else the `Plan/`
   note with `status: current`), every task note, the latest journal entry, the
   research note's `status`, and, when there is one, the retro's `outcome` for the
   `overview.retro` line.

4. **Read `Notes/`** (and `Results/`, if it holds anything) in full, up to the cap in
   `thresholds.md`.

5. **Signals**, under the `overview.signals` heading: a wikilink in the `common.links`
   section with no note of that name anywhere in `REPO_ROOT` (links resolve by basename,
   `move.md`); no research note; no current plan (the `overview.no_plan` string); more
   than one current plan. Nothing else is a signal.

6. **Render to chat, in `LANG`.** The labels are `lang/<LANG>.md` strings, named in the
   template below by key in braces; shown here with the English strings:

   ```
   ## PROJ-0001 · Project A

   **{overview.area}** Area A · **{overview.deadline}** 2026-10-31

   ### {overview.essence}
   <The goal and the expected result, one sentence each.>

   ### {overview.plan}
   [[Plan v2 — Project A]] · **{overview.milestone}** 2. Milestone B — until 2026-09-15
   **{overview.health}** at-risk · **{overview.last_log}** [[2026-09-01 — Project A]]
   **{overview.retro}** [[Retro — Project A]] · partly

   ### {overview.blocked}
   - [[Task C]] — waiting for the landlord's reply

   ### {overview.overdue}
   - [[Task D]] — due 2026-08-30

   ### {overview.digest}
   - <A key decision or conclusion from Notes/ — in your own words.>

   ### {common.links}
   - [[Note A]]

   ### {overview.signals}
   - [[Note B]] — no such note
   ```

   The braces are keys, not literal text: print the string each key stands for. Dates
   are the `common.date` format. The current milestone is as `note-format.md` (Plan)
   defines it. Drop any section or field
   that would be empty. An empty `Results/` is a normal state.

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

An active project that lacks a subfolder or a section of the current template is read as
it is: `plan`, `task` and `log` make the subfolder they write into when it is missing,
and never rewrite the overview to the new template.

## Notes

- A summary or a journal draft reports what the notes say; it does not judge the user
  or the pace of the work. «Moved» and «overdue» are facts with dates, not verdicts.
- Everything in `LANG`.
