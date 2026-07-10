# Sistema de Arquivos

Esta página explica como o Linux organiza arquivos e diretórios no sistema.

No Linux, tudo faz parte de uma estrutura hierárquica única que começa em `/`, conhecida como diretório raiz.

---

## 1. O que é o sistema de arquivos?

O sistema de arquivos é a forma como o Linux organiza:

- arquivos
- diretórios
- dispositivos
- dados do sistema

Tudo é armazenado dentro de uma árvore de diretórios.

---

## 2. Diretório raiz (`/`)

O diretório raiz é o ponto de partida da árvore do sistema de arquivos.

```text
/
```

Todos os outros diretórios existem dentro dele.

---

## 3. Estrutura básica do Linux

Exemplo:

```text
/home/leticia/projects
```

Estrutura:

- `/` -> raiz do sistema
- `home` -> diretórios dos usuários
- `leticia` -> diretório do usuário
- `projects` -> pasta criada pelo usuário

---

## 4. Diretórios importantes

### `/home`

Armazena os diretórios dos usuários.

Exemplo:

```text
/home/leticia
```

É o espaço de trabalho pessoal do usuário.

---

### `/etc`

Contém arquivos de configuração do sistema.

Exemplos:

- configurações de rede
- configurações de serviços
- configurações gerais do sistema

---

### `/var`

Armazena dados variáveis do sistema.

Exemplos:

- logs
- cache
- filas
- dados temporários de serviços

---

### `/tmp`

Usado para arquivos temporários.

O conteúdo pode ser removido automaticamente pelo sistema.

---

### `/usr`

Contém programas instalados, bibliotecas e ferramentas.

---

### Outros diretórios comuns

### `/bin`

Armazena comandos essenciais disponíveis para todos os usuários.

Exemplos:

- `ls`
- `cp`
- `mv`

---

### `/sbin`

Contém comandos de administração do sistema, normalmente usados por administradores.

---

### `/lib`

Contém bibliotecas essenciais usadas pelos programas em `/bin` e `/sbin`.

---

### `/proc`

É um sistema de arquivos virtual com informações sobre processos e o kernel.

Exemplos:

- status de processos
- informações de CPU e memória

---

### `/dev`

Representa dispositivos como arquivos (discos, terminais, dispositivos USB, etc.).

---

## 5. Caminhos (paths)

Um caminho representa a localização de um arquivo ou diretório.

Exemplo:

```text
/home/leticia/file.txt
```

---

## 6. Caminho absoluto vs relativo

### Caminho absoluto

Inicia a partir da raiz `/`.

Exemplo:

```text
/home/leticia/projects
```

---

### Caminho relativo

Depende do diretório atual.

Exemplo:

```text
projects/file.txt
```

---

## 7. Navegando pelo sistema de arquivos

Comandos comuns:

```bash
pwd
ls
cd
```

Exemplo:

```bash
cd /home
ls
cd leticia
pwd
```

---

## 8. Conceitos importantes

- O Linux usa uma única árvore de diretórios
- Tudo começa em `/`
- Diretórios organizam arquivos e outros diretórios
- Usuários normalmente trabalham dentro de `/home`
- Configurações importantes ficam em `/etc`

---

## Resumo

O sistema de arquivos do Linux organiza todos os arquivos e diretórios em uma estrutura hierárquica única.

Entender essa estrutura é essencial para:

- navegação
- administração
- automação
- gerenciamento de servidores
- solução de problemas
