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

**Task** is a note about one piece of a project's work — what it is, what is known about
it, what was decided — in `<project>/Tasks/`. It is knowledge, not a to-do list: no
skill tracks, counts, dates or closes it. `status` is the user's own mark (`open` when
written, `done` when the user says so) and is never read as a signal.

A field a note carries beyond its type's row below is the user's own: read it when it
helps, never remove, rename or report it.

| Type | Fields |
|---|---|
| Project | `title`, `id`, `tags: [project/<slug>]`, `area`, `deadline`, `created` |
| Area | `title`, `tags: [area/<slug>]`, plus the grouping field `GROUPING` names in `areas.md` |
| Resource | `title`, `tags: [resource/<slug>, topic/<slug>]`, `source`, `type` |
| Note | `title`, `tags: [note]`, `project`, `created` |
| Task | `title`, `tags: [task]`, `project`, `status: open \| done`, `created` |

Allowed values:

- `area` on a Project and the Area grouping field — both take their values from
  `GROUPS` in `areas.md`. One vocabulary, two fields: a project belongs to the
  same responsibility an area tracks. With `GROUPING = none` the Area field is absent
  entirely and `area` on a Project is dropped with it.
- `type` — one of the `resource.type.*` strings (`resource.type.article`, `.book`, `.video`,
  `resource.type.own_thought`), Resource only. The value is vocabulary, so it is written in the vault's
  language, as `lang/<LANG>.md` spells it. The key `type` itself stays Latin.
- `project` on a Note or a Task — a quoted wikilink to the project's overview,
  `"[[PROJ-xxxx <title>]]"`.

## Filling fields

- **Fill the tag slug.** `project/<slug>`, `area/<slug>`, `resource/<slug>`,
  `topic/<slug>` — a bare trailing slash left in a real note is a bug. `topic/` belongs
  to Resource only.
- **Tags are a block list.** The `tags: [a, b]` notation in the schema table above is
  shorthand; a note carries the template's form, one `  - item` per line — never a
  flow list.
- **Dates** (`deadline`, `created`) are `YYYY-MM-DD` so Obsidian reads them as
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

## Name collisions

Basenames must stay unique across **`REPO_ROOT`**, not merely `PARA_ROOT` — Obsidian's
own vault root is `REPO_ROOT` (see `paths.md`), and links resolve by filename, so a
duplicate makes every link to that name ambiguous (see `move.md`). Search the wider
root, or `/vault-lint` will keep reporting collisions this check was unable to prevent:

```bash
find "$REPO_ROOT" -name "<filename>.md" -not -path "*/.*"
```

If something already exists, **say so and ask** whether to add to the existing note,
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
