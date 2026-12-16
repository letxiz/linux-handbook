# SSH — Conceitos e Uso Diário

## O que é SSH

SSH (Secure Shell) é um protocolo que permite acesso seguro a um terminal remoto e a execução de comandos, além de suportar tunelamento e transferência de arquivos.

- O `sshd` (servidor) roda na máquina remota e espera conexões na porta **22**.
- O cliente `ssh` inicia a conexão, negocia a criptografia e autentica o usuário (por chave ou senha).

---

## Conectando

```bash
ssh usuario@host                    # porta 22
ssh -p 2222 usuario@host            # porta personalizada
ssh -i ~/.ssh/minha_chave usuario@host   # chave específica
ssh -v usuario@host                 # modo detalhado (diagnóstico)
```

Na primeira conexão, o SSH mostra a "impressão digital" do servidor e pede confirmação. Ela é salva em `~/.ssh/known_hosts`.

Se o servidor foi reinstalado e aparecer o aviso `REMOTE HOST IDENTIFICATION HAS CHANGED`:

```bash
ssh-keygen -R host     # remove a entrada antiga (confirme que a mudança é legítima!)
```

---

## Executando comandos remotos

```bash
ssh usuario@host "uptime"
ssh usuario@host "df -h && free -h"
ssh -t usuario@host "sudo systemctl restart nginx"   # -t para comandos interativos (sudo)
ssh usuario@host 'bash -s' < script-local.sh         # roda um script local no servidor
```

Executar em vários servidores:

```bash
for h in web1 web2 db1; do
  echo "== $h =="
  ssh "$h" "uptime"
done
```

---

## Arquivo `~/.ssh/config`

Evita digitar usuário, porta e chave toda vez.

```text
Host web
    HostName 203.0.113.10
    User deploy
    Port 2222
    IdentityFile ~/.ssh/id_ed25519

Host db
    HostName 10.0.0.5
    User admin
    ProxyJump web          # acessa o db passando pelo web (bastion)

Host *
    ServerAliveInterval 60  # evita desconexão por inatividade
    AddKeysToAgent yes
```

Agora basta:

```bash
ssh web
ssh db
scp arquivo.txt web:/tmp/
```

Permissões corretas:

```bash
chmod 600 ~/.ssh/config
```

---

## Túneis (port forwarding)

### Local: acessar um serviço remoto como se fosse local

```bash
# Acessa o MySQL do servidor (porta 3306) em localhost:3307
ssh -L 3307:localhost:3306 usuario@servidor
```

### Remoto: expor uma porta local no servidor

```bash
ssh -R 8080:localhost:3000 usuario@servidor
```

### Dinâmico: proxy SOCKS

```bash
ssh -D 1080 usuario@servidor
```

Opções úteis: `-N` (não abre shell) e `-f` (vai para segundo plano).

```bash
ssh -fN -L 5433:localhost:5432 usuario@servidor
```

---

## Saindo de uma sessão travada

Digite, em sequência: `Enter`, `~`, `.`

---

## Resumo

- `ssh usuario@host` para conectar
- `~/.ssh/config` para apelidos e configurações
- `ssh host "comando"` para execução remota
- `-L` para túneis, `ProxyJump` para bastions
- `-v` para diagnosticar falhas
