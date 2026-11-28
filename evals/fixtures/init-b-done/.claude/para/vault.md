# Vault config

Read the values. Never guess them, and never fall back to a default — if the vault's
file is missing, stop and say "run `/para:init` from the vault root" (`paths.md` owns
that rule).

## Keys

| Key | Value |
|---|---|
| `REPO_ROOT` | `__REPO_ROOT__` |
| `PARA_DIR` | `.` |
| `LANG` | `en` |
| `TASKS` | `files` |
| `SCHEMA` | `2` |
| `IGNORE` | `Daily`, `attachments`, `Шаблоны`, `Покупки.md`, `Мысли о продуктивности.md`, `Справочник`, `Переезд в новую квартиру` |

`PARA_ROOT` is not a key: it is `$REPO_ROOT/$PARA_DIR`, with `.` meaning `REPO_ROOT`
itself. Neither are the folders: `Inbox/` and `Templates/` sit in `REPO_ROOT`, and
`1 Projects/`, `2 Areas/`, `3 Resources/`, `4 Archive/` in `PARA_ROOT` (`paths.md` «Map»).
Deriving them keeps `.obsidian/app.json` (`newFileFolderPath`: `Inbox`) and
`.obsidian/templates.json` (`folder`: `Templates`) from disagreeing with the vault.
