#!/usr/bin/env bash
#
# disk-usage.sh — mostra o uso de disco e alerta partições acima de um limite.
#
# Uso:
#   ./disk-usage.sh [limite-em-%]
#
# Retorno:
#   0 = tudo ok | 1 = alguma partição acima do limite
#
# Exemplo:
#   ./disk-usage.sh 80

set -euo pipefail

THRESHOLD="${1:-85}"
ALERT=0

df -h -x tmpfs -x devtmpfs -x squashfs -x overlay
echo

while read -r usage mount; do
  percent="${usage%\%}"
  if (( percent >= THRESHOLD )); then
    echo "ALERTA: $mount está com ${percent}% de uso (limite: ${THRESHOLD}%)"
    ALERT=1
  fi
done < <(df -P -x tmpfs -x devtmpfs -x squashfs -x overlay | awk 'NR>1 {print $5, $6}')

if (( ALERT == 0 )); then
  echo "OK: todas as partições abaixo de ${THRESHOLD}%"
fi

exit "$ALERT"
