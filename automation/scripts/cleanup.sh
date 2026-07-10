#!/bin/bash

# Limpa arquivos temporários mais antigos que X dias
DAYS=7
TARGET_DIRS=("/tmp" "/var/tmp")

for d in "${TARGET_DIRS[@]}"; do
  if [ -d "$d" ]; then
    find "$d" -type f -mtime +$DAYS -print -delete
  fi
done

# Ajuste DAYS conforme necessidade
