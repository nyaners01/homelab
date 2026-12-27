# 0007. Роль offsite расширяет homelab-backup.service через drop-in

- Статус: принято
- Дата: 01.11.2026

## Контекст

Отправка в облако должна начинаться после успешного локального бэкапа, но
роль `backup` не должна знать об облаке, см.
[0004](0004-separate-offsite-role.md).

## Решение

Отправку запускает systemd: роль `offsite` кладёт drop-in
`/etc/systemd/system/homelab-backup.service.d/homelab-offsite.conf` со строкой
`OnSuccess=` на свою службу.

## Последствия

Сам юнит `homelab-backup.service` и роль `backup` не меняются.
