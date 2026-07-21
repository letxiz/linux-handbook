# Merge no Git

Merge é o processo de unir alterações de uma branch em outra.

Ele é muito usado quando uma funcionalidade já foi testada e está pronta para entrar na branch principal.

---

## 1. O que é merge?

Merge combina o histórico de duas branches em uma só.

Exemplo:

- você trabalhava em `feature/login`
- depois junta essas mudanças em `main`

---

## 2. Fast-forward

O fast-forward acontece quando a branch de destino não recebeu alterações novas.

Nesse caso, o Git simplesmente “avança” a branch para incluir os commits da outra branch.

---

## 3. Conflitos

Conflitos acontecem quando duas branches alteram a mesma parte de um arquivo de forma diferente.

Nesse caso, o Git não consegue decidir sozinho qual versão manter.

---

## 4. Como resolver conflitos?

Quando ocorre um conflito, o Git marca as áreas problemáticas no arquivo.

Você precisa:

1. abrir o arquivo
2. escolher qual versão manter
3. remover as marcações do Git
4. salvar o arquivo
5. adicionar ao staging
6. fazer o commit

Exemplo de marcação:

```text
<<<<<<< HEAD
texto da branch principal
=======
texto da outra branch
>>>>>>> feature/login
```

---

## Comandos principais

```bash
git merge nome-da-branch
git status
```

---

## Exemplos práticos

Ir para a branch principal:

```bash
git switch main
```

Unir a branch de feature:

```bash
git merge feature/login
```

Se houver conflito, resolver manualmente e depois:

```bash
git add arquivo.txt
git commit
```

---

## Conceitos importantes

- merge: união de branches
- fast-forward: avanço simples sem conflito
- conflito: alteração simultânea em partes iguais do arquivo
- resolução: ajustar manualmente e confirmar

---

## Resumo

Merge é essencial para integrar trabalho de diferentes branches.

Quando há conflitos, o processo exige atenção e resolução manual, mas é uma parte natural do fluxo do Git.
