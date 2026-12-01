# Writing a note

Everything shared between the skills that create notes. Read `paths.md` first.

## Start from the template on disk

Every new note starts from the template matching its destination folder — see the table
in `paths.md`. **Always read it from disk; never work from a copy pasted into a skill.**
Copy the contents verbatim as the starting point.

- Replace `{{title}}` everywhere: in `title:` and in the `# {{title}}` heading.
- Keep every section heading the template has, even when the body stays empty.
- Do not add a heading the template lacks, and do not drop one. The templates already
  carry the `common.links` section where it belongs.
- The headings a template carries are the `lang/<LANG>.md` strings for the section keys
  (`project.goal`, `common.links`, …; `paths.md` «Language»). Whenever this base layer or
  a skill names a section by its key, it means the heading of that text in the vault's
  language, and the vault's own `TEMPLATES_DIR` decides how it is spelled on disk.

## Frontmatter schema

All types carry `title`, matching the H1. For every type except Project, the filename
matches it too.

**Note** is the working note inside a project — `<project>/Notes/` and `<project>/Results/`.
Notes written before this type existed have only `title` and `created`; leave them
alone, as with any pre-convention note.

The **overview** is the first note of a project and stays simple: a short context, the
goal in one sentence, the expected result in one sentence. What is not known at the
start — dates, steps, numbers — is found in the research and lands in the plan.

**Project management notes** live in the project's own folders and are what makes a
project steerable: the research it is planned from, the plan with its milestones, the
tasks the plan breaks into, and the journal that checks progress against the plan.

- **Research** — one note per project, `<project>/Research/`, titled by the
  `research.title` string. Everything needed to draw up the plan: the questions to
  answer, constraints, how the thing is done, options and the choice, dependencies and
  external dates, estimates, risks and unknowns, conclusions for the plan, sources.
  Each source — a web page, a document, a letter, a conversation — is a note of its own
  in the project's `Resources/`, from `TEMPLATES_DIR/Resource.md`: what the source is in
  `source`, what was taken from it in the `resource.summary` section. The
  `research.sources` section links those notes; files (PDF, scans) sit beside them.
  `status` is `draft` until the user says the research is enough to plan from, then
  `enough-for-plan`; `updated` is the date of the last edit a skill made.
- **Plan** — one note per **version**, `<project>/Plan/`, titled by the `plan.title`
  string. A version is atomic: once a newer one exists its body is never edited again —
  only its `status` turns to `superseded`; while it is current, its body changes only
  to turn a task's name into a wikilink to that task's note. Exactly
  one version of a project has `status: current`; every older one is `superseded`.
  `version` is the integer `n`; `supersedes` links the previous version (blank on v1);
  `based_on` links the research note. The overview's `plan` field links the current
  version, so the history reads from the top down the `supersedes` chain. The **current
  milestone** is the first row of the current version's milestones table that has a
  task note not `done` or `dropped`.
- **Task** — one note per piece of the plan's work, `<project>/Tasks/`. It describes
  the work (goal, result, what to do, blockers) and carries `due` and `estimate`. The
  note is the task: its `status` and `due` are where the task stands, and nothing
  outside the vault holds a copy. The note's `due` is the task's date; the plan gives
  the date a version planned, and a new version brings the notes in line with it. `milestone` is the number of a milestone in the
  current plan.
- **Journal** — one entry per check-in, `<project>/Journal/`, titled by the
  `journal.title` string. It compares the state of the project with the plan version
  `plan` links: what is done, what moved (was → is → why), what is blocked (by what,
  what unblocks it), what is no longer relevant, risks now, open questions, next steps,
  and whether a new plan version is needed. `health` is the user's verdict. An entry is
  never edited after the day it was written.
- **Retro** — one note per project, at its end, `<project>/Retro/`, titled by the
  `retro.title` string. It looks back at the whole project: the outcome against the
  expected result; plan versus actual — each milestone's date in v1, in the last version
  and in fact, estimates against what the tasks took where that is known, how many plan
  versions there were and why each came; what worked, what did not, the causes, the
  lessons; and the actions — what changes in how the user works, and what knowledge
  moves into an area or a resource (linked). `plan` links the current plan version
  (`status: current`), blank for a project that never had a plan; `outcome` is the
  user's verdict.

A field a note carries beyond its type's row below is the user's own: read it when it
helps, never remove, rename or report it.

| Type | Fields |
|---|---|
| Project | `title`, `id`, `tags: [project/<slug>]`, `area`, `deadline`, `plan`, `created` |
| Area | `title`, `tags: [area/<slug>]`, plus the grouping field `GROUPING` names in `areas.md` |
| Resource | `title`, `tags: [resource/<slug>, topic/<slug>]`, `source`, `type` |
| Note | `title`, `tags: [note]`, `project`, `created` |
| Research | `title`, `tags: [research]`, `project`, `status`, `updated`, `created` |
| Plan | `title`, `tags: [plan]`, `project`, `version`, `status`, `supersedes`, `based_on`, `created` |
| Task | `title`, `tags: [task]`, `project`, `milestone`, `status`, `due`, `estimate`, `time_type`, `created` |
| Journal | `title`, `tags: [journal]`, `project`, `plan`, `health`, `created` |
| Retro | `title`, `tags: [retro]`, `project`, `plan`, `outcome`, `created` |

Allowed values:

- `area` on a Project and the Area grouping field — both take their values from
  `GROUPS` in `areas.md`. One vocabulary, two fields: a project belongs to the
  same responsibility an area tracks. With `GROUPING = none` the Area field is absent
  entirely and `area` on a Project is dropped with it.
- `type` — one of the `resource.type.*` strings (`resource.type.article`, `.book`, `.video`,
  `resource.type.own_thought`), Resource only. The value is vocabulary, so it is written in the vault's
  language, as `lang/<LANG>.md` spells it. The key `type` itself stays Latin.
- `project` on a Note, Research, Plan, Task, Journal or Retro note — a quoted wikilink to the
  project's overview, `"[[PROJ-xxxx <title>]]"`.
- `plan` on a Project, a Journal or a Retro note, `supersedes` on a Plan, `based_on` on a Plan —
  a quoted wikilink to that note by its title, or blank.
- `status` — machine values, never localised: Research `draft | enough-for-plan`; Plan
  `current | superseded`; Task `open | in-progress | blocked | done | dropped`.
- `health` on a Journal note — `on-track | at-risk | off-track`, or blank.
- `outcome` on a Retro note — `achieved` (the expected result is met), `partly` (some
  of it), `not-achieved` (the project ran to its end and the result was not met),
  `dropped` (the project was stopped before its end, on purpose), or blank.
- `version` — a positive integer; `estimate` — hours, a number with a dot as the decimal separator (`1.5`, not `1,5`); `due` — `YYYY-MM-DD`.
- `time_type` — the user's own label for the kind of time the task needs, or blank.

## Filling fields

- **Fill the tag slug.** `project/<slug>`, `area/<slug>`, `resource/<slug>`,
  `topic/<slug>` — a bare trailing slash left in a real note is a bug. `topic/` belongs
  to Resource only.
- **Tags are a block list.** The `tags: [a, b]` notation in the schema table above is
  shorthand; a note carries the template's form, one `  - item` per line — never a
  flow list.
- **Dates** (`deadline`, `created`, `due`, `updated`) are `YYYY-MM-DD` so Obsidian reads them as
  Date properties. Convert relative dates ("in a month") to absolute ones.

An empty field is honest information: it says the thing has not been decided
yet. **Leave a field blank rather than inventing a value**, and never infer
one from tone or from a neighbouring field. If it matters, ask.

## Title and filename

- Short — 6 words or fewer — in `LANG`, naming the thing rather than describing it.
- The title comes from what the user said — for a capture routed by `/inbox process`,
  from the capture itself.
- Strip characters illegal in filenames: `/ \ : * ? " < > |`.
- The filename is the title plus `.md`. The exception is a project: the folder and the
  overview file carry the `PROJ-xxxx ` prefix, while `title` and the H1 stay clean.
- A Task note takes the task's short title. Task titles repeat across projects («Submit
  the documents»), so when the basename is already taken the task note — and only it — is
  titled `<title> — <project title>` without asking; the project's title makes it
  unique. If that name is taken too (the same task twice in one project), ask as
  «Name collisions» says. Any other collision is asked about, as «Name collisions» says.
- Research, Plan, Journal and Retro notes are titled by their strings, `{title}` being
  the project's title without the id: `research.title`, `retro.title`, `plan.title` (`{n}` the version),
  `journal.title` (the date as `YYYY-MM-DD`, so the entries sort by date). The project's
  title in them keeps the basename unique across the vault.

## Name collisions

Basenames must stay unique across **`REPO_ROOT`**, not merely `PARA_ROOT` — Obsidian's
own vault root is `REPO_ROOT` (see `paths.md`), and links resolve by filename, so a
duplicate makes every link to that name ambiguous (see `move.md`). Search the wider
root, or `/vault-lint` will keep reporting collisions this check was unable to prevent:

```bash
find "$REPO_ROOT" -name "<filename>.md" -not -path "*/.*"
```

Except for the one case «Title and filename» settles (a task note's title), if
something already exists, **say so and ask** whether to add to the existing note,
pick another title, or write alongside it with a qualifier. Do not silently append a
date or a number — a second note the user cannot tell apart from the first is worse
than a question.

## Notes predating the convention

Older notes have no frontmatter at all. Read them as-is, leave them as they are, and do
not migrate one as a side effect of another task. When a skill reports on such a note,
say the metadata is absent rather than filling it in from inference.

## Language

Write in `LANG` (`paths.md` «Language») — the note body, the frontmatter values that are
vocabulary, and everything you print to chat. Every fixed string — section headings, the
`resource.type.*` values, report headings — is the one in
`lang/<LANG>.md`; the content (titles, the user's words, a summary) is written fresh in
`LANG`, whatever language the source or the prompt is in. Property keys stay Latin and
are identical in every language. Changing the vault's language means changing `LANG`;
chat-language requests for a single reply are handled as `paths.md` «Language» says.
