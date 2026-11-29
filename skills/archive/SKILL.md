---
name: archive
description: Work with Archive in the Obsidian PARA vault — put a finished or shelved project folder or a note into the archive, list what is already there, or restore something back into an active folder. Use when the user says "archive this", "move to archive", "close the project", "what is in the archive", "show the archive", "restore from the archive", "заархивируй", "перенеси в архив", "закрой проект", "что в архиве", "покажи архив", "верни из архива", "восстанови проект".
argument-hint: <target> | list | restore <target>
---

# Archive

The `ARCHIVE_DIR` area of the vault: everything finished or shelved goes here, and
archiving is always a move — never a deletion. Permanent deletion is `/remove`.

## Base layer

Read before acting, each as `../../para/<file>.md` relative to this skill's base directory — these hold the shared rules, do not restate them from memory:

- `../../para/paths.md` — always, including «Language»: the strings below come from `lang/<LANG>.md`
- `../../para/find-target.md` — for the subcommands that take a target
- `../../para/move.md` — always
- `../../para/confirm.md` — always
- `../../para/note-format.md` — when a note is moved into `AREAS_DIR` or `RESOURCES_DIR`

## Subcommands

The first word of `$ARGUMENTS` picks the subcommand. `list` and `restore` are the only
keywords — anything else is the target of an archive, so `/archive project c` archives
that project. Empty `$ARGUMENTS` → show the three subcommands and ask.

---

### `<target>` — put into the archive

1. **Find the target** per `find-target.md`, operation "Archive".

2. **If the target is a project:**
   - **The closing retro.** No note in its `Retro/` → ask once with the
     `archive.offer_retro` string. «Yes» → run `/para:projects retro` for it, then go on
     here; «no» → go on. Archiving never waits on a retro.
   - **Keep what outlives it.** Before moving anything, ask one question with the
     `archive.ask_knowledge` string: is there knowledge in the project — a rule worked
     out, a reference, a principle — that matters beyond it? Name the notes in `Research/`, `Notes/`,
     `Resources/` and `Results/` that look like it, if any — and, when there is a retro,
     what its `retro.actions` section says should move, except the actions `retro`
     already handled (a linked note, or one the user turned down in that run). What the user picks moves
     into `AREAS_DIR` or `RESOURCES_DIR` (they say which and where; a collision is
     Tier 1.5), per `move.md`; the note keeps its body, and its frontmatter is brought to
     the destination's type per `note-format.md`. Only the project itself goes to the
     archive. If the user says there is nothing, or does not want to answer, go on —
     never move a note they did not pick.
   - Move the **whole folder**, internal structure untouched, from
     `PROJECTS_DIR/PROJ-xxxx <title>/` to `ARCHIVE_DIR/PROJ-xxxx <title>/`. The name stays
     exactly as it is: the id stays with the project for life, and id issuance scans
     `ARCHIVE_DIR` to keep it reserved (`project-id.md`).

3. **If the target is a standalone note** (an Area or a Resource): move the single `.md`
   into `ARCHIVE_DIR`. Areas are ongoing by definition and normally are not archived. Ask
   what was meant (Tier 1.5) — it usually means the note is stale, not that the
   responsibility ended. A capture in `INBOX_DIR` goes to the archive through
   `/inbox process`.

4. **Check the basename for collisions** before moving (`move.md`, `note-format.md`).
   A duplicate makes every link to that name ambiguous — Tier 1.5, ask rather than move.

5. **Report**: what moved, its new path, and what was kept in `AREAS_DIR` or
   `RESOURCES_DIR`, if anything.

---

### `list` — show what is in the archive

Read only. Never open the notes beyond their frontmatter.

1. List `ARCHIVE_DIR` — both project folders and loose `.md` files.
2. For each project folder, read the overview frontmatter (`id`, `deadline`).
3. Print two sections in `LANG`, each alphabetical, with a count in the header (the
   `archive.list.projects` and `archive.list.notes` strings); the deadline is the
   `archive.list.deadline` string; shown here with the English strings:

```
**Archived projects (N)**
1. PROJ-0005 Project D — deadline 2026-09-30
2. PROJ-0003 Project C
3. Old project — no metadata

**Archived notes (N)**
1. Some note
```

The `common.no_metadata` string — no frontmatter at all. An empty archive is a valid
answer: say it plainly.

---

### `restore <target>` — bring something back

1. **Find the target** per `find-target.md`, operation "Restore from archive".
2. **Work out where it goes back to.** A project returns to `PROJECTS_DIR`. A note
   returns to the PARA folder its frontmatter implies — `area/<slug>` → `AREAS_DIR`,
   `resource/<slug>` → `RESOURCES_DIR`. If the tags do not say, or the note predates the
   convention, ask where it belongs. Nothing is restored into `INBOX_DIR` (`paths.md`
   «The inbox»).
3. **Check the basename for collisions** as above, then move.
4. **A restored project gets the subfolders it lacks** (`paths.md` «Map»), empty
   (Tier 1, announced): an archived project may predate them, and an active project
   carries all seven.
5. **Report**: what came back, and to where.

## Notes

- Never delete anything here. Archiving is always a move into `ARCHIVE_DIR`; if the user
  wants something gone, that is `/remove`.
- All user-facing text and every frontmatter value in `LANG`; fixed strings come from
  `lang/<LANG>.md`.
