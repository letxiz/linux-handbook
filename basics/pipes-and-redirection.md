# Pipes e Redirecionamento

O poder do terminal Linux vem de **combinar comandos pequenos**. Pipes e redirecionamentos são a "cola" entre eles.

---

## Fluxos padrão

Todo processo tem três fluxos:

| Fluxo | Número | Descrição |
|-------|--------|-----------|
| `stdin` | 0 | Entrada (teclado ou arquivo) |
| `stdout` | 1 | Saída normal |
| `stderr` | 2 | Saída de erros |

---

## Redirecionando saída

```bash
comando > arquivo.txt         # sobrescreve o arquivo com a saída
comando >> arquivo.txt        # acrescenta no final
comando 2> erros.txt          # só os erros
comando > saida.log 2>&1      # saída e erros no mesmo arquivo
comando &> saida.log          # forma curta (bash)
comando > /dev/null 2>&1      # descarta tudo (silencioso)
comando 2>/dev/null           # esconde só os erros
```

> A ordem importa: `> arquivo 2>&1` funciona; `2>&1 > arquivo` não envia os erros para o arquivo.

---

## Redirecionando entrada

```bash
wc -l < arquivo.txt
mysql banco < dump.sql
```

### Here-document (vários textos de uma vez)

```bash
cat > config.ini <<EOF
[app]
porta=8080
host=$(hostname)
EOF
```

Use `<<'EOF'` (com aspas) para **não** expandir variáveis.

---

## Pipe `|`

Envia a saída de um comando como entrada do próximo.

```bash
ls -l | less
ps aux | grep nginx
cat /etc/passwd | wc -l
history | grep ssh
du -h --max-depth=1 | sort -h
```

---

## `xargs` — transformar linhas em argumentos

```bash
find . -name "*.tmp" | xargs rm
find . -name "*.log" -print0 | xargs -0 gzip     # seguro para nomes com espaço
cat servidores.txt | xargs -I{} ssh {} uptime    # executa para cada linha
```

---

## Encadeando comandos

| Operador | Comportamento | Exemplo |
|----------|---------------|---------|
| `;` | Executa em sequência, sempre | `cd /tmp; ls` |
| `&&` | Executa o próximo só se o anterior der certo | `apt update && apt upgrade` |
| `\|\|` | Executa o próximo só se o anterior falhar | `ping -c1 host \|\| echo "offline"` |
| `&` | Executa em segundo plano | `./script.sh &` |

```bash
mkdir build && cd build && cmake ..
systemctl is-active --quiet nginx || sudo systemctl start nginx
```

---

## Substituição de comando

```bash
echo "Hoje é $(date +%F)"
tar -czf backup-$(date +%F).tar.gz pasta/
kill $(pgrep -f app.py)
```

---

## Código de saída

Todo comando retorna um número: `0` = sucesso, diferente de `0` = erro.

```bash
ls /pasta-inexistente
echo $?        # mostra o código do último comando (ex.: 2)
```

---

## Resumo

- `>` sobrescreve, `>>` acrescenta
- `2>&1` junta erros com a saída
- `|` conecta comandos
- `&&` e `||` controlam o fluxo
- `$(comando)` insere a saída de um comando
