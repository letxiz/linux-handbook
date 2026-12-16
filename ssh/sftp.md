# SFTP — Transferência de arquivos interativa

SFTP (SSH File Transfer Protocol) permite navegar e transferir arquivos em um servidor remoto, de forma interativa e segura, sobre uma sessão SSH.

---

## Conectando

```bash
sftp usuario@host
sftp -P 2222 usuario@host      # porta personalizada
sftp web                       # usa um Host do ~/.ssh/config
```

---

## Comandos dentro do `sftp`

Comandos remotos e seus equivalentes locais (prefixo `l`):

| Remoto | Local | Ação |
|--------|-------|------|
| `ls` | `lls` | listar arquivos |
| `pwd` | `lpwd` | diretório atual |
| `cd` | `lcd` | mudar de diretório |
| `mkdir` | `lmkdir` | criar diretório |

Transferência e outros:

| Comando | Ação |
|---------|------|
| `put arquivo` | enviar do local para o remoto |
| `put -r pasta` | enviar pasta |
| `get arquivo` | baixar do remoto para o local |
| `get -r pasta` | baixar pasta |
| `reget` / `reput` | retomar transferência interrompida |
| `rm arquivo` | apagar arquivo remoto |
| `rename a b` | renomear arquivo remoto |
| `chmod 644 arquivo` | alterar permissões remotas |
| `!comando` | executar comando local |
| `exit` / `bye` | sair |

Exemplo de sessão:

```text
sftp> cd /var/www/site
sftp> lcd ~/projeto/dist
sftp> put -r .
sftp> ls -l
sftp> exit
```

---

## Uso não interativo

Com um arquivo de comandos (batch):

```bash
cat > comandos.txt <<'EOF'
cd /backups
get backup-mais-recente.tar.gz
EOF

sftp -b comandos.txt usuario@host
```

Comando único:

```bash
sftp usuario@host:/remoto/arquivo.txt ./
```

---

## Resumo

- `sftp usuario@host` para abrir a sessão
- `put` envia, `get` baixa, `-r` para pastas
- Comandos com `l` atuam na máquina local
- `-b` para automatizar
