# 0010. CI: один job lint вместо lint и check

- Статус: принято
- Дата: 22.11.2026

## Контекст

В [roadmap.md, этап 1](../roadmap.md#этап-1-ci-и-рабочий-процесс-на-github),
изначально было два job: `lint` и `check` с `ansible-playbook
playbooks/site.yml --syntax-check`.

## Решение

В [ansible-ci.yml](../../.github/workflows/ansible-ci.yml) один job `lint` с
шагами yamllint и ansible-lint с профилем `production`. Отдельного job
`check` нет.

- ansible-lint сам прогоняет syntax-check для каждого найденного плейбука
  до остальных правил: правило `syntax-check` с тегами `core` и
  `unskippable`, входит даже в профиль `min`. Проверено: опечатка в имени
  модуля даёт `syntax-check[unknown-module]` без отдельного запуска
  `ansible-playbook`. Job `check` повторял бы эту проверку.
- Граница между jobs: один job отвечает на один вопрос. yamllint и
  ansible-lint отвечают на один вопрос («хорошо ли написано и запустится
  ли»), поэтому это шаги одного job. Каждый job поднимает новый раннер и
  заново делает checkout, ставит инструменты и коллекции, дробить дальше
  дорого.

## Последствия

В Ruleset один обязательный status check вместо двух, `needs` в этом
workflow не используется.

## Когда пересмотреть

Когда появится job с другим вопросом: проверка идемпотентности в контейнере
(Molecule) или `--check` на self-hosted runner в этапе 9. `needs` работает
только внутри одного workflow, поэтому такой job связывается с `lint` через
`needs`, только если живёт в том же файле.
