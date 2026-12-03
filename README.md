# router-agent

Агент для OpenWrt: раз в ~15 минут проверяет доступность списка серверов
(TCP, TLS с SNI и страница-заглушка ноды) прямо с линии провайдера, мимо туннелей, и отправляет
результат коллектору. Один статический бинарь, пакеты и конфиги роутера
не трогает.

## Установка

```sh
wget -qO- https://raw.githubusercontent.com/alexrosette/aga/main/install.sh | sh
```

Повторный запуск — обновление. Логи: `logread -e router-agent`.
Удалить: `/usr/bin/router-agent uninstall`.

Поддерживается aarch64 (MediaTek Filogic и т.п.).
