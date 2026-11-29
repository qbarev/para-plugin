# Thresholds

Every number the skills compute with. A threshold written in a
skill is a bug — the skill reads it from here, so that two places reporting on the same
thing cannot quietly disagree. Read `paths.md` first.

All of these are judgement calls, not measurements. Change one here and every reader
changes with it.

## Untouched

| What | Untouched for | Used by |
|---|---|---|
| A folder that reads as finished | **60 days** | `/para:init` scenario B, rule 5 |

Measured from the mtime of the newest file in the folder (`stat -f '%m %N'`).

**Report the span, do not characterise it.** "unchanged for 74 days" is a fact;
"abandoned" is a verdict, and belongs to the user.

### The limit of mtime

mtime records that a *file* changed, not that *work* happened. Never state it as though
it measured effort — and if every file's mtime falls inside the same hour, the spread is
degenerate (a bulk copy or a sync touched everything) and the signal is worthless for
that run; say so instead of using it.

## Project order

Wherever several projects are listed: `deadline` first, earliest first, blank last;
then `title`, alphabetically. The order is all the deadline does in a list — no
countdown, no alert.

## Overdue

A task note is overdue when its `due` is before today and its `status` is neither `done`
nor `dropped`. Used by `/projects overview` and `/projects log`; nowhere else — a project
list carries no overdue marks.

## Output size

| What | Limit | Used by |
|---|---|---|
| `Notes/` files read in full | all, unless **more than ~10** — then the most recently modified | `/projects overview` |
| `Tasks/` and `Journal/` | every task note's frontmatter; the journal's latest entry in full | `/projects overview`, `/projects log` |

The reading cap exists because bodies run long, not because reading is expensive. When
a folder is small, read all of it.
