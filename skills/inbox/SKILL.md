---
name: inbox
description: Work with the inbox of the PARA vault, the Inbox/ folder — capture a raw thought into it as a note, list what is sitting there unprocessed, or process captures one by one, moving each into its proper PARA folder. Use when the user wants to capture a note, or says "capture this", "add to the inbox", "what is in the inbox", "process the inbox", "запиши", "закинь в инбокс", "что в инбоксе", "покажи инбокс", "разбери инбокс", "разгреби инбокс".
argument-hint: add <text> | list | process
---

# Inbox

The vault's capture buffer is the `INBOX_DIR` folder: one note per capture, and every
file in it is a capture (`paths.md` «The inbox»). A capture leaves the buffer once it is
clear what it is: the file itself **moves** into its PARA folder and becomes a note of
that folder's type.

## Base layer

Read before acting, each as `../../para/<file>.md` relative to this skill's base directory — these hold the shared rules, do not restate them from memory:

- `../../para/paths.md` — always, including «Language»: the strings below come from `lang/<LANG>.md`
- `../../para/note-format.md` — always: titles, name collisions; for `process` the schema
- `../../para/confirm.md` — for `process`
- `../../para/move.md` — for `process`: every route moves the file
- `../../para/find-target.md` — for `process`, when a capture goes into a project
- `.claude/para/areas.md` (vault config, under `REPO_ROOT`) — for `process`, the area route

## The capture

A capture is a note directly in `INBOX_DIR`, named by its title:

```
---
title: "<title>"
created: <YYYY-MM-DD>
---

# <title>

<the full text, when it is longer than the title>
```

- The **title** is the text as given when it is short; a long text gets a short title in
  `LANG` derived from it (`note-format.md` «Title and filename») and the full text,
  verbatim, as the body.
- A file in `INBOX_DIR` **without frontmatter** (made by hand in Obsidian) is a capture
  as well: its title is the filename, its `created` the file's birth date
  (`stat -f %SB -t %Y-%m-%d`). So is one with other frontmatter — a capture of an older
  vault may carry `tags: [task]`, `status`, `due`, `duration`; read it the same way.
- No template: a capture is deliberately the least a note can be.

## Subcommands

The first word of `$ARGUMENTS` picks the subcommand. Anything that is not `list` or
`process` is treated as the text of an `add`, so `/inbox a thought about sleep` captures that
thought — the `add` keyword is optional. Empty `$ARGUMENTS` → show the three subcommands
and ask.

---

### `add <text>` — capture

1. **Derive the title** as «The capture» says, and check the basename for a vault-wide
   collision (`note-format.md` «Name collisions»).
2. **Write the capture** to `INBOX_DIR/<title>.md`, `created` today. Set nothing else —
   this is a buffer, not a place to tidy the user's thought into shape.
3. **Report** in one line what was created, so the user can rename if they disagree.

If the capture obviously belongs somewhere specific, say so in the report and offer
`/inbox process` — do not route it unasked.

---

### `list` — show what is unprocessed

Read only.

1. **Read** every `*.md` directly in `INBOX_DIR` — the frontmatter only, or the filename
   and birth date for a file without one.
2. **Print** a numbered list, oldest first by `created` (ties by filename), headed with
   the `inbox.header` string (`{n}` captures, `{days}` the age of the oldest). Titles
   only, no bodies.
3. An empty inbox is a valid, good answer: say so plainly.

---

### `process` — route the captures

The valve on the buffer. Interactive, **one capture at a time** — never dump the whole
inbox with proposed destinations and ask the user to approve in bulk.

1. **List the inbox** as above. Say how many there are and start with the oldest.

2. **For each capture**: show the title and the body — briefly if it is long. Then give
   your read of what it is, and offer the routes. The route names are the
   `inbox.route.*` strings of `lang/<LANG>.md`; the left column below is the key:

   | Route | Where the capture goes |
   |---|---|
   | `inbox.route.project_note` | knowledge for an existing project → a Note in `<project>/Notes/`; the project found per `find-target.md`, operation «Route a capture into a project» |
   | `inbox.route.task_note` | a piece of an existing project's work → a Task note written as `/projects task` writes it (its milestone and the link from the current plan included), with the capture's text as the description, the project found the same way |
   | `inbox.route.project` | an effort with a goal and an end → `/projects create` with the capture's text; then the capture becomes a Note in the new project's `Notes/` |
   | `inbox.route.area` | about an ongoing responsibility → an area note at the path `PLACEMENT` gives in `areas.md`, the group decided as `/areas create` step 2 says |
   | `inbox.route.resource` | knowledge worth keeping → a resource note under `RESOURCES_DIR/<Topic>/`, made as `/resources create` steps 2–7 say, the capture's text being the content |
   | `inbox.route.archive` | done with, but worth keeping → `ARCHIVE_DIR`, as it is |
   | `inbox.route.keep` | not ripe yet — stays in the inbox, no shame in it |
   | `inbox.route.delete` | junk → `/remove`: the macOS Trash, after an explicit yes (Tier 2) |

   Recommend one, with a reason in a sentence. The user decides.

3. **Carry out the route** — «Becoming a note» below. Every route but `keep` and
   `delete` is a move: Tier 1 (`confirm.md`), announced, then done.

4. **Then go to the next capture.** Do not batch the moves to the end.

5. **Stop when the user says stop**, and report how many were processed and how many
   remain. Getting through the whole inbox in one sitting is not the goal.

### Becoming a note

1. **Destination.** The folder the route names, and the template for it in `paths.md`
   «Map» (none for `inbox.route.archive`).
2. **Name.** The basename stays unless the user gives a better title; a new one is
   checked for a vault-wide collision (`note-format.md` «Name collisions»), and so is
   the destination path. A collision is Tier 1.5: ask, never add a suffix.
3. **Move** the file, per `move.md`: one `mv` from `INBOX_DIR` to the destination, never
   a copy, never onto an existing path. Nothing is left behind in `INBOX_DIR`.
4. **Shape it** — except for `inbox.route.archive`, which keeps the file as it is. The
   moved file takes the destination template's frontmatter and sections, read from
   `TEMPLATES_DIR` and filled per `note-format.md`: `title` kept, `created` kept (the
   capture's, or its birth date), the tag slug filled, `project` the wikilink to the
   overview for a Note or a Task, `status: open` for a Task, the grouping field for an
   area. The capture's text goes, word for word, into the template's main section —
   `note.essence` for a Note, `area.current_state` for an area, `resource.summary` for
   an own-thought resource (a source is summarised as `/resources create` says) — and
   for a Task as `/projects task` step 2 says, the capture's text in `task.goal` and a
   `due` it carries kept; then the plan link of `/projects task` step 3. The
   capture-only fields of an older capture (`status`, `duration`, the `task` tag) are
   dropped, except that a Task keeps the `task` tag its template carries; any other field is the user's and stays. Editing the note being routed is part of the route, still Tier 1.

## Notes

- The inbox is deliberately low-friction: `add` never asks a question it can avoid.
  `process` is where the thinking happens.
- Everything in `LANG`.
