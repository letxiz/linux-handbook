# Checklist de Solução de Problemas

Roteiros rápidos (runbooks) para os problemas mais comuns em servidores Linux. Siga os passos em ordem.

---

## Primeiros 60 segundos em um servidor

Ao acessar um servidor com problema, rode estes comandos para ter uma visão geral:

```bash
uptime                              # carga e há quanto tempo está ligado
free -h                             # memória e swap
df -h                               # espaço em disco
df -i                               # inodes
systemctl --failed                  # serviços com falha
ps aux --sort=-%cpu | head -n 6     # maiores consumidores de CPU
ps aux --sort=-%mem | head -n 6     # maiores consumidores de memória
sudo journalctl -p err -b --no-pager | tail -n 30   # erros desde o boot
sudo dmesg -T | tail -n 20          # kernel (OOM, disco, hardware)
sudo ss -tulpn                      # portas escutando
```

---

## 🐢 Servidor lento

1. **Carga**: `uptime` — load average maior que o número de núcleos (`nproc`) indica sobrecarga.
2. **CPU**: `top` (tecla `P`) — algum processo em 100%?
3. **Memória**: `free -h` — `available` baixo e swap alta indicam falta de RAM.
4. **Disco/I/O**: `iostat -x 2` ou `top` (coluna `wa` alta) — disco gargalo?
5. **Processos em estado `D`**: `ps aux | awk '$8 ~ /D/'` — esperando I/O.
6. **Logs**: `journalctl -p err --since "1 hour ago"`.

---

## 💾 Disco cheio

```bash
df -h                                          # qual partição?
sudo du -h --max-depth=1 / 2>/dev/null | sort -h   # qual pasta?
sudo du -h --max-depth=1 /var | sort -h
sudo find / -xdev -type f -size +500M -exec ls -lh {} \; 2>/dev/null
sudo lsof +L1                                  # arquivos apagados ainda abertos
```

Ações comuns:

```bash
sudo journalctl --vacuum-size=200M
sudo apt clean && sudo apt autoremove -y
sudo truncate -s 0 /var/log/arquivo-gigante.log
```

Veja [disk-monitoring.md](../monitoring/disk-monitoring.md).

---

## 🧠 Falta de memória / processo morto sem motivo

```bash
free -h
ps aux --sort=-%mem | head
sudo dmesg -T | grep -i -E "killed process|out of memory"
sudo journalctl -k | grep -i oom
```

Se aparecer `Out of memory: Killed process`, o **OOM Killer** encerrou um processo. Soluções: ajustar limites da aplicação, adicionar RAM ou swap.

Criar swap de 2 GB:

```bash
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
```

---

## ⚙️ Serviço não sobe

```bash
systemctl status nginx
journalctl -u nginx -n 100 --no-pager
sudo nginx -t                    # testar configuração (cada serviço tem o seu)
sudo ss -tulpn | grep :80        # porta já em uso por outro processo?
ls -l /var/www /var/log/nginx    # permissões corretas?
```

Testes de configuração comuns:

| Serviço | Comando |
|---------|---------|
| Nginx | `sudo nginx -t` |
| Apache | `sudo apachectl configtest` |
| SSH | `sudo sshd -t` |
| PHP-FPM | `sudo php-fpm8.3 -t` (ajuste a versão) |

---

## 🌐 Site ou serviço inacessível

Do servidor para fora (trabalhe de dentro para fora):

```bash
systemctl status nginx                          # 1. serviço está rodando?
sudo ss -tulpn | grep -E ':80|:443'             # 2. porta está escutando? Em qual IP?
curl -I http://localhost                        # 3. responde localmente?
sudo ufw status                                 # 4. firewall bloqueando?
```

Do seu computador para o servidor:

```bash
ping servidor.com                               # host responde?
dig +short servidor.com                         # DNS aponta para o IP certo?
nc -zv servidor.com 443                         # porta acessível?
curl -vI https://servidor.com                   # resposta HTTP / certificado
```

---

## 🔐 Não consigo acessar via SSH

```bash
ssh -v usuario@servidor            # modo detalhado: mostra onde falha
nc -zv servidor 22                 # porta aberta?
```

No servidor (via console):

```bash
systemctl status ssh               # ou sshd
sudo sshd -t                       # configuração válida?
sudo tail -n 50 /var/log/auth.log  # motivo da recusa
ls -ld ~/.ssh && ls -l ~/.ssh/authorized_keys   # 700 e 600
sudo fail2ban-client status sshd   # seu IP foi banido?
```

---

## 🚫 "Permission denied"

```bash
ls -l arquivo                      # dono, grupo e permissões
namei -l /caminho/completo/arquivo # permissões de cada diretório do caminho
id                                 # seus grupos
sudo -l                            # o que você pode fazer com sudo
```

Lembre-se: para acessar um arquivo é preciso permissão `x` em **todos** os diretórios do caminho.

---

## 🕐 Hora errada

```bash
timedatectl
sudo timedatectl set-timezone America/Sao_Paulo
sudo timedatectl set-ntp true
```

---

## Depois de resolver

- Documente a causa e a solução
- Pense em um alerta ou script que detecte o problema antes (veja [monitoring-scripts.md](../automation/monitoring-scripts.md))
