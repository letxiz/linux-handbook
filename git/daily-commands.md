# Git — Comandos do Dia a Dia

Referência rápida dos comandos Git mais usados na rotina, incluindo como desfazer erros comuns.

---

## Fluxo básico

```bash
git status                     # o que mudou?
git add arquivo.txt            # prepara um arquivo
git add .                      # prepara tudo
git commit -m "feat: mensagem" # registra
git pull                       # traz alterações do remoto
git push                       # envia alterações
```

---

## Vendo alterações

```bash
git diff                       # mudanças ainda não preparadas
git diff --staged              # mudanças preparadas para o commit
git diff main..minha-branch    # diferença entre branches
git log --oneline              # histórico resumido
git log --oneline --graph --all   # histórico em grafo com todas as branches
git log -p arquivo.txt         # histórico de alterações de um arquivo
git log --author="Ana" --since="1 week ago"
git show abc1234               # detalhes de um commit
git blame arquivo.txt          # quem alterou cada linha
```

---

## Desfazendo coisas

| Situação | Comando |
|----------|---------|
| Descartar alterações de um arquivo | `git restore arquivo.txt` |
| Tirar arquivo do staging | `git restore --staged arquivo.txt` |
| Corrigir a mensagem do último commit | `git commit --amend -m "nova mensagem"` |
| Adicionar arquivo esquecido no último commit | `git add arq && git commit --amend --no-edit` |
| Desfazer último commit, mantendo as alterações | `git reset --soft HEAD~1` |
| Desfazer último commit e descartar alterações | `git reset --hard HEAD~1` ⚠️ |
| Desfazer um commit já enviado (cria commit inverso) | `git revert abc1234` |
| Recuperar algo "perdido" | `git reflog` |

> ⚠️ `reset --hard` apaga alterações locais. Em commits já enviados (`push`), prefira `git revert`.

---

## Stash — guardar alterações temporariamente

```bash
git stash                      # guarda alterações e limpa o diretório
git stash push -m "wip login"  # com descrição
git stash list
git stash pop                  # reaplica e remove da lista
git stash apply stash@{1}      # reaplica sem remover
git stash drop stash@{0}
```

Uso típico: precisa trocar de branch com trabalho pela metade.

---

## Branches

```bash
git branch                     # lista locais
git branch -a                  # inclui remotas
git switch -c feature/login    # cria e muda
git switch main
git branch -d feature/login    # apaga (se já foi mesclada)
git push -u origin feature/login   # envia e define upstream
git push origin --delete feature/login
```

---

## Sincronizando

```bash
git fetch                      # baixa sem mesclar
git pull --rebase              # traz mudanças reaplicando seus commits por cima
git remote -v                  # lista remotos
git merge main                 # traz a main para a branch atual
git cherry-pick abc1234        # aplica um commit específico
```

---

## Tags

```bash
git tag                        # listar
git tag -a v1.0.0 -m "versão 1.0.0"
git push origin v1.0.0
git push --tags
```

---

## Limpeza

```bash
git clean -n                   # mostra o que seria apagado (arquivos não rastreados)
git clean -fd                  # apaga arquivos e pastas não rastreados ⚠️
git fetch --prune              # remove referências a branches remotas apagadas
```

---

## Configuração útil

```bash
git config --global user.name "Seu Nome"
git config --global user.email "voce@exemplo.com"
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global alias.lg "log --oneline --graph --all --decorate"
git config --list
```

---

## Resumo

- `status`, `diff`, `add`, `commit`, `pull`, `push` → rotina
- `restore` para descartar, `reset --soft` para refazer commit
- `revert` para desfazer o que já foi enviado
- `stash` para trocar de contexto
- `reflog` salva vidas
