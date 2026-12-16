# Visualização e Processamento de Texto

No Linux quase tudo é texto: configurações, logs, saídas de comandos. Saber ler, filtrar e transformar texto é uma das habilidades mais usadas no dia a dia.

---

## Resumo rápido

| Comando | Para que serve |
|---------|----------------|
| `cat` | Exibir arquivo inteiro |
| `less` | Ler arquivo com rolagem e busca |
| `head` / `tail` | Início / fim do arquivo |
| `tail -f` | Acompanhar arquivo em tempo real |
| `grep` | Buscar linhas por padrão |
| `wc` | Contar linhas, palavras, bytes |
| `sort` / `uniq` | Ordenar / remover repetidos |
| `cut` | Extrair colunas |
| `tr` | Trocar ou remover caracteres |
| `sed` | Substituir/editar texto |
| `awk` | Processar colunas e relatórios |
| `tee` | Mostrar na tela e salvar em arquivo |

---

## Lendo arquivos

```bash
cat arquivo.txt
cat -n arquivo.txt           # com número das linhas
less arquivo.txt             # / busca, n próxima, G fim, g início, q sai
head arquivo.txt             # 10 primeiras linhas
head -n 20 arquivo.txt
tail -n 50 arquivo.txt       # 50 últimas linhas
tail -f /var/log/syslog      # acompanha o que é adicionado
```

---

## `grep` — buscar texto

```bash
grep "erro" app.log
grep -i "erro" app.log             # ignora maiúsculas/minúsculas
grep -n "erro" app.log             # mostra número da linha
grep -v "DEBUG" app.log            # linhas que NÃO contêm
grep -c "erro" app.log             # conta ocorrências
grep -r "DB_HOST" /etc/app/        # busca recursiva em diretórios
grep -rl "TODO" src/               # só o nome dos arquivos
grep -w "root" /etc/passwd         # palavra inteira
grep -E "error|fail|critical" app.log   # várias opções (regex estendida)
grep -A 3 -B 2 "Exception" app.log      # 3 linhas depois e 2 antes
```

Ver um arquivo de configuração sem comentários e linhas vazias:

```bash
grep -Ev '^\s*(#|$)' /etc/ssh/sshd_config
```

---

## Contando, ordenando e agrupando

```bash
wc -l arquivo.txt                 # linhas
sort nomes.txt                    # ordem alfabética
sort -n numeros.txt               # ordem numérica
sort -rh                          # tamanhos legíveis (1K, 2G) em ordem decrescente
sort -t: -k3 -n /etc/passwd       # ordena pela 3ª coluna, separador ":"
sort arquivo | uniq               # remove linhas repetidas (exige ordenação)
sort arquivo | uniq -c | sort -rn # conta ocorrências, mais frequentes primeiro
```

---

## `cut` e `tr`

```bash
cut -d: -f1 /etc/passwd           # 1ª coluna (nomes de usuário)
cut -d, -f2,4 dados.csv           # colunas 2 e 4 de um CSV
cut -c1-10 arquivo.txt            # 10 primeiros caracteres
echo "texto" | tr 'a-z' 'A-Z'     # maiúsculas
tr -d '\r' < win.txt > unix.txt   # remove CR de arquivos do Windows
```

---

## `sed` — substituir e editar

```bash
sed 's/antigo/novo/' arquivo.txt        # 1ª ocorrência de cada linha (só exibe)
sed 's/antigo/novo/g' arquivo.txt       # todas as ocorrências
sed -i 's/antigo/novo/g' arquivo.txt    # altera o arquivo
sed -i.bak 's/8080/9090/' app.conf      # altera e guarda backup app.conf.bak
sed -n '10,20p' arquivo.txt             # imprime linhas 10 a 20
sed '/^#/d' arquivo.txt                 # remove linhas de comentário
```

> Teste sempre sem `-i` antes, para ver o resultado na tela.

---

## `awk` — trabalhar com colunas

`awk` divide cada linha em campos: `$1`, `$2`, ... e `$NF` (último campo).

```bash
awk '{print $1}' access.log                    # 1ª coluna
awk -F: '{print $1, $7}' /etc/passwd           # usuário e shell
awk -F: '$3 >= 1000 {print $1}' /etc/passwd   # usuários "normais" (UID >= 1000)
df -h | awk 'NR>1 {print $5, $6}'              # uso% e ponto de montagem
awk '{soma += $10} END {print soma}' access.log   # soma uma coluna
```

---

## `tee` — salvar e mostrar

```bash
./script.sh | tee saida.log          # mostra na tela e grava
./script.sh | tee -a saida.log       # acrescenta no final
echo "linha" | sudo tee -a /etc/hosts   # escrever em arquivo protegido
```

---

## Exemplos combinados

```bash
# 10 IPs que mais acessaram o servidor web
awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head

# Quantos usuários usam bash
grep -c '/bin/bash$' /etc/passwd

# Listar shells usados e quantos usuários em cada
cut -d: -f7 /etc/passwd | sort | uniq -c

# Trocar um valor em vários arquivos
grep -rl "old.example.com" /etc/app/ | xargs sed -i 's/old.example.com/new.example.com/g'
```

---

## Resumo

- `less` para ler, `tail -f` para acompanhar
- `grep` para encontrar
- `sort | uniq -c | sort -rn` para ranking
- `cut`/`awk` para colunas
- `sed -i` para editar (teste antes sem `-i`)
