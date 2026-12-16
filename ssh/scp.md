# SCP e rsync — Copiando arquivos via SSH

## SCP

`scp` (secure copy) copia arquivos entre máquinas usando o canal SSH.

```bash
scp arquivo.txt usuario@host:/home/usuario/           # local → remoto
scp usuario@host:/var/log/app.log ./                  # remoto → local
scp -r pasta/ usuario@host:/opt/                      # diretório inteiro
scp -P 2222 arquivo.txt usuario@host:/tmp/            # porta (P maiúsculo!)
scp -i ~/.ssh/chave arquivo.txt usuario@host:/tmp/
scp usuario@host1:/tmp/a.txt usuario@host2:/tmp/      # entre dois servidores
```

> Atenção: no `scp` a porta é `-P` (maiúsculo); no `ssh` é `-p`.

---

## rsync — a melhor opção para sincronizar

`rsync` copia apenas o que mudou, retoma transferências e preserva permissões. É a ferramenta preferida para backups e deploys.

```bash
rsync -avz pasta/ usuario@host:/destino/
```

Opções principais:

| Opção | Significado |
|-------|-------------|
| `-a` | modo arquivo (recursivo, preserva permissões, datas, links) |
| `-v` | detalhado |
| `-z` | compacta durante a transferência |
| `-h` | tamanhos legíveis |
| `-P` | mostra progresso e permite retomar |
| `-n` / `--dry-run` | simula, sem copiar nada |
| `--delete` | apaga no destino o que não existe na origem |
| `--exclude` | ignora arquivos/pastas |
| `-e "ssh -p 2222"` | define opções do SSH |

### Exemplos

```bash
rsync -avhP backup.tar.gz usuario@host:/backups/
rsync -avz usuario@host:/var/www/ ./www-copia/
rsync -avz --exclude='node_modules' --exclude='.git' ./app/ usuario@host:/opt/app/
rsync -avz -e "ssh -p 2222" pasta/ usuario@host:/destino/
rsync -av /home/ /mnt/backup/home/                     # também funciona localmente
```

Espelhar uma pasta (cuidado com `--delete`):

```bash
rsync -avn --delete origem/ destino/   # simula primeiro
rsync -av  --delete origem/ destino/
```

### A barra no final importa

```bash
rsync -av pasta  destino/   # cria destino/pasta/...
rsync -av pasta/ destino/   # copia o CONTEÚDO de pasta para destino/
```

---

## Quando usar cada um

| Situação | Ferramenta |
|----------|------------|
| Copiar um arquivo rapidamente | `scp` |
| Pastas grandes, sincronização, backups | `rsync` |
| Navegar e transferir interativamente | `sftp` |
