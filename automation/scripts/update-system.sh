#!/usr/bin/env bash
#
# update-system.sh — atualiza pacotes (Debian/Ubuntu ou Fedora/RHEL).
#
# Uso:
#   sudo ./update-system.sh

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Execute como root: sudo $0" >&2
  exit 1
fi

echo "[$(date '+%F %T')] Iniciando atualização"

if command -v apt-get >/dev/null; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update
  apt-get upgrade -y
  apt-get autoremove -y
  apt-get clean
elif command -v dnf >/dev/null; then
  dnf upgrade -y
  dnf autoremove -y
else
  echo "Gerenciador de pacotes não suportado" >&2
  exit 1
fi

if [[ -f /var/run/reboot-required ]]; then
  echo "Atenção: é necessário reiniciar o sistema."
fi

echo "[$(date '+%F %T')] Atualização concluída"
