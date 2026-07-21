# Fundamentos do Git

Git é uma ferramenta essencial para controlar mudanças em arquivos e colaborar em projetos.

Ele é usado para:

- registrar alterações de código
- voltar a versões anteriores
- trabalhar em equipe sem perder histórico
- organizar projetos de forma segura e rastreável

---

## 1. O que é Git?

Git é um sistema de controle de versão distribuído.

Isso significa que ele acompanha as alterações feitas em arquivos ao longo do tempo e permite recuperar versões anteriores quando necessário.

---

## 2. O que é controle de versão?

Controle de versão é o processo de registrar e gerenciar mudanças em um projeto.

Em vez de salvar várias cópias manualmente, o Git mantém um histórico organizado.

Exemplo:

- versão 1: arquivo inicial
- versão 2: ajustes feitos
- versão 3: correções finais

Com isso, é possível entender o que mudou, quando mudou e por quê.

---

## 3. Por que usar Git?

O Git é muito útil porque:

- preserva o histórico do projeto
- facilita a recuperação de erros
- ajuda na colaboração entre pessoas
- organiza mudanças em diferentes etapas
- permite trabalhar com branches e merges

---

## 4. Git × GitHub

### Git

É a ferramenta local de versionamento instalada no computador.

### GitHub

É uma plataforma online para hospedar repositórios Git e facilitar colaboração.

Resumo simples:

```text
Git = ferramenta de versionamento
GitHub = plataforma para compartilhar e colaborar
```

---

## 5. Repositório

Um repositório, ou repo, é um local onde o projeto e seu histórico ficam armazenados.

Ele pode existir:

- localmente no computador
- remotamente em serviços como GitHub, GitLab ou Bitbucket

---

## 6. Área de trabalho (Working Directory)

É a pasta onde os arquivos do projeto realmente estão sendo editados.

Quando você altera um arquivo, essa mudança fica primeiro na área de trabalho.

---

## 7. Staging Area

A staging area é uma etapa intermediária entre a área de trabalho e o histórico do Git.

Ela funciona como uma “lista de mudanças prontas para serem salvas”.

Exemplo:

1. você edita um arquivo
2. adiciona esse arquivo ao staging
3. cria um commit com tudo que estava preparado

---

## 8. Repositório Local

O repositório local é o Git presente no seu computador.

Ele guarda:

- arquivos do projeto
- histórico de commits
- branches locais

É onde você normalmente trabalha primeiro.

---

## 9. Repositório Remoto

O repositório remoto fica em outro local, geralmente na internet.

Ele serve para:

- compartilhar o projeto
- sincronizar trabalho entre máquinas
- colaborar com outras pessoas

Exemplo:

```bash
git remote add origin https://github.com/usuario/projeto.git
```

---

## Comandos principais

```bash
git init
git status
git add .
git commit -m "mensagem"
```

---

## Exemplos práticos

Criar um repositório novo:

```bash
git init
```

Verificar o estado atual:

```bash
git status
```

Adicionar mudanças:

```bash
git add README.md
```

Salvar as mudanças:

```bash
git commit -m "Adiciona README inicial"
```

---

## Conceitos importantes

- commit: registra uma versão do projeto
- staging: prepara mudanças antes de salvar
- histórico: guarda todas as versões anteriores
- repositório remoto: local de compartilhamento e sincronização

---

## Resumo

Git é a base para controlar versões de projetos de forma organizada.

Ele ajuda a:

- registrar mudanças
- recuperar versões antigas
- colaborar com outras pessoas
- manter um histórico confiável

Se você entender o fluxo de trabalho do Git, fica muito mais fácil aprender os próximos conceitos como commits, branches e merges.
