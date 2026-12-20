# ДЗ 3 · Сквозной пайплайн

## Занятие 1

- Шаг 0 — [репозиторий на GitHub](шаг1.png)
- Шаг 1 — [Ruff и 4 теста прошли локально](lesson2/local.png)
- Шаг 2 — [lint и тесты в Actions](шаг2.png)
- Шаг 3 — [сборка Docker](шаг3.png)
- Шаг 4 — [ошибка Trivy](шаг4v2.png) → [успешная проверка](шаг4.png)
- Шаг 5 — [публикация в GHCR](шаг5.png) и [список тегов](lesson2/tags.png)
- Шаг 6 — [JCR и PostgreSQL работают](lesson2/containers.png), [docker-ghcr подключён к docker](lesson2/jcr.png), скачивание через JCR заблокировано до принятия EULA
- Шаг 7 — [контейнер запущен через Compose](lesson2/test01.png), образ получен напрямую из GHCR

## Занятие 2

- Task 1 — [Docker до кэша 54 с](lesson2/cold.png), [после 38 с](lesson2/cached.png), [pip и BuildKit](../.github/workflows/ci.yml#L22-L71) повторно используют зависимости, отдельный push отправляет уже проверенный образ
- Task 2 — [metadata-action](../.github/workflows/ci.yml#L53-L62) создал [теги GHCR](lesson2/tags.png), [приложение вернуло 0.1.0](lesson2/test01.png)
- Task 3 — для [51 находки Debian](lesson2/high.png) нет готового исправления, после фильтра осталась [CVE-2025-47273 в setuptools 70.3.0](lesson2/fix.png), исправленная в 78.1.1 — [убрал pip со встроенным setuptools из образа](../app/Dockerfile), [исключений нет](../.trivyignore)
- Task 4 — [отступ Ruff](https://github.com/maximyte/pipeline-lab/actions/runs/50666819294) → выровнял шаг, [DEMO-APP](https://github.com/maximyte/pipeline-lab/actions/runs/50666862109) → нижний регистр, [ошибка push](https://github.com/maximyte/pipeline-lab/actions/runs/50666942937) → добавил вход в GHCR и [проверил запуск](lesson2/debug.png)
- Task 5 — [smoke](../.github/workflows/ci.yml#L93) обнаружил [HTTP 500](lesson2/smoke-red.png), после исправления [health и версия совпали](lesson2/smoke-green.png)
- Task 6 — [promotion](../scripts/promote.sh) копирует проверенный образ из staging в release без пересборки, [деплой](../docker-compose.deploy.yml) настроен на release, выполнение через JCR заблокировано EULA
- Task 7 — [откат с 1.0.1 на 1.0.0](lesson2/rollback.png) через [Compose и GHCR](lesson2/direct.yml) занял 2,64 с против [86 с на выпуск](https://github.com/maximyte/pipeline-lab/actions/runs/50667922390), без реестра пришлось бы пересобирать образ, latest меняется и не гарантирует прежнюю версию
- Task 8 — [main](lesson2/main.png), [v1.0.0](lesson2/tag100.png) и [v1.0.1](lesson2/tag101.png) прошли CI, [проверены файлы](lesson2/files.png) и [откат](lesson2/rollback.png), полный цикл через release не подтверждён

Снимки терминала собраны из вывода команд и журналов GitHub Actions
