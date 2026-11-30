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
project.context: Context
project.expected_result: Expected result
research.questions: Questions
research.constraints: Constraints
research.process: How it is done
research.options: Options
research.dependencies: Dependencies and external dates
research.estimates: Estimates
research.risks: Risks and unknowns
research.conclusions: Conclusions for the plan
research.sources: Sources
plan.changes: What changed
plan.milestones: Milestones
plan.tasks: Tasks by milestone
plan.assumptions: Assumptions
plan.risks: Risks
plan.total: Total
task.goal: Task goal
task.result: Task result
task.steps: What to do
task.blockers: Dependencies and blockers
task.notes: Task notes
journal.summary: Summary
journal.done: Done
journal.moved: Moved
journal.blocked: Blocked
journal.dropped: No longer relevant
journal.risks: Risks now
journal.questions: Open questions
journal.next: Next steps
journal.replan: New plan version needed?
retro.outcome: Expected result and outcome
retro.plan_vs_actual: Plan versus actual
retro.worked: What worked
retro.did_not_work: What did not work
retro.causes: Causes
retro.lessons: Lessons
retro.actions: Actions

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

## Titles

research.title: Research — {title}
plan.title: Plan v{n} — {title}
journal.title: {yyyy}-{mm}-{dd} — {title}
plan.first_version: First version.
retro.title: Retro — {title}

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
archive.offer_retro: The project has no closing retro. Hold it before archiving — `/para:projects retro`? (yes / no — the archive does not wait)

## Projects

overview.area: Area
overview.deadline: Deadline
overview.essence: Essence
overview.digest: Digest
overview.signals: Signals
list.header: **Projects ({n})**
list.until: until {date}
overview.plan: Plan
overview.milestone: Current milestone
overview.health: Health
overview.last_log: Last journal entry
overview.blocked: Blocked
overview.overdue: Overdue
overview.no_plan: No plan yet — `/para:projects plan` once the research is enough.
overview.retro: Retro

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
lint.finding.missing_subfolders: Project missing one of its subfolders
lint.finding.plan_current: Not exactly one current plan
lint.finding.plan_chain: Broken chain of plan versions
lint.finding.plan_pointer: The plan field does not point at the current plan
lint.finding.values: Field values outside the allowed set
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
init.migrate.tasks_stay: Tasks stay in {where} as they are: the plugin does not create, list or close the tasks there.
init.migrate.fields: Remove the fields {fields}, which the plugin no longer uses, from the project overviews? (yes / no — nothing breaks either way)
init.migrate.project_layout: Active projects get the subfolders they lack (empty folders only — no note changes or moves):
