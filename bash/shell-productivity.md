# Produtividade no Terminal

Atalhos, histórico, aliases e ferramentas que economizam tempo todos os dias.

---

## Atalhos de teclado (Bash)

| Atalho | Ação |
|--------|------|
| `Tab` | Autocompletar comandos e caminhos (duas vezes lista opções) |
| `Ctrl + C` | Interromper o comando atual |
| `Ctrl + Z` | Pausar o comando atual (volte com `fg`) |
| `Ctrl + D` | Sair do shell / fim da entrada |
| `Ctrl + L` | Limpar a tela (igual a `clear`) |
| `Ctrl + R` | Buscar no histórico (repita para resultados anteriores) |
| `Ctrl + A` / `Ctrl + E` | Ir para o início / fim da linha |
| `Ctrl + U` / `Ctrl + K` | Apagar até o início / até o fim da linha |
| `Ctrl + W` | Apagar a palavra anterior |
| `Alt + .` | Inserir o último argumento do comando anterior |
| `↑` / `↓` | Navegar pelo histórico |

---

## Histórico

```bash
history                 # lista comandos anteriores
history | grep ssh      # procurar um comando
!!                      # repete o último comando
sudo !!                 # repete o último comando com sudo
!123                    # executa o comando nº 123 do histórico
!ssh                    # executa o último comando que começa com "ssh"
!$                      # último argumento do comando anterior
cd -                    # volta ao diretório anterior
```

Exemplo:

```bash
mkdir /opt/projeto-novo
cd !$                   # entra em /opt/projeto-novo
```

---

## Aliases

Aliases são apelidos para comandos longos. Coloque-os no `~/.bashrc` para torná-los permanentes.

```bash
alias ll='ls -lah'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'
alias update='sudo apt update && sudo apt upgrade -y'
alias ports='sudo ss -tulpn'
alias meuip='curl -s ifconfig.me; echo'
alias df='df -h'
alias free='free -h'
```

```bash
alias             # lista aliases
unalias ll        # remove
source ~/.bashrc  # recarrega após editar
```

---

## Arquivos de configuração do shell

| Arquivo | Quando é lido |
|---------|---------------|
| `~/.bashrc` | Todo terminal interativo (aliases, funções, prompt) |
| `~/.bash_profile` / `~/.profile` | Login (variáveis de ambiente, PATH) |
| `/etc/bash.bashrc` | Configuração global |

Adicionar um diretório ao `PATH`:

```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

---

## Obtendo ajuda

```bash
man ls                # manual completo (/ busca, q sai)
ls --help             # resumo das opções
man -k "disk usage"   # procurar manuais por palavra-chave
tldr tar              # exemplos práticos (instale: sudo apt install tldr)
type cd               # cd is a shell builtin
help cd               # ajuda de comandos internos do bash
```

---

## Sessões persistentes: `tmux` e `screen`

Mantêm comandos rodando mesmo se a conexão SSH cair.

### tmux

```bash
tmux new -s trabalho       # nova sessão
# Ctrl+b d                 # desanexar (a sessão continua rodando)
tmux ls                    # listar sessões
tmux attach -t trabalho    # voltar à sessão
```

Atalhos (`Ctrl+b` seguido de):

- `%` divide verticalmente / `"` divide horizontalmente
- setas → mudar de painel
- `c` nova janela, `n` próxima janela
- `d` desanexar

### screen

```bash
screen -S trabalho
# Ctrl+a d                 # desanexar
screen -ls
screen -r trabalho
```

---

## Outras ferramentas úteis

```bash
watch -n 2 df -h           # repete um comando a cada 2 segundos
time ./script.sh           # mede o tempo de execução
date +"%Y-%m-%d %H:%M"     # data formatada
cal                        # calendário
sudo -i                    # shell de root
su - usuario               # trocar de usuário
```

---

## Resumo

- `Tab`, `Ctrl+R` e `!!` economizam muita digitação
- Aliases no `~/.bashrc` para comandos repetitivos
- `man`, `--help` e `tldr` para tirar dúvidas
- `tmux` para trabalhos longos em servidores remotos
