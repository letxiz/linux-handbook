# SSH — Chaves (SSH keys)

## Chave pública × chave privada

A autenticação por chave usa um par:

- **Chave pública** (`.pub`): pode ser compartilhada e é adicionada nos servidores (`~/.ssh/authorized_keys`).
- **Chave privada**: fica apenas no seu computador (ex.: `~/.ssh/id_ed25519`) e **nunca** deve ser compartilhada.

---

## Gerando uma chave

```bash
ssh-keygen -t ed25519 -C "seu-email@exemplo.com"
```

- Aceite o caminho padrão ou use `-f ~/.ssh/nome_da_chave`
- Defina uma **passphrase** para proteger a chave

Se o servidor for antigo e não suportar ed25519:

```bash
ssh-keygen -t rsa -b 4096 -C "seu-email@exemplo.com"
```

Arquivos gerados em `~/.ssh/`:

- `id_ed25519` → privada
- `id_ed25519.pub` → pública

---

## Copiando a chave pública para o servidor

Método simples:

```bash
ssh-copy-id usuario@host
ssh-copy-id -i ~/.ssh/outra_chave.pub -p 2222 usuario@host
```

Método manual:

```bash
cat ~/.ssh/id_ed25519.pub | ssh usuario@host "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```

Teste:

```bash
ssh usuario@host
```

---

## `ssh-agent` — digitar a passphrase uma vez só

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l                 # chaves carregadas
```

Encaminhar o agente para um servidor (ex.: para `git pull` lá dentro):

```bash
ssh -A usuario@host
```

> Use `-A` apenas em servidores confiáveis.

---

## Permissões obrigatórias

O SSH recusa chaves com permissões abertas demais.

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/authorized_keys
```

---

## Comandos úteis

```bash
ssh-keygen -l -f ~/.ssh/id_ed25519.pub   # impressão digital (fingerprint)
ssh-keygen -p -f ~/.ssh/id_ed25519       # alterar a passphrase
cat ~/.ssh/id_ed25519.pub                # exibir a pública (para colar no GitHub, por ex.)
ssh -T git@github.com                    # testar chave no GitHub
```

---

## Resumo

- `ssh-keygen -t ed25519` para gerar
- `ssh-copy-id` para instalar no servidor
- `ssh-agent` + `ssh-add` para não repetir a passphrase
- `700` para `~/.ssh` e `600` para a chave privada
