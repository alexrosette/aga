#!/bin/sh
# router-agent на OpenWrt одной командой:
#   wget -qO- https://raw.githubusercontent.com/alexrosette/aga/main/install.sh | sh
# Качает бинарь под архитектуру роутера и запускает `router-agent install`:
# тот кладёт себя в /usr/bin, ставит procd-сервис с автозапуском и стартует.
# Повторный запуск = обновление. Снести: /usr/bin/router-agent uninstall
set -e

BASE="https://raw.githubusercontent.com/alexrosette/aga/main"

case "$(uname -m)" in
	aarch64|arm64) BIN=router-agent-aarch64 ;;
	*) echo "router-agent: архитектура $(uname -m) пока не поддерживается" >&2; exit 1 ;;
esac

TMP="/tmp/router-agent.$$"
trap 'rm -f "$TMP"' EXIT

echo "router-agent: качаю $BIN"
if command -v curl >/dev/null 2>&1; then
	curl -fsSL "$BASE/$BIN" -o "$TMP"
else
	wget -qO "$TMP" "$BASE/$BIN"
fi
chmod +x "$TMP"
"$TMP" install
