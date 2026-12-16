# Cron e Agendamento de Tarefas

## O que é Cron

Cron é o serviço de agendamento tradicional em sistemas Unix/Linux que executa comandos ou scripts em horários programados.

---

## `crontab`

```bash
crontab -e            # edita os crons do usuário atual
crontab -l            # lista os crons do usuário
crontab -r            # remove TODOS os crons do usuário (cuidado!)
sudo crontab -e       # crons do root
sudo crontab -u www-data -l   # crons de outro usuário
```

> Dica: faça backup antes de mexer: `crontab -l > ~/crontab.bak`

---

## Sintaxe

```text
# ┌────────── minuto (0 - 59)
# │ ┌──────── hora (0 - 23)
# │ │ ┌────── dia do mês (1 - 31)
# │ │ │ ┌──── mês (1 - 12)
# │ │ │ │ ┌── dia da semana (0 - 7) (0 ou 7 = domingo)
# │ │ │ │ │
# * * * * * comando a executar
```

| Símbolo | Significado | Exemplo |
|---------|-------------|---------|
| `*` | qualquer valor | `* * * * *` → todo minuto |
| `,` | lista | `0 8,12,18 * * *` → 8h, 12h e 18h |
| `-` | intervalo | `0 9-17 * * 1-5` → de hora em hora, 9h–17h, seg–sex |
| `/` | a cada | `*/15 * * * *` → a cada 15 minutos |

---

## Exemplos comuns

| Expressão | Quando executa |
|-----------|----------------|
| `*/5 * * * *` | a cada 5 minutos |
| `0 * * * *` | a cada hora (minuto 0) |
| `30 3 * * *` | todo dia às 03:30 |
| `0 2 * * 0` | todo domingo às 02:00 |
| `0 6 * * 1-5` | dias úteis às 06:00 |
| `0 0 1 * *` | todo dia 1º do mês à meia-noite |
| `@reboot` | ao iniciar o sistema |
| `@daily` | uma vez por dia (00:00) |
| `@weekly` / `@monthly` | uma vez por semana / mês |

Exemplo real com log:

```text
0 2 * * * /opt/scripts/backup.sh /var/www /backups 7 >> /var/log/backup.log 2>&1
*/10 * * * * /opt/scripts/service-status.sh --restart nginx >> /var/log/service-status.log 2>&1
```

> Use [crontab.guru](https://crontab.guru) para validar expressões.

---

## Diretórios do sistema

Scripts colocados nestes diretórios são executados automaticamente (sem extensão `.sh` no nome em Debian/Ubuntu):

- `/etc/cron.hourly/`
- `/etc/cron.daily/`
- `/etc/cron.weekly/`
- `/etc/cron.monthly/`
- `/etc/cron.d/` — arquivos no formato crontab, **com** o campo de usuário:

```text
# /etc/cron.d/backup
0 2 * * * root /opt/scripts/backup.sh /var/www
```

---

## Evitando execuções simultâneas

Se um job demorar mais que o intervalo, use `flock`:

```text
*/5 * * * * flock -n /tmp/sync.lock /opt/scripts/sync.sh
```

---

## Verificando se o cron rodou

```bash
grep CRON /var/log/syslog | tail          # Debian/Ubuntu
journalctl -u cron --since today          # ou -u crond em RHEL/Fedora
systemctl status cron
```

---

## Alternativa moderna: systemd timers

Timers têm logs no `journalctl`, dependências e recuperam execuções perdidas.

`/etc/systemd/system/backup.service`:

```ini
[Unit]
Description=Backup diário

[Service]
Type=oneshot
ExecStart=/opt/scripts/backup.sh /var/www /backups 7
```

`/etc/systemd/system/backup.timer`:

```ini
[Unit]
Description=Executa o backup todo dia às 02:00

[Timer]
OnCalendar=*-*-* 02:00:00
Persistent=true

[Install]
WantedBy=timers.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now backup.timer
systemctl list-timers
journalctl -u backup.service
```

---

## Tarefas únicas: `at`

```bash
echo "/opt/scripts/backup.sh /var/www" | at 23:00
at now + 30 minutes
atq        # lista tarefas agendadas
atrm 3     # remove a tarefa 3
```

---

## Boas práticas

- Use **caminhos absolutos** (o cron roda com `PATH` reduzido)
- Registre saída e erros (`>> /var/log/meu-script.log 2>&1`)
- Teste o script manualmente antes de agendar
- Defina variáveis necessárias no topo do crontab (`PATH=`, `MAILTO=`)
- Lembre que `%` precisa ser escapado (`\%`) dentro do crontab: `date +\%F`
- Use `flock` para evitar execuções sobrepostas
