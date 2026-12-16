# Scripts Úteis

Scripts prontos para o dia a dia de administração, disponíveis na pasta [scripts/](scripts/).

---

## Scripts disponíveis

| Script | O que faz | Exemplo |
|--------|-----------|---------|
| [backup.sh](scripts/backup.sh) | Backup `.tar.gz` com data, verificação e retenção | `./backup.sh /var/www /backups 7` |
| [cleanup.sh](scripts/cleanup.sh) | Remove temporários antigos de `/tmp` e `/var/tmp` | `./cleanup.sh 7 --dry-run` |
| [disk-usage.sh](scripts/disk-usage.sh) | Uso de disco com alerta acima de um limite | `./disk-usage.sh 85` |
| [memory-check.sh](scripts/memory-check.sh) | Uso real de memória com alerta | `./memory-check.sh 90` |
| [service-status.sh](scripts/service-status.sh) | Verifica (e opcionalmente reinicia) serviços | `./service-status.sh --restart nginx` |
| [update-system.sh](scripts/update-system.sh) | Atualiza pacotes (apt ou dnf) | `sudo ./update-system.sh` |
| [system-report.sh](scripts/system-report.sh) | Resumo de saúde do servidor | `./system-report.sh` |

Todos usam códigos de saída padrão (`0` = ok, `1` = problema, `2` = uso incorreto), o que permite combiná-los com alertas e com o cron.

---

## Como usar

```bash
git clone https://github.com/letxiz/linux-handbook.git
cd linux-handbook/automation/scripts
chmod +x *.sh
./system-report.sh
```

Instalar para uso no sistema:

```bash
sudo mkdir -p /opt/scripts
sudo cp *.sh /opt/scripts/
```

Agendar no cron:

```text
0 2 * * *    /opt/scripts/backup.sh /var/www /backups 7 >> /var/log/backup.log 2>&1
*/10 * * * * /opt/scripts/disk-usage.sh 85 > /dev/null || logger -t disk "disco acima de 85%"
```

---

## Comandos rápidos (one-liners)

```bash
# Criar usuário com home e bash
sudo useradd -m -s /bin/bash novo_usuario && sudo passwd novo_usuario

# Portas abertas e processos
sudo ss -tulpn

# 10 maiores diretórios em /var
sudo du -h --max-depth=1 /var | sort -rh | head

# 10 maiores arquivos do sistema
sudo find / -xdev -type f -printf '%s %p\n' 2>/dev/null | sort -rn | head | awk '{printf "%.1f MB %s\n", $1/1024/1024, $2}'

# Uptime e carga
uptime

# Processos que mais consomem memória
ps aux --sort=-%mem | head

# Conexões por IP (detectar abuso)
ss -tn | awk 'NR>1 {split($5,a,":"); print a[1]}' | sort | uniq -c | sort -rn | head

# Renomear extensão de vários arquivos (.txt → .md)
for f in *.txt; do mv -- "$f" "${f%.txt}.md"; done

# Gerar senha aleatória
openssl rand -base64 24
```

---

## Modelo para novos scripts

```bash
#!/usr/bin/env bash
#
# nome.sh — descrição curta.
#
# Uso: ./nome.sh <argumento>

set -euo pipefail          # para em erros, variáveis indefinidas e falhas em pipes

log() { echo "[$(date '+%F %T')] $*"; }

if [[ $# -lt 1 ]]; then
  echo "Uso: $0 <argumento>" >&2
  exit 2
fi

log "Iniciando..."
# comandos aqui
log "Concluído."
```

Valide seus scripts com [ShellCheck](https://www.shellcheck.net/): `shellcheck script.sh`.
