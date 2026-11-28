# Language: en

Every string a skill writes into a note or prints to chat comes from this file; the
language is chosen per vault by `LANG` in `vault.md` (`paths.md` «Language»). The
Russian file `ru.md` carries exactly the same keys.

Format: one entry per line, `key: value`. A key is lowercase, dotted, named by meaning.
Placeholders in braces (`{n}`, `{title}`) are filled by the skill. A plural placeholder
`{n|one|other}` stands for the number followed by the right form of the noun (the rule
is written once, in `paths.md` «Language»). Dates are built from `{yyyy}`, `{mm}`, `{dd}`. Section values are the
heading text without the leading `#`. Nothing else on a line that starts with a key.

## Note sections

project.goal: Goal
common.links: Links
area.current_state: Current state
area.notes: Notes
resource.summary: Summary
resource.own_thoughts: My thoughts
note.essence: Essence
note.open_questions: Open questions

## Values

resource.type.article: article
resource.type.book: book
resource.type.video: video
resource.type.own_thought: own thought
common.no_metadata: no metadata
common.schema_behind: This vault's schema is version {vault}, the plugin expects {plugin}: run `/para:init` to migrate.
common.schema_ahead: This vault's schema is version {vault}, newer than the plugin's {plugin}: update the plugin.

## Dates

common.date: {yyyy}-{mm}-{dd}

## Inbox

inbox.header: **{n} in the Inbox**, oldest {days} d
inbox.route.project: Project
inbox.route.project_note: Project note
inbox.route.task_note: Project task
inbox.route.area: Area
inbox.route.resource: Resource
inbox.route.archive: Archive
inbox.route.keep: Keep
inbox.route.delete: Delete

## Archive

archive.list.projects: **Archived projects ({n})**
archive.list.notes: **Archived notes ({n})**
archive.list.deadline: deadline {date}
archive.ask_knowledge: Is there knowledge in this project worth keeping beyond it — a rule, a reference, a conclusion? It can move to Areas or Resources before the project goes to the archive.

## Projects

overview.area: Area
overview.deadline: Deadline
overview.essence: Essence
overview.digest: Digest
overview.signals: Signals
list.header: **Projects ({n})**
list.until: until {date}

## Areas

areas.review.heading: Areas
areas.review.group: **{group}** — {n|note|notes}
areas.review.no_notes: no notes

## Vault lint

lint.heading: Vault check — {n|note|notes}
lint.group.breaks: Breaks the vault
lint.group.schema: Violates the schema
lint.group.review: Worth a look
lint.finding.not_configured: Vault not configured
lint.finding.duplicate_names: Duplicate filenames
lint.finding.dangling_links: Dangling wikilinks
lint.finding.notes_in_repo_root: Notes in REPO_ROOT
lint.finding.extra_folders: Extra folders in PARA_ROOT
lint.finding.duplicate_ids: Duplicate ids
lint.finding.id_mismatch: id does not match the folder prefix
lint.finding.dangling_project: Note points at a nonexistent project
lint.finding.dates: Dates
lint.finding.tag_placeholders: Tag placeholders
lint.finding.missing_subfolders: Project missing one of the three subfolders
lint.finding.sync_copies: Sync copies
lint.finding.orphans: Orphan notes
lint.finding.no_frontmatter: Notes without frontmatter
lint.clean: No duplicate ids, links to nonexistent projects or notes in the root.

## Init

init.plan.heading: Plan
init.plan.approve: Apply this plan? Answer «yes», or say what to change.
init.report.heading: Done
init.report.skipped: Skipped
init.nothing_to_do: Everything is in place — nothing to change.
init.b.question: {folder} — {n|note|notes}: project, area, resource, archive, or leave as is?
init.b.leave: leave as is
init.b.duplicates: The same name in more than one place. These notes stay where they are until you decide:
init.b.duplicates_choice: leave them where they are, or stop here: rename one in Obsidian (it updates the links) and run /para:init again
init.b.moves: Moves
init.b.ignore: Stay where they are (IGNORE)
init.b.links: Links that may stop working after the moves (init does not edit notes; fix them in Obsidian):
init.b.checkboxes: Notes with checkboxes, left untouched: {n}
init.snapshot: Make a zip copy of the vault first, at {path}? (yes / no)
init.b.links_scope: Only links in .md notes were checked; canvases, bases and bookmarks were not.
init.b.ignored_folder: {folder} is in IGNORE as a whole: notes you add there later are ignored too.
init.migrate.moves: Folders that move into the current layout (only moved — no note is edited)
init.migrate.held: {path} is already there, so this step waits: move or rename what is in the way, then run /para:init again
init.migrate.tasks_stay: Tasks stay in {where} as they are: the plugin no longer creates, lists or closes them.
init.migrate.fields: Remove the fields {fields}, which the plugin no longer uses, from the project overviews? (yes / no — nothing breaks either way)
