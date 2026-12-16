# Serviços com systemd

A maioria das distribuições modernas (Ubuntu, Debian, Fedora, RHEL, Arch) usa o **systemd** para gerenciar serviços (daemons) como `nginx`, `ssh`, `mysql` e `cron`.

A ferramenta principal é o `systemctl`.

---

## Comandos do dia a dia

```bash
systemctl status nginx          # estado, PID e últimas linhas de log
sudo systemctl start nginx      # iniciar
sudo systemctl stop nginx       # parar
sudo systemctl restart nginx    # reiniciar
sudo systemctl reload nginx     # recarregar config sem derrubar conexões
sudo systemctl enable nginx     # iniciar automaticamente no boot
sudo systemctl disable nginx    # não iniciar no boot
sudo systemctl enable --now nginx   # habilitar e iniciar de uma vez
```

> No Ubuntu, o serviço SSH se chama `ssh`; em RHEL/Fedora, `sshd`.

---

## Verificações rápidas (ótimas para scripts)

```bash
systemctl is-active nginx       # active / inactive / failed
systemctl is-enabled nginx      # enabled / disabled
systemctl is-failed nginx
```

Exemplo em script:

```bash
if ! systemctl is-active --quiet nginx; then
  echo "nginx parado, reiniciando..."
  sudo systemctl restart nginx
fi
```

---

## Listando serviços

```bash
systemctl list-units --type=service                   # serviços carregados
systemctl list-units --type=service --state=running   # em execução
systemctl --failed                                    # serviços com falha
systemctl list-unit-files --type=service              # instalados + status de boot
```

---

## Logs de um serviço

```bash
journalctl -u nginx                 # todos os logs do serviço
journalctl -u nginx -f              # acompanhar em tempo real
journalctl -u nginx --since "1 hour ago"
journalctl -u nginx -n 50 --no-pager
```

Veja mais em [logs.md](logs.md).

---

## Arquivos de unidade

```bash
systemctl cat nginx                 # mostra o arquivo .service
sudo systemctl edit nginx           # cria override sem editar o original
sudo systemctl daemon-reload        # obrigatório após alterar arquivos .service
```

Locais comuns:

- `/lib/systemd/system/` — unidades instaladas por pacotes
- `/etc/systemd/system/` — unidades criadas ou customizadas pelo administrador

### Criando um serviço próprio

`/etc/systemd/system/minha-app.service`:

```ini
[Unit]
Description=Minha aplicação
After=network.target

[Service]
User=app
WorkingDirectory=/opt/minha-app
ExecStart=/opt/minha-app/start.sh
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now minha-app
systemctl status minha-app
```

---

## Sistema

```bash
sudo systemctl reboot
sudo systemctl poweroff
systemd-analyze blame        # o que mais demora no boot
uptime                       # há quanto tempo o sistema está ligado
```

---

## Fluxo de diagnóstico de serviço

1. `systemctl status servico` — está rodando? qual o erro?
2. `journalctl -u servico -n 100 --no-pager` — logs detalhados
3. Testar a configuração (ex.: `nginx -t`, `apachectl configtest`, `sshd -t`)
4. `sudo systemctl restart servico`
5. `ss -tulpn | grep porta` — a porta está escutando?

---

## Resumo

- `status`, `start`, `stop`, `restart`, `reload`
- `enable --now` para iniciar e manter no boot
- `systemctl --failed` para ver o que quebrou
- `journalctl -u servico -f` para acompanhar logs
- `daemon-reload` após editar unidades
