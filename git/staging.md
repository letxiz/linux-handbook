# Staging Area no Git

A área de staging é uma das partes mais importantes para quem está aprendendo Git.

Ela funciona como uma etapa de preparação antes de salvar mudanças em um commit.

---

## 1. O que é staging?

Staging é o processo de selecionar quais alterações serão incluídas no próximo commit.

Você pode pensar nisso como uma “caixa de seleção” para mudanças.

---

## 2. Como funciona?

O fluxo básico é:

```text
Alterar arquivo → adicionar ao staging → criar commit
```

Ou seja:

1. você modifica um arquivo na área de trabalho
2. usa `git add` para preparar a alteração
3. usa `git commit` para salvar definitivamente

---

## 3. Quando usar?

Use staging quando você quiser:

- escolher exatamente quais arquivos entrarão no commit
- separar mudanças diferentes em commits diferentes
- revisar o que será salvo antes de confirmar

---

## 4. Comandos principais

### Ver o estado dos arquivos

```bash
git status
```

### Adicionar arquivos ao staging

```bash
git add arquivo.txt
```

Ou adicionar tudo:

```bash
git add .
```

### Desfazer alteração na área de trabalho

```bash
git restore arquivo.txt
```

### Remover do staging

```bash
git restore --staged arquivo.txt
```

---

## 5. Exemplos práticos

Supponha que você alterou dois arquivos:

```bash
git status
```

Se quiser preparar apenas um deles:

```bash
git add arquivo1.txt
```

Se quiser preparar os dois:

```bash
git add .
```

Se decidir que não quer mais incluir uma mudança no próximo commit:

```bash
git restore --staged arquivo1.txt
```

---

## Conceitos importantes

- arquivo modificado: mudou na área de trabalho
- arquivo no staging: pronto para entrar no próximo commit
- arquivo rastreado: já existe no histórico do Git
- arquivo não rastreado: ainda não foi adicionado ao Git

---

## Resumo

A staging area é onde você organiza as mudanças antes de salvar um commit.

Ela ajuda a criar commits mais limpos, organizados e fáceis de revisar.

Entender `git status`, `git add`, `git restore` e `git restore --staged` é essencial no começo do aprendizado.
