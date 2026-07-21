# Fluxo de Trabalho no GitHub

No final do estudo de Git, é importante entender um fluxo completo de trabalho.

Esse fluxo mostra como criar, versionar, enviar e integrar mudanças em um projeto.

---

## 1. Fluxo completo

```text
Criar projeto
↓
git init
↓
git add
↓
git commit
↓
git branch
↓
git push
↓
Pull Request
↓
Merge
```

---

## 2. Como funciona?

### 1. Criar projeto

Comece com a estrutura inicial do projeto.

### 2. Inicializar o Git

```bash
git init
```

### 3. Adicionar arquivos

```bash
git add .
```

### 4. Criar commit

```bash
git commit -m "feat: inicia projeto"
```

### 5. Criar branch

```bash
git branch feature/nova-funcionalidade
```

Ou diretamente:

```bash
git switch -c feature/nova-funcionalidade
```

### 6. Enviar para o remoto

```bash
git push -u origin feature/nova-funcionalidade
```

### 7. Abrir Pull Request

Depois de enviar a branch, você pode abrir um Pull Request no GitHub para pedir revisão.

### 8. Fazer merge

Após aprovação, as mudanças são integradas à branch principal.

---

## 3. Boas práticas

- use branches para cada funcionalidade
- escreva commits claros
- revise mudanças antes de abrir um PR
- mantenha a branch principal limpa
- use `.gitignore` para evitar arquivos desnecessários

---

## Conceitos importantes

- Pull Request: solicitação de integração de uma branch
- merge: integração das mudanças aprovadas
- fluxo de colaboração: organiza o trabalho em equipe

---

## Resumo

Um fluxo de trabalho GitHub bem estruturado ajuda a manter o projeto organizado, seguro e fácil de colaborar.

Do início do projeto até a integração final, cada etapa tem um papel importante no processo de desenvolvimento.
