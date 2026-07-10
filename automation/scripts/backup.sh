#!/bin/bash

# Backup simples com timestamp
BACKUP_DIR="/backups"
SOURCE_DIR="/home/user/Documents"
mkdir -p "$BACKUP_DIR"
FILE="$BACKUP_DIR/backup-$(date +%F-%H%M%S).tar.gz"

tar -czf "$FILE" "$SOURCE_DIR"
if [ $? -eq 0 ]; then
  echo "Backup criado: $FILE"
  exit 0
else
  echo "Erro ao criar backup" >&2
  exit 1
fi
