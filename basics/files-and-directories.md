# Arquivos e Diretórios

Comandos para criar, copiar, mover, renomear, apagar e inspecionar arquivos — o básico de todo dia no terminal.

---

## Resumo rápido

| Comando | Para que serve |
|---------|----------------|
| `ls -lah` | Listar com detalhes, ocultos e tamanhos legíveis |
| `mkdir -p a/b/c` | Criar diretórios (inclusive aninhados) |
| `touch arq` | Criar arquivo vazio / atualizar data |
| `cp origem destino` | Copiar |
| `mv origem destino` | Mover ou renomear |
| `rm arq` / `rm -r dir` | Apagar |
| `ln -s alvo link` | Criar link simbólico |
| `stat arq` | Detalhes (tamanho, datas, permissões) |
| `file arq` | Descobrir o tipo do arquivo |
| `tree` | Mostrar estrutura em árvore |

---

## Listando

```bash
ls -l              # detalhes
ls -lah            # + ocultos + tamanhos legíveis
ls -lt             # ordena por data (mais recente primeiro)
ls -lS             # ordena por tamanho
ls -ltr            # mais antigos primeiro (útil em pastas de log)
ls -d */           # apenas diretórios
tree -L 2          # árvore com 2 níveis (pode precisar instalar)
```

---

## Criando

```bash
mkdir projeto
mkdir -p projeto/src/utils     # cria toda a hierarquia, sem erro se existir
touch README.md
touch arquivo{1..5}.txt        # cria arquivo1.txt ... arquivo5.txt
mkdir -p app/{src,tests,docs}  # cria vários de uma vez
```

---

## Copiando — `cp`

```bash
cp arquivo.txt copia.txt
cp arquivo.txt /tmp/
cp -r pasta/ /backup/          # diretórios precisam de -r
cp -a pasta/ /backup/          # preserva permissões, donos e datas
cp -i arquivo.txt destino/     # pergunta antes de sobrescrever
cp -v *.conf /etc/app/         # mostra o que está sendo copiado
```

Backup rápido antes de editar uma configuração:

```bash
sudo cp /etc/nginx/nginx.conf{,.bak}    # cria nginx.conf.bak
```

---

## Movendo e renomeando — `mv`

```bash
mv antigo.txt novo.txt         # renomear
mv arquivo.txt pasta/          # mover
mv -i *.log /var/log/app/      # pergunta antes de sobrescrever
mv -n origem destino           # nunca sobrescreve
```

---

## Apagando — `rm`

```bash
rm arquivo.txt
rm -i *.tmp                    # confirma cada arquivo
rm -r pasta/                   # apaga diretório e conteúdo
rm -rf pasta/                  # sem perguntar (cuidado!)
rmdir pasta-vazia/             # só apaga se estiver vazia
```

> ⚠️ Não existe lixeira no terminal. Antes de um `rm -rf`, rode `ls` com o mesmo caminho para conferir o que será apagado.
> Nunca use variáveis sem aspas em `rm -rf $DIR/` — se `DIR` estiver vazia, vira `rm -rf /`.

---

## Links

```bash
ln -s /opt/app/v2 /opt/app/current     # link simbólico (atalho)
ln -sfn /opt/app/v3 /opt/app/current   # atualiza o link existente
readlink -f /opt/app/current           # para onde o link aponta
```

---

## Inspecionando

```bash
stat arquivo.txt       # tamanho, inode, permissões, datas de acesso/modificação
file imagem.png        # tipo real do arquivo
du -sh pasta/          # tamanho de um diretório
wc -l arquivo.txt      # número de linhas
md5sum arquivo.iso     # checksum
sha256sum arquivo.iso
```

---

## Curingas (wildcards)

| Padrão | Significado | Exemplo |
|--------|-------------|---------|
| `*` | qualquer sequência | `ls *.log` |
| `?` | um caractere | `ls arquivo?.txt` |
| `[abc]` | um dos caracteres | `ls [abc]*.txt` |
| `{a,b}` | expansão de lista | `cp arq.{txt,bak}` |
| `{1..10}` | sequência | `mkdir dia{1..10}` |

---

## Comparando arquivos

```bash
diff arquivo1 arquivo2
diff -u config.old config.new     # formato unificado (como no git)
cmp binario1 binario2             # compara byte a byte
```

---

## Resumo

- `cp -a` para cópias fiéis, `cp -r` para diretórios
- `mv` serve para mover **e** renomear
- `rm -rf` é irreversível: confira antes
- `cp arq{,.bak}` cria backup rápido
