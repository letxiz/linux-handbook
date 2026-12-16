# Monitoramento de Disco

Disco cheio é uma das causas mais comuns de falhas em servidores: serviços param de gravar logs, bancos de dados travam e aplicações retornam erro.

---

## Comandos principais

| Comando | Para que serve |
|---------|----------------|
| `df -h` | Espaço usado/livre por sistema de arquivos |
| `df -i` | Uso de inodes (quantidade de arquivos) |
| `du -sh <dir>` | Tamanho total de um diretório |
| `du -h --max-depth=1` | Tamanho de cada subdiretório |
| `ncdu` | Navegador interativo de uso de disco |
| `lsblk` | Discos e partições conectados |
| `findmnt` / `mount` | Pontos de montagem |
| `iostat -x` | Desempenho de leitura/escrita (pacote `sysstat`) |

---

## `df` — espaço por partição

```bash
df -h            # tamanhos legíveis (G, M)
df -h /          # apenas a partição raiz
df -hT           # mostra também o tipo (ext4, xfs...)
df -i            # uso de inodes
```

Exemplo de saída:

```text
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        50G   45G  5.0G  90% /
```

> Atenção: se `Use%` estiver acima de **85–90%**, investigue.
> Se `df -i` mostrar 100%, o disco "está cheio" mesmo com espaço livre — são arquivos pequenos demais (ex.: sessões, cache).

---

## `du` — o que está ocupando espaço

```bash
du -sh /var/log                          # total de um diretório
du -h --max-depth=1 /var | sort -h       # subpastas ordenadas por tamanho
du -ah /var/log | sort -rh | head -n 20  # 20 maiores arquivos/pastas
```

Encontrar arquivos grandes:

```bash
find / -xdev -type f -size +500M -exec ls -lh {} \; 2>/dev/null
```

- `-xdev` evita entrar em outras partições (ex.: `/proc`, discos montados)
- `2>/dev/null` esconde erros de permissão

---

## `ncdu` — modo interativo

```bash
sudo apt install ncdu
ncdu /
```

Use as setas para navegar e `d` para apagar. Muito mais rápido para investigar do que `du` repetido.

---

## Discos e partições

```bash
lsblk              # árvore de discos e partições
lsblk -f           # com sistema de arquivos e UUID
sudo fdisk -l      # detalhes das partições
findmnt            # pontos de montagem em árvore
```

---

## Arquivo apagado que ainda ocupa espaço

Se você apagou um log grande e o `df` não mudou, algum processo ainda mantém o arquivo aberto:

```bash
sudo lsof +L1                 # arquivos apagados ainda abertos
sudo lsof | grep deleted
```

Solução: reiniciar o serviço dono do arquivo, ou esvaziar sem apagar:

```bash
sudo truncate -s 0 /var/log/app.log
```

> Prefira `truncate` em vez de `rm` para logs abertos por serviços.

---

## Liberando espaço rapidamente

```bash
sudo journalctl --vacuum-size=200M     # reduz logs do systemd
sudo apt clean                         # limpa cache de pacotes
sudo apt autoremove -y                 # remove pacotes órfãos
docker system prune                    # se usar Docker (cuidado!)
find /tmp -type f -mtime +7 -delete    # temporários antigos
```

---

## Desempenho de disco

```bash
iostat -x 2        # estatísticas a cada 2 segundos
sudo iotop         # processos que mais leem/escrevem
```

Coluna `%util` próxima de 100% indica disco saturado.

---

## Resumo

- `df -h` → quanto espaço resta
- `du -h --max-depth=1 | sort -h` → onde está o espaço
- `df -i` → inodes esgotados
- `lsof +L1` → arquivos apagados presos a processos
- `ncdu` → investigação interativa
