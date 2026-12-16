#!/usr/bin/env bash
#
# cleanup.sh — remove arquivos temporários mais antigos que N dias.
#
# Uso:
#   ./cleanup.sh [dias] [--dry-run]
#
# Exemplos:
#   ./cleanup.sh              # remove arquivos com mais de 7 dias
#   ./cleanup.sh 3 --dry-run  # apenas lista o que seria removido

set -euo pipefail

DAYS="${1:-7}"
DRY_RUN="${2:-}"
TARGET_DIRS=("/tmp" "/var/tmp")

if ! [[ "$DAYS" =~ ^[0-9]+$ ]]; then
  echo "Erro: informe o número de dias (ex.: $0 7)" >&2
  exit 2
fi

for dir in "${TARGET_DIRS[@]}"; do
  [[ -d "$dir" ]] || continue
  echo "== $dir (arquivos com mais de $DAYS dias) =="

  if [[ "$DRY_RUN" == "--dry-run" ]]; then
    find "$dir" -xdev -type f -mtime +"$DAYS" -print || true
  else
    find "$dir" -xdev -type f -mtime +"$DAYS" -print -delete || true
  fi
done
