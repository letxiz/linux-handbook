# Branches no Git

Branches, ou ramificações, permitem trabalhar em partes diferentes do projeto sem misturar alterações.

Elas são fundamentais para desenvolver de forma organizada.

---

## 1. O que é uma branch?

Uma branch é uma linha de desenvolvimento separada.

Exemplo:

- branch principal: `main`
- branch de desenvolvimento: `feature/login`

Assim, você pode criar uma nova versão do projeto para testar uma ideia sem alterar a branch principal.

---

## 2. Como funciona?

Quando você cria uma branch, o Git copia o estado atual do projeto para uma nova linha de trabalho.

Depois, você pode:

- fazer alterações nessa branch
- testar mudanças
- juntar tudo de volta à branch principal

---

## 3. Comandos principais

### Listar branches

```bash
git branch
```

### Criar uma branch

```bash
git branch nome-da-branch
```

### Mudar para uma branch

```bash
git switch nome-da-branch
```

### Alternativa antiga para mudar de branch

```bash
git checkout nome-da-branch
```

### Excluir uma branch

```bash
git branch -d nome-da-branch
```

---

## 4. Exemplos práticos

Criar uma branch chamada `feature/login`:

```bash
git branch feature/login
```

Entrar nessa branch:

```bash
git switch feature/login
```

Criar e trocar em uma única etapa:

```bash
git switch -c feature/login
```

Excluir branch após terminar:

```bash
git branch -d feature/login
```

---

## Conceitos importantes

- branch principal: normalmente `main` ou `master`
- branch de feature: usada para desenvolvimento de uma funcionalidade
- switch: comando moderno para trocar de branch
- checkout: forma antiga, ainda muito usada em alguns contextos

---

## Resumo

Branches permitem trabalhar em paralelo sem bagunçar o projeto principal.

Elas são muito importantes para desenvolvimento, testes e organização de mudanças.

Aprender `git branch` e `git switch` é um passo essencial para evoluir no Git.
