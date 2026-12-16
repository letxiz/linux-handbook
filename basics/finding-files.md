# Encontrando Arquivos e Comandos

---

## Resumo rápido

| Comando | Para que serve |
|---------|----------------|
| `find` | Busca completa por nome, tipo, tamanho, data... |
| `locate` | Busca rápida por nome (usa índice) |
| `grep -r` | Busca por **conteúdo** dentro de arquivos |
| `which` | Caminho do executável de um comando |
| `whereis` | Binário, fontes e manuais |
| `type` | Mostra se é alias, função, builtin ou arquivo |

---

## `find`

Sintaxe: `find <onde> <critérios> <ação>`

### Por nome

```bash
find . -name "*.log"              # no diretório atual
find /etc -name "nginx.conf"
find / -iname "readme*" 2>/dev/null   # ignora maiúsculas/minúsculas
```

### Por tipo

```bash
find . -type f        # só arquivos
find . -type d        # só diretórios
find . -type l        # só links simbólicos
find . -type f -empty # arquivos vazios
```

### Por tamanho

```bash
find / -xdev -type f -size +100M     # maiores que 100 MB
find . -type f -size -1k             # menores que 1 KB
```

### Por data

```bash
find /var/log -type f -mtime -1      # modificados nas últimas 24h
find /tmp -type f -mtime +7          # modificados há mais de 7 dias
find . -type f -mmin -30             # modificados nos últimos 30 minutos
find . -newer referencia.txt         # mais novos que outro arquivo
```

### Por dono e permissão

```bash
find /var/www -user www-data
find / -type f -perm -4000 2>/dev/null   # arquivos com SUID (auditoria)
find . -type f -perm 777                 # permissões abertas demais
```

### Limitando profundidade

```bash
find . -maxdepth 1 -type d
```

### Executando ações

```bash
find /tmp -type f -mtime +7 -delete                 # apaga
find . -name "*.sh" -exec chmod +x {} \;            # um comando por arquivo
find . -name "*.log" -exec gzip {} +                # agrupa arquivos (mais rápido)
find /var/www -type d -exec chmod 755 {} +
find /var/www -type f -exec chmod 644 {} +
```

> Antes de usar `-delete` ou `-exec rm`, rode o mesmo `find` sem a ação para conferir a lista.

---

## `locate`

Muito mais rápido que `find`, mas usa um banco de dados atualizado periodicamente.

```bash
sudo apt install plocate     # ou mlocate em distros antigas
sudo updatedb                # atualiza o índice
locate nginx.conf
locate -i readme
```

---

## Buscando por conteúdo

```bash
grep -rn "DB_PASSWORD" /var/www/        # com número da linha
grep -rl "server_name" /etc/nginx/      # só nomes de arquivo
grep -r --include="*.php" "mysqli_connect" .
```

---

## Encontrando comandos

```bash
which python3          # /usr/bin/python3
whereis nginx          # binário, configs e manual
type ll                # ll is aliased to `ls -alF'
command -v docker      # forma portátil para scripts
```

Exemplo em script:

```bash
if ! command -v rsync >/dev/null; then
  echo "rsync não instalado"
  exit 1
fi
```

---

## Resumo

- `find` → busca por nome, tipo, tamanho, data, dono
- `-exec ... {} +` para agir sobre os resultados
- `locate` → busca rápida por nome
- `grep -r` → busca dentro dos arquivos
- `which` / `command -v` → onde está um comando
