# История версий

## 0.2.0

- Expec переименован в effstack. Новый адрес: [effgenij/effstack](https://github.com/effgenij/effstack).
- Локальный Bugfix для Pi: пять англоязычных скиллов `effstack`, `eff-explore`,
  `eff-tdd`, `eff-verify` и `eff-review`. Установка из клона:
  `sh install-skills.sh /path/to/project`. Коллекции Matt и OpenSpec не требуются.
- Сохранён установщик схем `matt` и `matt-lite`. Переменные `EFFSTACK_HOME`,
  `EFFSTACK_REPO` и `EFFSTACK_REF` имеют приоритет над прежними `EXpec_*`.
- Исправлено создание каталога схем при `install.sh --dry-run`.

## 0.1.2

- `docs/usage.md` — инструкция «как это работает после установки»: выбор
  маршрута, прямой маршрут, `matt-lite` и `matt` пошагово, имплементация,
  PR/мерж/архив, эскалация, состояние, продолжение в другой сессии,
  метарепозиторий, разбор частых сбоев.

## 0.1.1

- Установщик проверяет скиллы Matt во всех возможных местах: проектные
  `.agents/skills`, `.claude/skills`, `.codex/skills`, `.cursor/skills`,
  `.pi/skills` и глобальные те же плюс `~/.pi/agent/skills`. Симлинки
  учитываются. Нет обязательного скилла — ошибка и готовая команда установки.
- Новые флаги: `--check` (только проверка, без записи) и `--no-skills`.
- `EXpec_HOME` подменяет домашний каталог для проверки глобальных скиллов.
- Тест покрывает проверку скиллов, `--check` и симлинки.

## 0.1.0

Первая версия: установщик и две схемы.

- `schemas/matt` — полный маршрут: `proposal` → дельты → `design` → `tasks` →
  apply. `design` требует дельты, чтобы решения опирались на согласованное
  поведение.
- `schemas/matt-lite` — короткий маршрут: `proposal` → дельты → `tasks` (одна
  задача). Эскалация в `matt` правкой `schema:` в `.openspec.yaml`.
- `install.sh` — копирует схемы, ставит `schema: matt`, валидирует; `--dry-run`,
  `--force`, работает из клона и по сети.
- `test/install.test.sh` — смоук-тест: установка, идемпотентность, `--force`,
  `--dry-run`, отказ вне openspec-проекта.
- Документы: `docs/workflow-design.md` (процесс), `docs/storage-map.md` (что где
  хранить), `docs/research.md` (исследование), `docs/skills-audit.md` (аудит 100
  скиллов и автоматизации).
