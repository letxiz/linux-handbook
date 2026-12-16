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

Na prática, use as opções que criam o diretório home e definem o shell:

```bash
sudo useradd -m -s /bin/bash username
sudo passwd username
```

### `adduser` (Debian/Ubuntu)

Versão interativa e mais amigável: cria home, define senha e dados em um único passo.

```bash
sudo adduser username
```

---

## 11. Gerenciando usuários no dia a dia

| Tarefa | Comando |
| --- | --- |
| Definir/alterar senha | `sudo passwd username` |
| Alterar a própria senha | `passwd` |
| Adicionar a um grupo (sem remover dos outros) | `sudo usermod -aG grupo username` |
| Dar acesso ao `sudo` (Ubuntu) | `sudo usermod -aG sudo username` |
| Dar acesso ao `sudo` (RHEL/Fedora) | `sudo usermod -aG wheel username` |
| Alterar o shell | `sudo usermod -s /bin/bash username` |
| Bloquear conta | `sudo usermod -L username` |
| Desbloquear conta | `sudo usermod -U username` |
| Remover usuário | `sudo userdel username` |
| Remover usuário e home | `sudo userdel -r username` |
| Ver validade da senha | `sudo chage -l username` |
| Trocar para outro usuário | `su - username` |
| Executar comando como outro usuário | `sudo -u www-data comando` |

> ⚠️ Sempre use `-aG` com `usermod`. Apenas `-G` **substitui** todos os grupos do usuário.

Após adicionar um usuário a um grupo, ele precisa sair e entrar novamente (ou usar `newgrp grupo`) para a mudança valer.

---

## 12. Gerenciando grupos

```bash
groups                       # grupos do usuário atual
groups username              # grupos de outro usuário
sudo groupadd devs           # criar grupo
sudo gpasswd -d username devs   # remover usuário do grupo
sudo groupdel devs           # apagar grupo
getent group devs            # membros do grupo
```

---

## Arquivos importantes

| Arquivo | Conteúdo |
| --- | --- |
| `/etc/passwd` | Lista de usuários (nome, UID, GID, home, shell) |
| `/etc/shadow` | Senhas criptografadas (somente root) |
| `/etc/group` | Lista de grupos e membros |
| `/etc/sudoers` | Regras do sudo (edite **apenas** com `sudo visudo`) |

Consultas úteis:

```bash
getent passwd username       # dados de um usuário
cut -d: -f1 /etc/passwd      # lista todos os usuários
who                          # quem está logado
last                         # histórico de logins
```

---

## 13. Conceitos importantes

- O Linux é um sistema multiusuário
- Cada usuário tem permissões específicas
- Grupos facilitam o gerenciamento de acesso
- Root tem controle total do sistema
- `sudo` concede privilégios temporários

---

## 14. Resumo rápido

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
