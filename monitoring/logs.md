# Logs no Linux

Logs registram o que acontece no sistema e nas aplicações. São a primeira fonte de informação quando algo dá errado.

Existem duas fontes principais:

- **Arquivos de texto** em `/var/log/`
- **journald** (systemd), consultado com `journalctl`

---

## Onde ficam os logs

| Arquivo | Conteúdo |
|---------|----------|
| `/var/log/syslog` | Log geral (Debian/Ubuntu) |
| `/var/log/messages` | Log geral (RHEL/Fedora) |
| `/var/log/auth.log` | Logins, `sudo`, SSH (Debian/Ubuntu) |
| `/var/log/secure` | Logins, `sudo`, SSH (RHEL/Fedora) |
| `/var/log/kern.log` | Mensagens do kernel |
| `/var/log/dpkg.log` / `apt/history.log` | Pacotes instalados/removidos |
| `/var/log/nginx/` | `access.log` e `error.log` do Nginx |
| `/var/log/apache2/` | Logs do Apache |

---

## Lendo arquivos de log

```bash
sudo tail -n 100 /var/log/syslog         # últimas 100 linhas
sudo tail -f /var/log/syslog             # acompanhar em tempo real
sudo tail -F /var/log/nginx/error.log    # continua mesmo após rotação
sudo less /var/log/syslog                # navegar (/ busca, G fim, q sai)
zcat /var/log/syslog.2.gz | less         # logs antigos compactados
```

---

## Filtrando com `grep`

```bash
sudo grep -i error /var/log/syslog
sudo grep -i "failed password" /var/log/auth.log
sudo grep -c " 500 " /var/log/nginx/access.log      # conta erros 500
sudo zgrep -i error /var/log/syslog*.gz             # busca nos compactados
```

Combinações úteis:

```bash
# IPs com mais tentativas de login falhas
sudo grep "Failed password" /var/log/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head

# IPs que mais acessam o Nginx
awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head

# Acompanhar só erros em tempo real
sudo tail -f /var/log/syslog | grep -i --line-buffered error
```

---

## `journalctl` (systemd)

```bash
journalctl -xe                       # últimos eventos com explicação
journalctl -f                        # tempo real (todo o sistema)
journalctl -u nginx                  # por serviço
journalctl -u nginx -f               # serviço em tempo real
journalctl -b                        # desde o último boot
journalctl -b -1                     # boot anterior (útil após travamento)
journalctl -p err                    # só erros (emerg, alert, crit, err)
journalctl --since "2026-01-10 08:00" --until "2026-01-10 09:00"
journalctl --since "30 min ago"
journalctl -k                        # mensagens do kernel
journalctl -n 50 --no-pager          # últimas 50 linhas, sem paginação
```

Manutenção:

```bash
journalctl --disk-usage
sudo journalctl --vacuum-time=14d    # mantém só 14 dias
sudo journalctl --vacuum-size=500M   # limita o tamanho total
```

---

## Mensagens do kernel

```bash
sudo dmesg -T | tail -n 50           # com data legível
sudo dmesg -T | grep -i -E "error|fail|oom"
```

Útil para problemas de hardware, disco e o **OOM Killer** (processos mortos por falta de memória).

---

## Logins e acessos

```bash
last                 # últimos logins
last -n 10
lastb                # tentativas falhas (requer sudo)
who                  # quem está logado agora
w                    # quem está logado e o que está fazendo
```

---

## Rotação de logs (`logrotate`)

O `logrotate` compacta e remove logs antigos automaticamente. Configurações em `/etc/logrotate.d/`.

Exemplo `/etc/logrotate.d/minha-app`:

```text
/var/log/minha-app/*.log {
    daily
    rotate 14
    compress
    delaycompress
    missingok
    notifempty
    copytruncate
}
```

Testar sem aplicar:

```bash
sudo logrotate -d /etc/logrotate.d/minha-app
```

---

## Escrevendo no log a partir de scripts

```bash
logger "backup concluído com sucesso"
logger -t backup -p user.err "falha no backup"
journalctl -t backup
```

---

## Resumo

- `tail -f` → acompanhar arquivos de log
- `grep -i error` → filtrar
- `journalctl -u servico -f` → logs de serviços systemd
- `journalctl -p err -b` → erros desde o boot
- `dmesg -T` → kernel e hardware
- `logrotate` → evitar que logs encham o disco
