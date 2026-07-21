# Commits no Git

Um commit é uma das unidades mais importantes do Git.

Ele representa um ponto salvo no histórico do projeto.

---

## 1. O que é um commit?

Um commit registra uma versão específica do projeto.

Ele geralmente contém:

- alterações feitas em arquivos
- uma mensagem descritiva
- um identificador único

---

## 2. Como funciona o histórico?

Cada commit cria uma nova etapa no histórico do projeto.

Isso permite:

- consultar mudanças passadas
- voltar a versões anteriores
- entender a evolução do projeto

---

## 3. Criando commits

O comando principal é:

```bash
git commit -m "mensagem do commit"
```

Exemplo:

```bash
git commit -m "Adiciona estrutura inicial do projeto"
```

---

## 4. Visualizando o histórico

Para ver os commits feitos:

```bash
git log
```

Esse comando mostra:

- autor
- data
- mensagem
- identificador do commit

---

## 5. Conventional Commits

Uma boa prática é usar mensagens padronizadas.

Exemplo:

```text
feat: adiciona login de usuário
fix: corrige erro de autenticação
docs: atualiza README
```

Essa abordagem facilita a leitura e o entendimento do histórico.

---

## 6. Boas práticas

Algumas boas práticas para escrever commits são:

- usar mensagens curtas e claras
- descrever o que foi alterado
- evitar mensagens genéricas como “atualização”
- separar alterações por contexto

Exemplo de boa mensagem:

```text
fix: corrige erro ao salvar formulário
```

---

## Comandos principais

```bash
git commit -m "mensagem"
git log
```

---

## Exemplos práticos

Adicionar arquivos ao staging:

```bash
git add .
```

Criar um commit:

```bash
git commit -m "feat: adiciona script de backup"
```

Visualizar o histórico:

```bash
git log --oneline
```

---

## Conceitos importantes

- commit: ponto salvo no histórico
- mensagem de commit: descrição da alteração
- histórico: sequência de versões do projeto
- conventional commits: padrão para mensagens mais organizadas

---

## Resumo

Commits são os registros do projeto no Git.

Eles permitem salvar mudanças, acompanhar evolução e manter um histórico claro.

Mensagens bem escritas tornam o trabalho muito mais fácil de entender e manter.
