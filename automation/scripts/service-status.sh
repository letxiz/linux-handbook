#!/bin/bash

# Verifica status de serviços fornecidos como argumento
if [ $# -eq 0 ]; then
  echo "Uso: $0 service1 service2 ..."
  exit 2
fi

for svc in "$@"; do
  echo "--- $svc ---"
  systemctl status "$svc" --no-pager || true
done
