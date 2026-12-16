#!/usr/bin/env bash
#
# service-status.sh — verifica se serviços systemd estão ativos.
#
# Uso:
#   ./service-status.sh [--restart] serviço1 serviço2 ...
#
# Exemplos:
#   ./service-status.sh nginx ssh cron
#   sudo ./service-status.sh --restart nginx php8.3-fpm
#
# Retorno:
#   0 = todos ativos | 1 = algum serviço inativo

set -uo pipefail

RESTART=false
if [[ "${1:-}" == "--restart" ]]; then
  RESTART=true
  shift
fi

if [[ $# -eq 0 ]]; then
  echo "Uso: $0 [--restart] serviço1 serviço2 ..." >&2
  exit 2
fi

FAILED=0

for svc in "$@"; do
  if systemctl is-active --quiet "$svc"; then
    printf "%-25s [ OK ]\n" "$svc"
  else
    printf "%-25s [FALHA] (%s)\n" "$svc" "$(systemctl is-active "$svc")"
    FAILED=1

    if $RESTART; then
      echo "  -> tentando reiniciar $svc..."
      if systemctl restart "$svc" && systemctl is-active --quiet "$svc"; then
        echo "  -> $svc reiniciado com sucesso"
        logger -t service-status "$svc estava parado e foi reiniciado"
      else
        echo "  -> falha ao reiniciar $svc. Últimos logs:"
        journalctl -u "$svc" -n 10 --no-pager
      fi
    fi
  fi
done

exit "$FAILED"
