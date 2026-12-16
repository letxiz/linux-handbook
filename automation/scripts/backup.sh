#!/usr/bin/env bash
#
# backup.sh — cria um backup .tar.gz com data/hora e remove backups antigos.
#
# Uso:
#   ./backup.sh <diretório-origem> [diretório-destino] [dias-de-retenção]
#
# Exemplos:
#   ./backup.sh /var/www
#   ./backup.sh /home/user/Documents /backups 14
#
# Cron (todo dia às 02:00):
#   0 2 * * * /opt/scripts/backup.sh /var/www /backups 7 >> /var/log/backup.log 2>&1

set -euo pipefail

SOURCE_DIR="${1:-}"
BACKUP_DIR="${2:-/backups}"
RETENTION_DAYS="${3:-7}"

if [[ -z "$SOURCE_DIR" ]]; then
  echo "Uso: $0 <diretório-origem> [diretório-destino] [dias-de-retenção]" >&2
  exit 2
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Erro: diretório de origem não existe: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"

NAME="$(basename "$SOURCE_DIR")"
FILE="$BACKUP_DIR/${NAME}-$(date +%F-%H%M%S).tar.gz"

echo "[$(date '+%F %T')] Iniciando backup de $SOURCE_DIR"
tar -czf "$FILE" -C "$(dirname "$SOURCE_DIR")" "$NAME"

# Verifica a integridade do arquivo gerado
tar -tzf "$FILE" > /dev/null
echo "[$(date '+%F %T')] Backup criado: $FILE ($(du -h "$FILE" | cut -f1))"

# Remove backups mais antigos que RETENTION_DAYS
find "$BACKUP_DIR" -maxdepth 1 -type f -name "${NAME}-*.tar.gz" -mtime +"$RETENTION_DAYS" -print -delete

echo "[$(date '+%F %T')] Concluído."
