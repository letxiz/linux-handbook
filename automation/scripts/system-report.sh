#!/usr/bin/env bash
#
# system-report.sh — resumo rápido da saúde do servidor
# ("primeiros 60 segundos" ao acessar uma máquina).
#
# Uso:
#   ./system-report.sh

set -uo pipefail

section() { printf "\n==== %s ====\n" "$1"; }

section "Sistema"
echo "Host:     $(hostname)"
echo "Kernel:   $(uname -r)"
[[ -r /etc/os-release ]] && echo "SO:       $(. /etc/os-release && echo "$PRETTY_NAME")"
echo "Uptime:   $(uptime -p 2>/dev/null || uptime)"
echo "Carga:    $(cut -d' ' -f1-3 /proc/loadavg) (1, 5, 15 min)"
echo "Núcleos:  $(nproc)"

section "Memória"
free -h

section "Disco"
df -h -x tmpfs -x devtmpfs -x squashfs -x overlay

section "Top 5 processos por CPU"
ps aux --sort=-%cpu | head -n 6

section "Top 5 processos por memória"
ps aux --sort=-%mem | head -n 6

section "Serviços com falha"
systemctl --failed --no-legend --no-pager || true

section "Portas escutando"
ss -tuln | head -n 20

section "Últimos logins"
last -n 5 2>/dev/null || true
