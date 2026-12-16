# SSH — Segurança

Boas práticas para proteger o acesso SSH de servidores.

---

## 1. Use autenticação por chave

Prefira chaves SSH a senhas, protegidas por **passphrase**. Veja [ssh-keys.md](ssh-keys.md).

---

## 2. Ajuste o `sshd_config`

Arquivo: `/etc/ssh/sshd_config` (ou arquivos em `/etc/ssh/sshd_config.d/`).

```text
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3
AllowUsers deploy admin
```

> Em versões antigas do OpenSSH, a opção `KbdInteractiveAuthentication` se chama `ChallengeResponseAuthentication`.

Aplicando com segurança:

```bash
sudo sshd -t                     # valida a sintaxe
sudo systemctl reload ssh        # ou sshd (RHEL/Fedora)
```

> ⚠️ **Mantenha a sessão atual aberta** e teste o login em um **novo terminal** antes de sair. Assim, se algo der errado, você ainda tem acesso para corrigir.

---

## 3. Bloqueie força bruta com `fail2ban`

```bash
sudo apt install fail2ban
sudo systemctl enable --now fail2ban
sudo fail2ban-client status sshd             # IPs banidos
sudo fail2ban-client set sshd unbanip 1.2.3.4
```

---

## 4. Restrinja no firewall

```bash
sudo ufw allow from 203.0.113.0/24 to any port 22 proto tcp
sudo ufw limit OpenSSH          # limita tentativas por IP
```

---

## 5. Monitore os acessos

```bash
sudo grep "Accepted" /var/log/auth.log | tail       # logins bem-sucedidos
sudo grep "Failed password" /var/log/auth.log | tail
sudo journalctl -u ssh --since today
last -n 20
```

---

## 6. Mantenha o OpenSSH atualizado

```bash
sudo apt update && sudo apt install --only-upgrade openssh-server
ssh -V
```

---

## 7. Outras medidas

- Alterar a porta (`Port 2222`) reduz ruído de bots, mas **não** substitui as medidas acima
- Use `ProxyJump` com um bastion em vez de expor todos os servidores
- Remova chaves antigas de `~/.ssh/authorized_keys`
- Considere autenticação em dois fatores (ex.: `libpam-google-authenticator`)

---

## Checklist

- [ ] Login por chave funcionando
- [ ] `PasswordAuthentication no`
- [ ] `PermitRootLogin no`
- [ ] `fail2ban` ativo
- [ ] Firewall permitindo SSH apenas de origens necessárias
- [ ] OpenSSH atualizado
