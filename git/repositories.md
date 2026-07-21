# Repositórios no Git

Repositórios são os pontos centrais de armazenamento de um projeto versionado.

Existem dois cenários principais:

- criar um novo repositório local
- copiar um repositório já existente

---

## 1. O que é um repositório?

Um repositório é a pasta do projeto que o Git acompanha.

Dentro dele ficam:

- os arquivos do projeto
- o histórico de alterações
- as branches
- as informações de repositórios remotos

---

## 2. Como funciona?

### Criando um repositório novo

Quando você inicia um projeto do zero, usa:

```bash
git init
```

Esse comando transforma a pasta atual em um repositório Git.

### Clonando um repositório existente

Se o projeto já existe em outro lugar, você pode copiar com:

```bash
git clone <url-do-repositorio>
```

Isso cria uma cópia local do projeto, incluindo o histórico.

---

## 3. Repositório local

O repositório local fica no seu computador.

Ele permite:

- criar commits
- testar mudanças
- trabalhar com branches
- usar o Git sem depender da internet

---

## 4. Repositório remoto

O repositório remoto fica em um servidor, como GitHub.

Ele é usado para:

- compartilhar o projeto
- sincronizar mudanças entre colaboradores
- manter uma cópia centralizada

---

## Comandos principais

```bash
git init
git clone <url>
git remote -v
```

---

## Exemplos práticos

Criar repositório local:

```bash
mkdir projeto
cd projeto
git init
```

Clonar um repositório remoto:

```bash
git clone https://github.com/usuario/projeto.git
```

Verificar o remoto configurado:

```bash
git remote -v
```

---

## Conceitos importantes

- repositório local: cópia do projeto no computador
- repositório remoto: cópia compartilhada na internet
- clone: cópia completa de um repositório já existente
- init: inicia um novo repositório a partir de uma pasta

---

## Resumo

Repositórios são a base do Git.

Use `git init` para começar um projeto novo e `git clone` para copiar um projeto já existente.

Entender essa diferença é essencial para trabalhar com Git de forma organizada.
