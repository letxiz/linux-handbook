#!/usr/bin/env bash
#
# memory-check.sh — mostra o uso de memória e alerta acima de um limite.
#
# Uso:
#   ./memory-check.sh [limite-em-%]
#
# Retorno:
#   0 = ok | 1 = memória acima do limite

set -euo pipefail

THRESHOLD="${1:-90}"

free -h
echo

# Usa a coluna "available" (memória realmente disponível, considerando cache)
read -r total available < <(free -m | awk '/^Mem:/ {print $2, $7}')
used_percent=$(( (total - available) * 100 / total ))

echo "Uso real de memória: ${used_percent}% (disponível: ${available} MB de ${total} MB)"

if (( used_percent >= THRESHOLD )); then
  echo "ALERTA: uso de memória acima de ${THRESHOLD}%"
  echo
  echo "Processos que mais consomem memória:"
  ps aux --sort=-%mem | head -n 6
  exit 1
fi

echo "OK"
