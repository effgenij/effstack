# effstack

Личный набор инженерных скиллов и процессов разработки с AI-агентами поверх
[OpenSpec](https://github.com/Fission-AI/OpenSpec).

Автор: [effgenij](https://github.com/effgenij).

[Руководство пользователя](docs/guide.md) · [Установка и обновление](docs/installation.md)

## Локальный Bugfix в Pi

В effstack 0.4.0 доступны 13 скиллов. Выполните в корне проекта. Для локального
Bugfix не нужны OpenSpec и постоянный клон effstack.

```sh
curl -fsSL https://raw.githubusercontent.com/effgenij/effstack/v0.4.0/install-skills.sh | sh -s -- .
pi
```

Разрешите Pi загрузить инструкции доверенного проекта. В уже открытой сессии
выполните `/reload`. Примеры запросов:

```text
/skill:effstack Разберись, почему падает экспорт пустого списка. Без правок.
/skill:effstack Исправь экспорт пустого списка: нужен файл только с заголовками.
```

Для независимого ревью откройте **новую сессию** в том же проекте без истории
автора и передайте требование и базу сравнения:

```text
/skill:eff-review Проверь весь diff относительно HEAD. Пустой список должен дать файл только с заголовками.
```

Можно отдельно вызвать `/skill:eff-explore`, `/skill:eff-tdd` и `/skill:eff-verify`.
Скиллы задают инструкции агенту. Установка копирует `SKILL.md` и скрипты
в `.agents/skills/<имя>/`. Одинаковые файлы пропускаются. При конфликте
или симлинке установка останавливается до копирования. Сравните отличающиеся
файлы вручную. Для удаления уберите только добавленные каталоги после проверки
локальных изменений. [Сценарий пилота](docs/bugfix-pilot.md).

## Планирование фич с OpenSpec

Для обсуждения достаточно обычной установки. Чтобы оформлять изменения, используйте OpenSpec 2.x. В уже
инициализированном проекте повторять `openspec init` не нужно.

```sh
curl -fsSL https://raw.githubusercontent.com/effgenij/effstack/v0.4.0/install-skills.sh | sh -s -- . --with-schemas
openspec schema validate eff-lite
openspec schema validate eff
```

Флаг добавляет обе схемы в `openspec/schemas/` без смены схемы по умолчанию.
Для обновления добавьте `--update`. Установщик сохранит прежние версии
заменяемых файлов и выведет путь к резервной копии. Локальные правки автоматически
не объединяются. [Пошаговая инструкция](docs/installation.md#обновление).

```text
/skill:eff-plan Предложи варианты фильтра по статусу. Пока без файлов.
/skill:eff-tasks Разбей согласованное решение на задачи. Покажи черновик.
```

После согласования попросите оформить change. Для одной задачи без смены
контракта — `eff-lite` (proposal → specs → tasks), для зависимых задач или
смены контракта — `eff` (дополнительно design перед задачами). Пример ручного
старта: `openspec new change add-status-filter --schema eff-lite`. Попросите
агента продолжить этот же change. Реализация требует отдельного Apply.

## Как это должно работать

Для запроса «экспорт падает на пустом списке» агент проверяет ожидаемое
поведение, воспроизводит ошибку и после разрешения исправляет её с регрессионным
тестом. Заводить change для восстановления известного поведения не требуется.

Если запрос меняется на «запрети экспорт пустого списка», нужно согласовать
новое поведение. Агент предлагает решение, а не начинает обязательное интервью.
После согласования OpenSpec хранит требования, задачи и прогресс. Разрешение на
реализацию (Apply) даёт человек.

Точка входа — `effstack`. Повторяющиеся инженерные решения оформляем
как собственные скиллы с префиксом `eff-`. Механическую работу поручаем готовым
инструментам и небольшим скриптам, координацию — скиллу без своего движка стадий.

## Маршруты

| Входная задача | Процесс | OpenSpec |
| --- | --- | --- |
| Очевидная правка | TODO агента → правка → проверка diff и результата | Нет |
| Баг | При необходимости диагностика → RED → GREEN → Refactor → проверка и ревью | Обычно нет |
| Небольшая фича | Короткий план → согласование → change → Apply | `eff-lite` |
| Большая фича или изменение контракта | План → change с design и задачами → Apply | `eff` |

`eff-debug` исследует неясную причину, `eff-implement` ведёт одну
разрешённую задачу, а `eff-refactor` упрощает её diff. Для зависимых задач
`eff-orchestrate` использует доступные в окружении средства делегирования.
`eff-finish` сверяет проверки и разрешения, прежде чем завершать работу.
Оркестрация через Orca требует настроенного окружения.

## Прежняя установка схем Expec

Прежний `install.sh` устанавливает только схемы `matt` и
`matt-lite`. Им нужны внешние скиллы Matt Pocock. Для локального Bugfix
этот шаг пропустите.

Для установки из локального клона нужны Node.js ≥ 22.12 и OpenSpec 2.x.
Установите отдельно `grilling`, `domain-modeling`, `tdd` и `code-review` из
[mattpocock/skills](https://github.com/mattpocock/skills).

```sh
# В целевом проекте, если он ещё не настроен для OpenSpec:
openspec init --tools agents,pi --scope project --language ru

# Из каталога клона effstack:
sh install.sh /path/to/project --dry-run
sh install.sh /path/to/project
sh install.sh /path/to/project --check
```

Установщик ставит `schema: matt` вместо пустой или штатной `spec-driven`.
Чужую схему без `--force` не меняет. Подробности — в [инструкции Expec](docs/usage.md).

Экспериментальные `bugfix` и `expec-start` не поставляются. Их проверки частично
имитируют исполнение и не подтверждают работу агента. Почему мы отказались
от отдельного движка — в [ADR-0001](docs/adr/0001-openspec-state.md).

## Документы

- [ROADMAP.md](ROADMAP.md) — верхнеуровневый план развития.
- [docs/methodology.md](docs/methodology.md) — границы и принципы методологии.
- [docs/workflows.md](docs/workflows.md) — целевые процессы и точки решений.
- [docs/skills-planning-and-orchestration.md](docs/skills-planning-and-orchestration.md)
  — сравнение lplan, grilling, propose, orchestration и deterministic scripts.
- [docs/skills-audit.md](docs/skills-audit.md) — аудит внешних референсов.
- [docs/research.md](docs/research.md) — исследование OpenSpec, Pi и окружения.
- [docs/storage-map.md](docs/storage-map.md) — правила хранения артефактов.

## Разработка

Рабочая ветка — `develop`, стабильные точки помечаются тегами. Версия переходной
ветки указана в [VERSION](VERSION), история релизов — в [CHANGELOG.md](CHANGELOG.md).

Проверки без сети. Для скриптов нужен Python 3.9+, для двух последних команд — OpenSpec 2.x.

```sh
bash test/skills.test.sh
bash test/tools.test.sh
bash test/install.test.sh
bash test/feature.test.sh
```

## Лицензия

MIT, см. [LICENSE](LICENSE) и [CREDITS.md](CREDITS.md).
