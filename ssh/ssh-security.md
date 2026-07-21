# SSH — Segurança básica

- Use autenticação por chave
  - Prefira chaves SSH em vez de senhas; as chaves são mais seguras quando protegidas por passphrase.

- Proteja a chave privada com passphrase
  - Defina uma passphrase ao gerar a chave (`ssh-keygen -N "sua-passphrase"`) e, se desejar, use `ssh-agent` para gerenciar senhas.

- Evite login do `root`
  - Desative `PermitRootLogin` em `/etc/ssh/sshd_config` ou limite-o a `prohibit-password` e prefira usuários normais com `sudo`.

- Desabilite autenticação por senha quando possível
  - No servidor, ajuste em `/etc/ssh/sshd_config`:

```
PasswordAuthentication no
ChallengeResponseAuthentication no
```

- Use ferramentas de proteção
  - `fail2ban` ou mecanismos similares ajudam a bloquear tentativas de força bruta.

- Mantenha o OpenSSH atualizado
  - Atualizações corrigem vulnerabilidades; aplique patches regularmente.

- Limite acesso por usuário e IP
  - Use `AllowUsers` ou `Match` em `sshd_config` e firewalls para restringir fontes confiáveis.
