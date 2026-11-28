# Areas model

## Keys

| Key | Value |
|---|---|
| `GROUPING` | `sphere` — the frontmatter field recording which group a note belongs to. |
| `GROUPS` | `Работа`, `Дом` |
| `PLACEMENT` | `2 Areas/<GROUP>/<title>.md` |
| `REVIEW_GROUPING` | one block per group, groups with nothing to report dropped |
| `PLACEMENT_CHECK` | a note's `GROUPING` field must name the top-level folder it sits under; a disagreement is a lint finding |

## Shape of `areas review` output

```
## Области

**Работа** — 1 заметка

**Дом** — 1 заметка
```
