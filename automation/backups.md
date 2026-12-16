# Backups

## Importância

Backups são essenciais para recuperação de dados após falhas, corrupção, ataques (ransomware) ou exclusão acidental. Em ambientes com Moodle, por exemplo, backups regulares de `moodledata` e do banco são críticos.

> Regra 3-2-1: **3** cópias dos dados, em **2** mídias diferentes, sendo **1** fora do servidor (off-site).

---

## Tipos de backup

- **Completo**: copia tudo, a cada execução
- **Incremental**: copia apenas o que mudou desde o último backup
- **Arquivos**: diretórios de aplicação, configurações (`/etc`), uploads
- **Banco de dados**: dumps lógicos (`mysqldump`, `pg_dump`)

---

## Backup de arquivos

```bash
# Diretório compactado com data
tar -czf /backups/site-$(date +%F).tar.gz -C /var/www site

# Configurações do sistema
sudo tar -czf /backups/etc-$(date +%F).tar.gz /etc

# Sincronização incremental (copia só o que mudou)
rsync -a --delete /var/www/ /mnt/backup/www/

# Enviar para outro servidor
rsync -az /backups/ usuario@backup-server:/backups/$(hostname)/
```

Script pronto: [scripts/backup.sh](scripts/backup.sh)

---

## Backup de banco de dados

### MySQL / MariaDB

```bash
mysqldump -u root -p --single-transaction moodle > /backups/moodle-$(date +%F).sql
mysqldump -u root -p --single-transaction moodle | gzip > /backups/moodle-$(date +%F).sql.gz
mysqldump -u root -p --all-databases | gzip > /backups/all-$(date +%F).sql.gz
```

Para scripts, evite a senha na linha de comando. Use `~/.my.cnf` com permissão `600`:

```ini
[client]
user=backup
password=senha-segura
```

### PostgreSQL

```bash
sudo -u postgres pg_dump moodle | gzip > /backups/moodle-$(date +%F).sql.gz
sudo -u postgres pg_dump -Fc moodle > /backups/moodle-$(date +%F).dump   # formato custom
sudo -u postgres pg_dumpall | gzip > /backups/all-$(date +%F).sql.gz
```

---

## Retenção

Remover backups com mais de 30 dias:

```bash
find /backups -type f -name "*.gz" -mtime +30 -delete
```

---

## Restauração

```bash
# Arquivos
tar -xzf /backups/site-2026-01-10.tar.gz -C /var/www/

# MySQL
gunzip < /backups/moodle-2026-01-10.sql.gz | mysql -u root -p moodle

# PostgreSQL
gunzip < /backups/moodle-2026-01-10.sql.gz | sudo -u postgres psql moodle
sudo -u postgres pg_restore -d moodle /backups/moodle-2026-01-10.dump
```

> Um backup só é confiável se a restauração foi **testada**. Faça testes periódicos em um ambiente separado.

---

## Verificação

```bash
tar -tzf backup.tar.gz > /dev/null && echo "arquivo íntegro"
gzip -t backup.sql.gz && echo "gzip íntegro"
sha256sum backup.tar.gz > backup.tar.gz.sha256
sha256sum -c backup.tar.gz.sha256
```

---

## Boas práticas

- Automatize via cron ou systemd timer (veja [cron-jobs.md](cron-jobs.md))
- Mantenha cópias fora do servidor (outro host, S3, storage externo)
- Proteja backups com permissões restritas e, se necessário, criptografia (`gpg`)
- Monitore: um backup que falha em silêncio é pior que nenhum
- Documente o procedimento de restauração
