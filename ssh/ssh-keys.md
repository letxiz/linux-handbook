# SSH — Chaves (SSH keys)

- O que é criptografia por chave pública
  - Um sistema em que um par de chaves (pública e privada) é usado: o que encripta com a pública só pode ser lido com a privada.

- Chave pública × chave privada
  - Chave pública: pode ser compartilhada e adicionada em servidores (`authorized_keys`).
  - Chave privada: deve ser guardada com segurança no cliente (ex.: `~/.ssh/id_ed25519`) e nunca compartilhada.

- Gerar uma chave
  - Comando recomendado (ed25519):

```bash
ssh-keygen -t ed25519 -C "email@example.com"
```

- Onde as chaves ficam
  - Por padrão em `~/.ssh/` como `id_ed25519` (privada) e `id_ed25519.pub` (pública). Outros nomes são possíveis com `-f`.

- Como copiar a chave pública
  - Método simples (quando disponível):

```bash
ssh-copy-id user@host
```

  - Método manual:

```bash
cat ~/.ssh/id_ed25519.pub | ssh user@host "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
```
