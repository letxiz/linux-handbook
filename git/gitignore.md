# .gitignore no Git

O arquivo `.gitignore` é uma ferramenta muito importante para controlar quais arquivos não devem entrar no controle de versão.

---

## 1. O que é `.gitignore`?

É um arquivo de texto que lista padrões de arquivos e pastas que o Git deve ignorar.

Isso é útil para evitar versionar:

- arquivos temporários
- logs
- pastas de ambiente virtual
- arquivos de configuração sensíveis

---

## 2. Como funciona?

Quando o Git encontra um arquivo ou pasta correspondente ao padrão do `.gitignore`, ele não será rastreado.

Exemplo:

```gitignore
node_modules/
*.log
.env
```

---

## 3. Quando usar?

Use `.gitignore` quando você quiser evitar que arquivos desnecessários ou sensíveis entrem no repositório.

Isso ajuda a manter o projeto mais limpo e seguro.

---

## 4. Exemplos práticos

Ignorar uma pasta:

```gitignore
backup/
```

Ignorar arquivos com determinada extensão:

```gitignore
*.tmp
```

Ignorar um arquivo específico:

```gitignore
config-secreta.txt
```

Ignorar arquivos de ambiente:

```gitignore
.env
```

---

## Conceitos importantes

- `.gitignore` define o que o Git deve ignorar
- ele não remove arquivos já rastreados automaticamente
- padrões podem ser simples ou mais específicos

---

## Resumo

O `.gitignore` é essencial para evitar que arquivos indesejados sejam versionados.

Ele ajuda a manter o repositório organizado, limpo e mais seguro.
