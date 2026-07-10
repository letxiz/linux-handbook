# Backups

## Importância
Backups são essenciais para recuperação de dados após falhas, corrupção ou exclusão acidental. Em ambientes com Moodle, backups regulares de `moodledata` e do banco são críticos.

## Tipos de backup
- Backup de arquivos (moodledata, config, uploads)
- Backup de banco de dados (mysqldump, pg_dump)
- Backups incrementais vs completos

## Exemplos básicos
Backup de diretório:
```bash
tar -czf /backups/moodlefiles-$(date +%F).tar.gz /var/www/moodle
```
Backup de MySQL:
```bash
mysqldump -u root -p'minha_senha' moodle > /backups/moodle-db-$(date +%F).sql
```

## Compactação e retenção
- Comprimir com `gzip`/`xz` para economizar espaço
- Rotacionar e remover backups antigos (ex.: manter 30 dias)

## Restauração
- Restaurar arquivos via `tar -xzf`
- Importar banco com `mysql < arquivo.sql`
- Testar restaurações periodicamente em ambiente separado

## Boas práticas
- Automatize backups via cron
- Mantenha backups em local remoto ou armazenamento off-site
- Proteja backups com permissões e, se necessário, criptografia
- Documente procedimentos de restauração
