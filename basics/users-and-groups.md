# Usuários e Grupos

O Linux é um sistema multiusuário.

Isso significa que várias pessoas podem usar o mesmo sistema, cada uma com suas permissões e níveis de acesso.

Gerenciar usuários e grupos é uma das bases da segurança e administração no Linux.

---

## 1. O que são usuários?

Um usuário representa uma conta no sistema.

Cada usuário possui:

- nome
- senha
- permissões
- diretório home
- identificador único

Exemplos:

- usuário comum
- administrador
- usuário de serviço do sistema

---

## 2. O que são grupos?

Grupos são usados para organizar usuários.

Eles ajudam a controlar:

- permissões
- acesso
- arquivos compartilhados
- ambientes de trabalho

Em vez de configurar permissões usuário a usuário, o Linux permite aplicar permissões a todo um grupo.

---

## 3. Exemplo simples

Usuário:

```text
leticia
```

Grupo:

```text
developers
```

Todos os usuários do grupo `developers` podem compartilhar certos direitos e permissões.

---

## 4. Comando `whoami`

Mostra o usuário atualmente logado.

```bash
whoami
```

Exemplo de saída:

```text
leticia
```

---

## 5. Comando `id`

Mostra informações completas sobre o usuário.

```bash
id
```

Exemplo:

```text
uid=1000(leticia) gid=1000(leticia) groups=1000(leticia),27(sudo)
```

---

## 6. Entendendo UID e GID

### UID (User ID)

É o identificador único do usuário.

Cada usuário tem um UID diferente.

---

### GID (Group ID)

É o identificador do grupo primário do usuário.

---

## 7. Diretório home

Cada usuário tem um diretório pessoal em:

```text
/home
```

Exemplo:

```text
/home/leticia
```

Esse diretório normalmente armazena:

- arquivos pessoais
- projetos
- configurações do usuário

---

## 8. Usuário root

O usuário `root` é o administrador do sistema Linux.

Ele tem controle total sobre:

- arquivos
- usuários
- permissões
- serviços
- configurações do sistema

Root pode modificar qualquer parte do sistema.

---

## 9. Comando `sudo`

`sudo` permite executar comandos com privilégios administrativos.

Exemplo:

```bash
sudo apt update
```

O sistema pode pedir a senha do usuário para confirmar a ação.

---

## 10. Criando usuários

### `useradd`

Cria um novo usuário.

```bash
sudo useradd username
```

---

## 11. Verificando grupos

### `groups`

Mostra os grupos do usuário atual.

```bash
groups
```

---

## 12. Conceitos importantes

- O Linux é um sistema multiusuário
- Cada usuário tem permissões específicas
- Grupos facilitam o gerenciamento de acesso
- Root tem controle total do sistema
- `sudo` concede privilégios temporários

---

## 13. Resumo rápido

| Conceito | Significado |
| --- | --- |
| Usuário | conta do sistema |
| Grupo | conjunto de usuários |
| UID | identificador do usuário |
| GID | identificador do grupo |
| Root | administrador do sistema |
| sudo | executar comandos como administrador |

---

## Sumário final

Usuários e grupos são fundamentais para:

- segurança
- controle de acesso
- administração do sistema
- servidores Linux
- automação
- ambientes DevOps
