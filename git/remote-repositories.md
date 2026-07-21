# Repositórios Remotos no Git

Repositórios remotos são versões do projeto hospedadas em servidores externos, como GitHub.

Eles permitem compartilhar e sincronizar o trabalho com outras pessoas.

---

## 1. O que é um repositório remoto?

É uma cópia do projeto armazenada em outro lugar, geralmente online.

Serve para:

- compartilhar código
- colaborar com outros desenvolvedores
- manter uma cópia centralizada do projeto

---

## 2. Como funciona?

Você pode adicionar um remoto com:

```bash
git remote add origin <url>
```

Para listar remotos:

```bash
git remote -v
```

---

## 3. Comandos principais

### Enviar alterações

```bash
git push
```

### Baixar alterações

```bash
git pull
```

### Buscar alterações sem integrar

```bash
git fetch
```

### Clonar um repositório

```bash
git clone <url>
```

---

## 4. Exemplos práticos

Adicionar um remoto:

```bash
git remote add origin https://github.com/usuario/projeto.git
```

Enviar commits para o remoto:

```bash
git push -u origin main
```

Buscar atualizações do remoto:

```bash
git fetch
```

Atualizar o projeto com as mudanças do remoto:

```bash
git pull
```

---

## Conceitos importantes

- remote: conexão com um repositório remoto
- push: envia mudanças para o remoto
- pull: baixa e integra mudanças do remoto
- fetch: baixa mudanças sem integrar imediatamente

---

## Resumo

Repositórios remotos são fundamentais para colaboração.

Comandos como `git push`, `git pull`, `git fetch` e `git clone` fazem parte do dia a dia de quem trabalha com Git.
