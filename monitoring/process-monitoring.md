# Monitoramento de Processos

Um processo é um programa em execução. Cada processo possui um **PID** (Process ID), um dono, consumo de CPU/memória e um estado.

---

## Comandos principais

| Comando | Para que serve |
|---------|----------------|
| `ps aux` | Lista todos os processos |
| `ps -ef --forest` | Lista em árvore (pai/filho) |
| `top` / `htop` | Visão em tempo real |
| `pgrep nome` | Encontra o PID pelo nome |
| `pidof nome` | PID de um programa |
| `kill PID` | Envia sinal para encerrar |
| `pkill nome` / `killall nome` | Encerra pelo nome |
| `nice` / `renice` | Altera prioridade |
| `lsof -p PID` | Arquivos abertos por um processo |

---

## `ps` — fotografia dos processos

```bash
ps aux                              # todos os processos
ps aux | grep nginx                 # filtrar por nome
ps -ef --forest                     # árvore de processos
ps -u www-data                      # processos de um usuário
```

Top 10 por CPU e por memória:

```bash
ps aux --sort=-%cpu | head -n 11
ps aux --sort=-%mem | head -n 11
```

Colunas importantes de `ps aux`:

- `USER` — dono do processo
- `PID` — identificador
- `%CPU` / `%MEM` — consumo
- `STAT` — estado (`R` executando, `S` dormindo, `D` esperando I/O, `Z` zumbi)
- `COMMAND` — comando executado

---

## `top` e `htop`

```bash
top
htop
```

Atalhos úteis no `top`:

- `P` ordena por CPU
- `M` ordena por memória
- `k` mata um processo (pede o PID)
- `1` mostra cada núcleo da CPU
- `q` sai

---

## Encontrando processos

```bash
pgrep -a nginx        # PID + linha de comando
pidof sshd
pstree -p             # árvore com PIDs
```

> Evite `ps aux | grep nome` sem cuidado: a própria linha do `grep` aparece no resultado. Prefira `pgrep -a`.

---

## Encerrando processos

```bash
kill 1234             # SIGTERM (15): pede para encerrar de forma limpa
kill -9 1234          # SIGKILL (9): força o encerramento imediato
pkill -f "python app.py"
killall firefox
```

Sinais mais usados:

| Sinal | Número | Efeito |
|-------|--------|--------|
| `SIGHUP` | 1 | Recarregar configuração (em muitos daemons) |
| `SIGINT` | 2 | Interromper (equivale ao `Ctrl+C`) |
| `SIGTERM` | 15 | Encerrar educadamente (padrão) |
| `SIGKILL` | 9 | Matar imediatamente (não pode ser ignorado) |

> Use `kill -9` só se `kill` normal não funcionar: o processo não tem chance de salvar dados.

---

## Prioridade

```bash
nice -n 10 ./backup.sh       # inicia com prioridade baixa
renice -n 5 -p 1234          # altera prioridade de um processo em execução
```

Valores vão de `-20` (mais prioridade) a `19` (menos prioridade).

---

## Processos em segundo plano

```bash
comando &             # executa em background
jobs                  # lista jobs do terminal atual
fg %1                 # traz o job 1 para frente
bg %1                 # continua o job 1 em background
nohup ./script.sh > saida.log 2>&1 &   # continua mesmo após sair do terminal
```

`Ctrl+Z` pausa o processo em primeiro plano; depois use `bg` ou `fg`.

---

## Investigando um processo

```bash
lsof -p 1234                 # arquivos e sockets abertos
cat /proc/1234/status        # informações do kernel sobre o processo
ls -l /proc/1234/cwd         # diretório de trabalho
sudo strace -p 1234          # chamadas de sistema em tempo real
```

---

## Resumo

- `ps aux --sort=-%cpu | head` → quem consome mais CPU
- `pgrep -a nome` → achar processo
- `kill PID` antes de `kill -9 PID`
- `nohup ... &` → manter rodando após desconectar
