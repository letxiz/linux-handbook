# Compactação e Arquivos (tar, gzip, zip)

---

## Resumo rápido

| Tarefa | Comando |
|--------|---------|
| Criar `.tar.gz` | `tar -czvf arquivo.tar.gz pasta/` |
| Extrair `.tar.gz` | `tar -xzvf arquivo.tar.gz` |
| Listar conteúdo | `tar -tzvf arquivo.tar.gz` |
| Extrair em outro lugar | `tar -xzvf arquivo.tar.gz -C /destino` |
| Criar `.zip` | `zip -r arquivo.zip pasta/` |
| Extrair `.zip` | `unzip arquivo.zip` |
| Compactar um arquivo | `gzip arquivo` |
| Descompactar | `gunzip arquivo.gz` |

---

## `tar`

`tar` agrupa vários arquivos em um só. Combinado com `gzip`, `bzip2` ou `xz`, também compacta.

Opções principais:

| Opção | Significado |
|-------|-------------|
| `-c` | criar |
| `-x` | extrair |
| `-t` | listar |
| `-v` | modo detalhado (verbose) |
| `-f` | nome do arquivo (sempre a última opção antes do nome) |
| `-z` | gzip (`.tar.gz` / `.tgz`) |
| `-j` | bzip2 (`.tar.bz2`) |
| `-J` | xz (`.tar.xz`, mais compactação) |
| `-C` | diretório de destino |

> Dica para memorizar: **c**riar **z**ipado **v**erboso **f**ile → `czvf`; e**x**trair → `xzvf`.

### Exemplos

```bash
tar -czvf site-$(date +%F).tar.gz /var/www/site
tar -xzvf site-2026-01-10.tar.gz
tar -xzvf site.tar.gz -C /tmp/restore
tar -tzvf site.tar.gz | less                     # ver sem extrair
tar -czvf backup.tar.gz --exclude='*.log' --exclude='node_modules' projeto/
tar -xzvf backup.tar.gz caminho/arquivo.txt      # extrair só um arquivo
tar -cJvf grande.tar.xz pasta/                   # mais compactação, mais lento
```

> Os modernos `tar` detectam a compactação sozinhos na extração: `tar -xf arquivo.tar.xz` funciona.

---

## `gzip`, `bzip2`, `xz`

Compactam **um arquivo** por vez (substituindo o original).

```bash
gzip access.log          # gera access.log.gz
gzip -k access.log       # mantém o original
gunzip access.log.gz
zcat access.log.gz       # lê sem descompactar
zgrep "erro" access.log.gz
xz -T0 dump.sql          # usa todos os núcleos
```

---

## `zip` / `unzip`

Formato mais compatível com Windows.

```bash
zip -r projeto.zip projeto/
zip -r projeto.zip projeto/ -x "*/node_modules/*"
unzip projeto.zip
unzip projeto.zip -d /destino
unzip -l projeto.zip     # listar conteúdo
```

---

## Copiando pastas compactadas por SSH

```bash
tar -czf - pasta/ | ssh user@servidor "tar -xzf - -C /destino"
```

Útil quando há muitos arquivos pequenos (mais rápido que `scp -r`).

---

## Resumo

- `tar -czvf` cria, `tar -xzvf` extrai, `tar -tzvf` lista
- `-C` escolhe o destino
- `gzip -k` mantém o original
- `zip/unzip` para compartilhar com Windows
