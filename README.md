# para

A Claude Code plugin for an Obsidian vault organised by Tiago Forte's PARA method:
Projects, Areas, Resources, Archive, with an inbox above them. The vault holds the notes;
the plugin's skills capture, sort, file, summarise and check them, and keep each project
steerable — research, a versioned plan with milestones, a note per task, a closing retro,
and a journal of check-ins against the plan.

| Skill | What it does |
|---|---|
| `/para:init` | sets a folder up as a vault, or brings a vault up to date |
| `/para:inbox` | `add <text>` · `list` · `process` — one note per capture in `Inbox/`, moved into its PARA folder when processed |
| `/para:projects` | `list` · `create <description>` · `plan <project>` · `task <project> <description>` · `log <project>` · `retro <project>` · `overview <project>` |
| `/para:areas` | `create <name>` · `review` |
| `/para:resources` | `create <link or text>` |
| `/para:archive` | `<what>` · `list` · `restore <what>` |
| `/para:remove` | `<what>` — to the macOS Trash, after an explicit yes |
| `/para:vault-lint` | checks the vault against its schema; read-only unless `--fix` |

macOS only (the skills use `trash` and `stat -f`).

## Install

Add the marketplace and enable the plugin **at project level**, from the vault's root:

```bash
claude plugin marketplace add <this repository or its folder> --scope project
claude plugin install para@para --scope project
```

That records `extraKnownMarketplaces` and `enabledPlugins` in the vault's
`.claude/settings.json`. For development, `claude --plugin-dir <this folder>` loads the
plugin for one session.

## Set up a vault

Start Claude Code in the folder that is (or will be) the vault root and run
`/para:init`. It looks at the folder, asks the setup questions one at a time, shows one
plan of everything it will create or change, and applies it on one «yes».

- **A — an empty folder:** creates the PARA folders, `Inbox/` and the templates, and
  writes the config.
- **B — an existing Obsidian vault:** sorts what is obvious into PARA, asks about the
  rest in groups, and only ever moves notes — never edits one. Daily notes, attachments
  and your own templates stay where they are.

A snapshot zip is offered before B and before a migration that moves folders. Running
`/para:init` again fills in what is missing and migrates an older schema; when nothing is
missing it changes nothing.

## What lives where

A vault, as `/para:init` lays it out (schema 5):

```
REPO_ROOT/
├── CLAUDE.md, .claude/, .obsidian/   the tooling
├── Inbox/                            captures, one note each, waiting to be sorted
├── Templates/                        the note templates — tooling, not PARA content
└── <PARA_DIR>/                       PARA_ROOT
    ├── 1 Projects/                   PROJ-xxxx <title>/ — see «A project» below
    ├── 2 Areas/
    ├── 3 Resources/
    └── 4 Archive/                    and .removed-ids, the journal of retired ids
```

This follows Tiago Forte's PARA: the inbox is not one of the four categories but where
things wait before they are sorted into one, and templates are tooling. The numbers keep
the four categories in PARA order in Obsidian's file explorer. With `PARA_DIR` = `.` all
six folders sit side by side in `REPO_ROOT`. Archiving a project first offers to move
what outlives it into Areas or Resources. A vault at an older schema is brought to this
one by `/para:init` (`para/migrations.md`): schema 1 had everything inside `PARA_ROOT`
without numbers; schema 2 had a task backend, which schema 3 dropped; schema 4 gave
projects their management folders; schema 5 adds the closing retro.

### A project

```
PROJ-xxxx <title>/
├── PROJ-xxxx <title>.md   overview: context, goal, expected result; `plan` links the current plan
├── Research/              one note — everything the plan is drawn up from
├── Plan/                  one note per plan version; a newer version supersedes the older
├── Tasks/                 one note per task: goal, result, steps, status, due, estimate
├── Journal/               one note per check-in: done, moved, blocked, dropped, risks, next
├── Notes/                 working notes
├── Resources/             source material
├── Results/               what the project produced
└── Retro/                 the closing retro: plan versus actual, lessons, actions — made at the end
```

The chain is research → plan → tasks; the journal compares the project with the current
plan and says when a new plan version is needed. The task notes are the tasks: the
plugin uses no task app.

In the vault, owned by the vault and never overwritten by the plugin:

- `.claude/para/vault.md` — `REPO_ROOT`, `PARA_DIR`, `LANG`, `SCHEMA`, `IGNORE`;
- `.claude/para/areas.md` — how Areas are grouped;
- `Templates/` — the note templates the skills read;
- `CLAUDE.md` — the plugin's block between `<!-- para:begin -->` and `<!-- para:end -->`,
  everything else yours.

In the plugin:

- `skills/` — one `SKILL.md` per command.
- `para/` — the shared base layer every skill reads (`../../para/<file>.md` from its base
  directory): paths (`paths.md` names every folder once — `INBOX_DIR`, `TEMPLATES_DIR`,
  `PROJECTS_DIR` … — and no skill spells one out), the confirmation tiers, the note
  format, moves, project ids, thresholds, migrations.
- `config.example/` — the forms the vault's config is filled in from.
- `lang/<LANG>.md` — every string that reaches a note or the chat (`ru`, `en`);
  `templates/<LANG>/` — seed templates. A new language is those two and no skill edits.

## Tests

```bash
tests/check.sh    # static checks over skills/, para/, lang/ and templates/
claude plugin eval . --scaffold --trust-plugin --allow-tools Bash Write Edit --max-cost-usd 3 --ablation none
```

`PARA_DENYLIST=<file>` adds a check that no listed term appears in a tracked file.

- `evals/fixtures/` holds synthetic vaults: `legacy/` and `legacy-en/` (staged by
  `setup.sh` under a directory whose name contains a space), `arbitrary/` (~50 notes for
  scenario B, `stage-arbitrary.sh`), and `init-a-done/`, `init-b-done/` — the vaults as
  each scenario left them, for the re-run cases. `stage-schema2.sh` lays `legacy/` out as
  schema 2 left it (a task backend in the config, `tasks_ref` and `short` in the
  overviews, the old Project template from `schema2/`), for `init-migrate-3`, on top of
  `stage-schema3.sh`, which lays it out as schema 3 left it (no Research, Plan or Journal
  folders or templates, `schema3/`), for `init-migrate-4`;
  `stage-schema1.sh` goes one step further back, for `schema-behind` and
  `init-migrate-2`.
- `tests/hash-notes.sh <dir>` prints a hash per note keyed by basename, so notes can be
  compared before and after `/para:init` (a pure move leaves the output unchanged).
- The eval child may not write into `.claude/`, so the `init-*` cases grade config files
  by the write the run attempted. A migration always waits for a «yes» to its Tier 2
  lines, so the `init-migrate-*` cases grade the plan.
