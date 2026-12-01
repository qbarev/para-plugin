#!/usr/bin/env bash
# Stage the "legacy" vault (setup.sh) with PROJ-0003 «Ремонт кухни» planned: a research
# note, «План v1 — Ремонт кухни» as the current plan with two milestones, the overview's
# `plan` field pointing at it, and, with `tasks`, two task notes — one done, one blocked
# and overdue — for /para:projects log.
#   stage-planned.sh         the plan only (for /para:projects task)
#   stage-planned.sh tasks   the plan and two task notes (for /para:projects log)
#   stage-planned.sh tasks v2   and a second plan version: v1 superseded, v2 current with
#                               later dates and an added milestone (for /para:projects retro)
#   stage-planned.sh tasks v2 faults    and two lint faults: a task status outside the
#                                       allowed set, v2's supersedes naming no v1 file
#   stage-planned.sh tasks v2 renamed   v1's file renamed (basename ≠ title), every link
#                                       following it, so the chain stays whole
set -eu
here=$(cd "$(dirname "$0")" && pwd)
"$here/setup.sh"
p="$PWD/My Drive/legacy vault/Second-brain/1 Projects/PROJ-0003 Ремонт кухни"
P='"[[PROJ-0003 Ремонт кухни]]"'
perl -0pi -e 's/^created:/plan: "[[План v1 — Ремонт кухни]]"\ncreated:/m' "$p/PROJ-0003 Ремонт кухни.md"
cat > "$p/Research/Ресерч — Ремонт кухни.md" <<NOTE
---
title: "Ресерч — Ремонт кухни"
tags:
  - research
project: $P
status: enough-for-plan
updated: 2026-11-01
created: 2026-11-01
---

# Ресерч — Ремонт кухни

# Вопросы
- [x] Какую плитку брать — [[Выбор плитки]]

# Исходные условия и ограничения


# Как это делается
Купить плитку, нанять плиточника, уложить.

# Варианты


# Зависимости и внешние сроки


# Оценки


# Риски и неизвестные


# Выводы для плана


# Источники
-
NOTE
tasks_line='- Веха 1: Купить плитку · Нанять плиточника'
[ "${1:-}" = tasks ] && tasks_line='- Веха 1: [[Купить плитку]] · [[Нанять плиточника]]'
cat > "$p/Plan/План v1 — Ремонт кухни.md" <<NOTE
---
title: "План v1 — Ремонт кухни"
tags:
  - plan
project: $P
version: 1
status: current
supersedes:
based_on: "[[Ресерч — Ремонт кухни]]"
created: 2026-11-01
---

# План v1 — Ремонт кухни

# Что изменилось
Первая версия.

# Вехи
| № | Веха | Критерий достижения | Срок |
|---|------|---------------------|------|
| 1 | Подготовка | плитка куплена, плиточник нанят | 2026-11-10 |
| 2 | Плитка уложена | кухня готова к использованию | 2026-11-15 |

# Подзадачи по вехам
$tasks_line
- Веха 2: Уложить плитку

# Допущения


# Риски


# Итого
NOTE
if [ "${1:-}" = tasks ]; then
  task() { cat > "$p/Tasks/$1.md" <<NOTE
---
title: "$1"
tags:
  - task
project: $P
milestone: 1
status: $2
due: $3
estimate: 2
time_type:
created: 2026-11-01
---

# $1

# Цель задачи


# Результат задачи


# Что сделать
- [ ] 

# Зависимости и блокеры
- $4

# Заметки по задаче
NOTE
  }
  task "Купить плитку" done 2026-11-05 ""
  task "Нанять плиточника" blocked 2026-11-10 "все плиточники заняты до января"
fi
grep -q '^plan: "\[\[План v1 — Ремонт кухни\]\]"$' "$p/PROJ-0003 Ремонт кухни.md"
if [ "${2:-}" = v2 ]; then
  perl -pi -e 's/^status: current$/status: superseded/' "$p/Plan/План v1 — Ремонт кухни.md"
  cat > "$p/Plan/План v2 — Ремонт кухни.md" <<NOTE
---
title: "План v2 — Ремонт кухни"
tags:
  - plan
project: $P
version: 2
status: current
supersedes: "[[План v1 — Ремонт кухни]]"
based_on: "[[Ресерч — Ремонт кухни]]"
created: 2026-11-12
---

# План v2 — Ремонт кухни

# Что изменилось
Плиточники заняты до января: укладка и всё после неё сдвинуты.

# Вехи
| № | Веха | Критерий достижения | Срок |
|---|------|---------------------|------|
| 1 | Подготовка | плитка куплена, плиточник нанят | 2026-12-10 |
| 2 | Затирка и герметик | швы затёрты, герметик нанесён | 2026-12-15 |
| 3 | Плитка уложена | кухня готова к использованию | 2026-12-20 |

# Подзадачи по вехам
- Веха 1: [[Купить плитку]] · [[Нанять плиточника]]
- Веха 2: Купить затирку
- Веха 3: Уложить плитку

# Допущения
Плиточник свободен с декабря.

# Риски
Плиточник снова занят.

# Итого
NOTE
  perl -pi -e 's/^plan: .*/plan: "[[План v2 — Ремонт кухни]]"/' "$p/PROJ-0003 Ремонт кухни.md"
fi
case "${3:-}" in
  faults)
    perl -pi -e 's/^status: blocked$/status: wip/' "$p/Tasks/Нанять плиточника.md"
    perl -pi -e 's/^supersedes: .*/supersedes: "[[План v1 — Кухня]]"/' "$p/Plan/План v2 — Ремонт кухни.md"
    ;;
  renamed)
    mv "$p/Plan/План v1 — Ремонт кухни.md" "$p/Plan/План v1 — Кухня.md"
    grep -rlF '[[План v1 — Ремонт кухни' "$PWD/My Drive/legacy vault" | while IFS= read -r f; do
      perl -pi -e 's/\[\[План v1 — Ремонт кухни/[[План v1 — Кухня/g' "$f"
    done
    grep -q '^title: "План v1 — Ремонт кухни"$' "$p/Plan/План v1 — Кухня.md"
    grep -q '^supersedes: "\[\[План v1 — Кухня\]\]"$' "$p/Plan/План v2 — Ремонт кухни.md"
    ;;
esac
