# Language: ru

Every string a skill writes into a note or prints to chat comes from this file; the
language is chosen per vault by `LANG` in `vault.md` (`paths.md` «Language»). The
English file `en.md` carries exactly the same keys.

Format: one entry per line, `key: value`. A key is lowercase, dotted, named by meaning.
Placeholders in braces (`{n}`, `{title}`) are filled by the skill. A plural placeholder
`{n|one|few|many}` stands for the number followed by the right form of the noun (the rule
is written once, in `paths.md` «Language»). Dates are built from `{yyyy}`, `{mm}`, `{dd}`. Section values are the
heading text without the leading `#`. Nothing else on a line that starts with a key.

## Note sections

project.goal: Цель
common.links: Ссылки
area.current_state: Текущее состояние
area.notes: Заметки
resource.summary: Конспект
resource.own_thoughts: Свои мысли
note.essence: Суть
note.open_questions: Открытые вопросы
project.context: Контекст
project.expected_result: Ожидаемый результат
research.questions: Вопросы
research.constraints: Исходные условия и ограничения
research.process: Как это делается
research.options: Варианты
research.dependencies: Зависимости и внешние сроки
research.estimates: Оценки
research.risks: Риски и неизвестные
research.conclusions: Выводы для плана
research.sources: Источники
plan.changes: Что изменилось
plan.milestones: Вехи
plan.tasks: Подзадачи по вехам
plan.assumptions: Допущения
plan.risks: Риски
plan.total: Итого
task.goal: Цель задачи
task.result: Результат задачи
task.steps: Что сделать
task.blockers: Зависимости и блокеры
task.notes: Заметки по задаче
journal.summary: Сводка
journal.done: Завершено
journal.moved: Сдвинулось
journal.blocked: Заблокировано
journal.dropped: Стало неактуальным
journal.risks: Риски сейчас
journal.questions: Открытые вопросы
journal.next: Следующие шаги
journal.replan: Нужна новая версия плана?
retro.outcome: Ожидаемый результат и итог
retro.plan_vs_actual: План против факта
retro.worked: Что сработало
retro.did_not_work: Что не сработало
retro.causes: Причины
retro.lessons: Уроки
retro.actions: Действия

## Values

resource.type.article: статья
resource.type.book: книга
resource.type.video: видео
resource.type.own_thought: своя мысль
common.no_metadata: без метаданных
common.schema_behind: Схема хранилища — версия {vault}, а плагин ждёт {plugin}: запусти `/para:init`, чтобы выполнить миграцию.
common.schema_ahead: Схема хранилища — версия {vault}, новее, чем у плагина ({plugin}): обнови плагин.

## Dates

common.date: {dd}.{mm}.{yyyy}

## Titles

research.title: Ресерч — {title}
plan.title: План v{n} — {title}
journal.title: {yyyy}-{mm}-{dd} — {title}
plan.first_version: Первая версия.
retro.title: Ретро — {title}

## Inbox

inbox.header: **{n} во Входящих**, самой старой {days} дн
inbox.route.project: Проект
inbox.route.project_note: Заметка проекта
inbox.route.task_note: Задача проекта
inbox.route.area: Область
inbox.route.resource: Ресурс
inbox.route.archive: Архив
inbox.route.keep: Оставить
inbox.route.delete: Удалить

## Archive

archive.list.projects: **Проекты в архиве ({n})**
archive.list.notes: **Заметки в архиве ({n})**
archive.list.deadline: дедлайн {date}
archive.ask_knowledge: Есть ли в проекте знания, которые нужны и после него, — правило, справка, вывод? Их можно перенести в Области или Ресурсы, прежде чем проект уйдёт в архив.
archive.offer_retro: У проекта нет итогового ретро. Провести его перед архивом — `/para:projects retro`? (да / нет — архив не ждёт)

## Projects

overview.area: Область
overview.deadline: Дедлайн
overview.essence: Суть
overview.digest: Выжимка
overview.signals: Сигналы
list.header: **Проекты ({n})**
list.until: до {date}
overview.plan: План
overview.milestone: Текущая веха
overview.health: Состояние
overview.last_log: Последняя запись журнала
overview.blocked: Заблокировано
overview.overdue: Просрочено
overview.no_plan: Плана ещё нет — `/para:projects plan`, когда ресерча хватит.
overview.retro: Ретро

## Areas

areas.review.heading: Области
areas.review.group: **{group}** — {n|заметка|заметки|заметок}
areas.review.no_notes: нет заметок

## Vault lint

lint.heading: Проверка хранилища — {n|заметка|заметки|заметок}
lint.group.breaks: Ломает хранилище
lint.group.schema: Нарушает схему
lint.group.review: Стоит посмотреть
lint.finding.not_configured: Хранилище не настроено
lint.finding.duplicate_names: Дубли имён файлов
lint.finding.dangling_links: Висячие вики-ссылки
lint.finding.notes_in_repo_root: Заметки в REPO_ROOT
lint.finding.extra_folders: Лишние папки в PARA_ROOT
lint.finding.duplicate_ids: Дубли id
lint.finding.id_mismatch: id не совпадает с префиксом папки
lint.finding.dangling_project: Заметка указывает на несуществующий проект
lint.finding.dates: Даты
lint.finding.tag_placeholders: Плейсхолдеры тегов
lint.finding.missing_subfolders: Проект без одной из своих подпапок
lint.finding.plan_current: Не ровно один текущий план
lint.finding.plan_chain: Разорвана цепочка версий плана
lint.finding.plan_pointer: Поле plan не указывает на текущий план
lint.finding.values: Значения полей вне допустимого набора
lint.finding.sync_copies: Копии синхронизации
lint.finding.orphans: Заметки-сироты
lint.finding.no_frontmatter: Заметки без frontmatter
lint.clean: Дублей id, ссылок на несуществующие проекты и заметок в корне нет.

## Init

init.plan.heading: План
init.plan.approve: Применить план? Ответь «да» или скажи, что поменять.
init.report.heading: Готово
init.report.skipped: Пропущено
init.nothing_to_do: Всё на месте — менять нечего.
init.b.question: {folder} — {n|заметка|заметки|заметок}: проект, область, ресурс, архив или оставить как есть?
init.b.leave: оставить как есть
init.b.duplicates: Одно имя в нескольких местах. Эти заметки остаются на месте, пока ты не решишь:
init.b.duplicates_choice: оставить их на месте или остановиться: переименовать одну в Obsidian (он обновит ссылки) и запустить /para:init снова
init.b.moves: Перемещения
init.b.ignore: Остаются на месте (IGNORE)
init.b.links: Ссылки, которые могут перестать работать после переноса (init заметки не правит — поправь их в Obsidian):
init.b.checkboxes: Заметок с чекбоксами, не тронуты: {n}
init.snapshot: Сначала сделать zip-копию хранилища — {path}? (да / нет)
init.b.links_scope: Проверены только ссылки в заметках .md; холсты, базы и закладки — нет.
init.b.ignored_folder: {folder} целиком в IGNORE: заметки, которые ты добавишь туда позже, тоже будут игнорироваться.
init.migrate.moves: Папки, которые переезжают в текущую раскладку (только перенос — ни одна заметка не меняется)
init.migrate.held: {path} уже есть, поэтому этот шаг ждёт: перенеси или переименуй то, что мешает, и запусти /para:init снова
init.migrate.tasks_stay: Задачи остаются в {where} как есть: плагин не создаёт, не показывает и не закрывает задачи там.
init.migrate.fields: Убрать из обзоров проектов поля {fields}, которыми плагин больше не пользуется? (да / нет — если оставить, ничего не сломается)
init.migrate.project_layout: Активные проекты получают недостающие подпапки (только пустые папки — ни одна заметка не меняется и не переезжает):
