---
name: areas
description: Work with Areas in the Obsidian PARA vault — create an area of ongoing responsibility, or review how the areas are organised and what in them is out of place. Use when the user says "create an area", "new area", "review the areas", "заведи область", "новая сфера", "добавь область", "обзор областей", "что по областям", "ревью сфер".
argument-hint: create <name> | review
---

# Areas

Areas are ongoing responsibilities with **no end date** — health, finances, the career.
They are not projects and never get "finished". What they hold is the knowledge each
responsibility needs, kept where it belongs.

**How Areas are organised is not decided here.** `areas.md` owns the model: whether
there is a grouping layer at all, what the groups are called, which frontmatter field
records the group, and where a new note goes. This skill holds the algorithm and reads
the model — it never hardcodes a group name or assumes how many there are.

## Base layer

Read before acting, each as `../../para/<file>.md` relative to this skill's base directory — these hold the shared rules, do not restate them from memory:

- `../../para/paths.md` — always, including «Language»: the strings below come from `lang/<LANG>.md`
- `.claude/para/areas.md` (vault config, under `REPO_ROOT`) — always; this skill is meaningless without the model
- `../../para/note-format.md` — for `create` and `review`
- `../../para/find-target.md` — when `review` needs to resolve a named area
- `../../para/confirm.md` — `create` writes; `review` writes nothing

## Subcommands

The first word of `$ARGUMENTS` picks the subcommand: `create` or `review`. Empty → show
both and ask.

---

### `create <name>` — start an area

1. **Read `TEMPLATES_DIR/Area.md`** from disk, verbatim.
2. **Decide the group.** One of the values `GROUPS` lists in `areas.md`, from the
   description. If it is genuinely unclear, ask — the grouping field is the one that
   determines where the file goes, so it cannot be left blank.
   With `GROUPING = none` this step does not apply.
3. **Fill the frontmatter** per the Area row of the schema in `note-format.md`: `title`,
   `tags: [area/<slug>]` with the slug filled in per `note-format.md`, and the grouping
   field if the model has one.
4. **Fill the body:**
   - the `common.links` section — wikilinks to related notes, otherwise the template's
     empty `-`.
   - the `area.current_state` section — where this responsibility stands right now, in the user's
     own words from the description. Blank if they did not say.
   - the `area.notes` section — leave empty; it fills up over time.
5. **Write** to the path `PLACEMENT` gives in `areas.md` (relative to `PARA_ROOT`, so it
   lands under `AREAS_DIR`), going deeper if the description implies a subfolder. Check the basename for a vault-wide collision first.
6. **Report** the path and the group.

If the description has an end state and a goal, it is a project, not an area — say so
and offer `/projects create`.

---

### `review` — how the areas are organised

Read-only. Answers "is each note where it belongs". With an argument, review only that
area; with none, every group `GROUPS` lists — however many that is.

1. **Walk `AREAS_DIR`** recursively: for every note, its path and the grouping field.

2. **Read the frontmatter** of each, and the `area.current_state` section where present. Do not
   read the full bodies — this is a sweep, not a summary of each note.

3. **Count per group** how many notes it holds.

4. **Flag only what actually fires** — structure, never how long a note has been left
   alone:
   - a group with no notes at all;
   - a note that violates `PLACEMENT_CHECK` — its grouping field disagreeing with the
     folder it sits in. Skip when the model sets `PLACEMENT_CHECK = none`;
   - an area note with an unfilled `area/` tag slug;
   - a note with no frontmatter at all (predates the convention — state it, do not
     migrate it);
   - dangling wikilinks in the `common.links` section;
   - an area holding what reads like project work — a goal with an end state, or a
     `deadline`. Name it and offer `/projects create` for it.

5. **Render in `LANG`** per `REVIEW_GROUPING`, dropping any group that has nothing to
   report, with the `areas.review.*` strings. The exact shape of the output lives in
   `areas.md` — it depends on the model, so it is written where the model is.

6. **Write nothing.** If the review surfaces something worth doing, say it and let the
   user decide.

## Notes

- A review reports where notes sit and what they carry; it does not judge how often the
  user looks at an area.
- An area is rarely archived; ongoing responsibilities do not end. If asked to archive
  one, that usually means the note is stale, not the responsibility — see `/archive`.
- Everything in `LANG`.
