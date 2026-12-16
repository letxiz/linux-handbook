# Portas, Conexões e Firewall

---

## Resumo rápido

| Comando | Para que serve |
|---------|----------------|
| `ss -tulpn` | Portas abertas e qual processo escuta |
| `ss -tn` | Conexões TCP estabelecidas |
| `lsof -i :80` | Quem está usando a porta 80 |
| `nc -zv host porta` | Testar se uma porta remota está aberta |
| `ufw` | Firewall simples (Ubuntu) |
| `firewall-cmd` | Firewall (RHEL/Fedora) |

---

## `ss` — sockets e portas

```bash
sudo ss -tulpn             # t=TCP u=UDP l=escutando p=processo n=numérico
sudo ss -tulpn | grep :80  # quem escuta na porta 80
ss -tn                     # conexões TCP ativas
ss -tn state established '( dport = :443 )'
ss -s                      # estatísticas resumidas
```

Interpretando o endereço local:

- `0.0.0.0:80` ou `*:80` → aceita conexões de qualquer interface
- `127.0.0.1:3306` → apenas local (não acessível de fora)

> `netstat -tulpn` (pacote `net-tools`) faz o mesmo, mas é considerado legado.

---

## `lsof` — processos usando portas

```bash
sudo lsof -i :8080
sudo lsof -i -P -n | grep LISTEN
```

Liberar uma porta presa:

```bash
sudo lsof -t -i :8080 | xargs -r kill
# ou
sudo fuser -k 8080/tcp
```

---

## Testando portas remotas

```bash
nc -zv servidor.com 22         # porta 22 aberta?
nc -zv servidor.com 80-90      # faixa de portas
timeout 3 bash -c '</dev/tcp/servidor.com/443' && echo aberta || echo fechada
telnet servidor.com 25
```

---

## Firewall — UFW (Ubuntu/Debian)

```bash
sudo ufw status verbose
sudo ufw allow OpenSSH          # libere o SSH ANTES de ativar!
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow from 192.168.0.0/24 to any port 3306
sudo ufw deny 23
sudo ufw enable
sudo ufw status numbered
sudo ufw delete 3               # remove a regra nº 3
```

> ⚠️ Em servidores remotos, ativar o firewall sem liberar o SSH tranca você para fora.

---

## Firewall — firewalld (RHEL/Fedora/Rocky)

```bash
sudo firewall-cmd --state
sudo firewall-cmd --list-all
sudo firewall-cmd --add-service=http --permanent
sudo firewall-cmd --add-port=8080/tcp --permanent
sudo firewall-cmd --reload
```

---

## Portas comuns

| Porta | Serviço |
|-------|---------|
| 22 | SSH |
| 25 / 587 | SMTP |
| 53 | DNS |
| 80 / 443 | HTTP / HTTPS |
| 3306 | MySQL / MariaDB |
| 5432 | PostgreSQL |
| 6379 | Redis |
| 27017 | MongoDB |

---

## Resumo

- `sudo ss -tulpn` → o que está escutando
- `lsof -i :porta` → qual processo usa a porta
- `nc -zv host porta` → testar porta remota
- Libere o SSH antes de ativar o firewall
