drwxr-xr-x
# Permissões

As permissões no Linux definem quem pode acessar arquivos e diretórios, e quais ações são permitidas.

Elas são uma parte central da segurança e do controle de acesso. Ao atribuir permissões corretamente, o sistema protege dados, limita alterações indesejadas e controla como usuários e serviços interagem com arquivos.

---

## 1. O que são permissões no Linux

No Linux, cada arquivo e diretório possui um conjunto de permissões.

Essas permissões determinam:

- quem pode ler um arquivo
- quem pode modificar um arquivo
- quem pode executar um arquivo como programa
- quem pode entrar ou gerenciar um diretório

As permissões ajudam o Linux a aplicar regras básicas de segurança entre usuários, grupos, aplicações e processos do sistema.

Na prática, permissões são importantes porque:

- protegem arquivos sensíveis
- previnem alterações acidentais
- controlam acessos compartilhados
- melhoram a segurança do sistema

---

## 2. Tipos de permissão

O Linux usa três permissões básicas:

| Símbolo | Nome | Significado para arquivos | Significado para diretórios |
| --- | --- | --- | --- |
| `r` | Leitura | Ver o conteúdo do arquivo | Listar o conteúdo do diretório |
| `w` | Gravação | Modificar ou sobrescrever o arquivo | Criar, remover ou renomear itens no diretório |
| `x` | Execução | Executar o arquivo como programa ou script | Entrar no diretório com comandos como `cd` |

### Exemplos práticos

- `r` em arquivo permite abrir e ler
- `w` em arquivo permite editar
- `x` em arquivo permite executar (se for executável)
- `r` em diretório permite ver seu conteúdo
- `w` em diretório permite adicionar ou remover arquivos (depende de propriedade)
- `x` em diretório permite acessá-lo

Exemplo de uso:

```bash
./script.sh
```

Esse comando só funciona se o arquivo tiver permissão de execução.

---

## 3. Visualizando permissões

A forma mais comum de checar permissões é com:

```bash
ls -l
```

Esse comando mostra uma listagem detalhada, incluindo permissões, dono, tamanho e data de modificação.

Exemplo de saída:

```txt
-rw-r--r-- 1 leticia developers 1200 May 20 10:30 file.txt
```

Cada parte tem um significado:

| Campo | Exemplo | Significado |
| --- | --- | --- |
| String de permissões | `-rw-r--r--` | Tipo e permissões do arquivo |
| Número de links | `1` | Número de hard links |
| Dono | `leticia` | Usuário proprietário do arquivo |
| Grupo | `developers` | Grupo associado ao arquivo |
| Tamanho | `1200` | Tamanho em bytes |
| Data | `May 20 10:30` | Data da última modificação |
| Nome | `file.txt` | Nome do arquivo |

Para iniciantes, o campo mais importante é a primeira string, pois mostra tipo e estrutura de permissões.

Em prática, `ls -l` é útil para:

- verificar se um arquivo é executável
- confirmar o proprietário de um arquivo
- checar qual grupo está associado
- solucionar erros de "permission denied"

---

## 4. Entendendo a string de permissões

A string de permissões tem 10 caracteres.

Exemplo:

```txt
-rw-r--r--
```

Divisão:

| Posição | Exemplo | Significado |
| --- | --- | --- |
| 1 | `-` | Tipo de entrada (arquivo/diretório) |
| 2-4 | `rw-` | Permissões do dono |
| 5-7 | `r--` | Permissões do grupo |
| 8-10 | `r--` | Permissões de outros usuários |

### Tipo de entrada

O primeiro caractere indica se é arquivo ou diretório:

- `-` = arquivo regular
- `d` = diretório

Exemplos:

```txt
-rw-r--r--
drwxr-xr-x
```

### Dono, Grupo e Outros

As permissões são divididas em três classes:

- Dono: usuário proprietário
- Grupo: usuários do grupo associado
- Outros: todos os demais usuários

Para `-rw-r--r--`:

- Dono pode ler e escrever
- Grupo pode somente ler
- Outros podem somente ler

---

## 5. Usando chmod

O comando `chmod` altera permissões de arquivos ou diretórios.

### Modo simbólico

Exemplo:

```bash
chmod +x script.sh
```

Isso adiciona permissão de execução ao arquivo.

Padrões simbólicos comuns:

- `chmod +x script.sh` adiciona execução
- `chmod -w file.txt` remove gravação
- `chmod u+x script.sh` adiciona execução apenas para o dono

### Modo numérico

Exemplo:

```bash
chmod 755 script.sh
```

Os valores numéricos são:

- `4` = leitura
- `2` = escrita
- `1` = execução

Os três dígitos representam:

- primeiro: dono
- segundo: grupo
- terceiro: outros

| Modo numérico | Significado |
| --- | --- |
| `777` | Dono, grupo e outros podem ler, escrever e executar |
| `755` | Dono pode ler, escrever, executar; grupo e outros podem ler e executar |
| `644` | Dono pode ler e escrever; grupo e outros só podem ler |

Exemplos:

```bash
chmod 777 shared-script.sh
chmod 755 deploy.sh
chmod 644 notes.txt
```

### Orientações práticas

- `777` geralmente é permissivo demais; evite salvo necessidade específica
- `755` é comum para scripts executáveis e diretórios
- `644` é comum para arquivos de configuração e textos

---

## 6. Usando chown

O comando `chown` altera o proprietário de arquivos.

Exemplo:

```bash
chown user file.txt
```

Isso muda o dono de `file.txt` para `user`.

Também é possível mudar dono e grupo:

```bash
chown user:developers file.txt
```

Casos de uso comuns:

- corrigir propriedade após copiar arquivos com privilégios elevados
- atribuir arquivos à conta de serviço correta
- gerenciar diretórios compartilhados

---

## 6.1 Comandos do dia a dia

Alterar recursivamente (diretório e tudo dentro dele):

```bash
sudo chown -R www-data:www-data /var/www/site
sudo chmod -R 755 /var/www/site
```

Padrão seguro para sites: diretórios `755` e arquivos `644`.

```bash
sudo find /var/www/site -type d -exec chmod 755 {} +
sudo find /var/www/site -type f -exec chmod 644 {} +
```

Tornar um script executável:

```bash
chmod +x script.sh
./script.sh
```

Alterar só o grupo:

```bash
sudo chgrp devs relatorio.txt
```

Arquivos sensíveis:

```bash
chmod 600 ~/.ssh/id_ed25519     # chave privada: só o dono lê/escreve
chmod 700 ~/.ssh
chmod 600 .env                  # arquivos com senhas
```

### `umask` — permissão padrão de novos arquivos

```bash
umask          # normalmente 0022 → arquivos 644, diretórios 755
umask 027      # novos arquivos sem acesso para "outros"
```

### Permissões especiais

| Permissão | Numérico | Efeito | Exemplo |
| --- | --- | --- | --- |
| SUID | `4000` | Executa com as permissões do dono | `/usr/bin/passwd` |
| SGID | `2000` | Em diretórios, novos arquivos herdam o grupo | pastas compartilhadas |
| Sticky bit | `1000` | Só o dono apaga seus arquivos | `/tmp` |

```bash
sudo chmod g+s /srv/compartilhado    # SGID em diretório de equipe
sudo chmod +t /srv/publico           # sticky bit
```

### Diagnóstico de "Permission denied"

```bash
ls -l arquivo
namei -l /var/www/site/index.html   # mostra a permissão de cada diretório do caminho
id                                  # seus grupos
```

---

## 7. Conceitos importantes

### Usuário root

O usuário `root` é o superusuário no Linux.

Root tem amplo controle sobre o sistema e pode contornar restrições normais. Por isso, comandos executados como root devem ser usados com cautela.

### Segurança de arquivos

Permissões são uma das primeiras camadas de segurança em arquivos.

Se permissões estiverem muito abertas, usuários não autorizados podem ler, alterar ou executar arquivos. Se estiverem muito restritivas, serviços legítimos podem falhar.

### Dono vs Grupo

O dono define o usuário principal responsável pelo arquivo.

O grupo permite compartilhar acesso com vários usuários sem configurar permissões individualmente.

Isso é útil em ambientes de equipe, servidores compartilhados e diretórios de aplicações.

### Por que permissões importam

Permissões importam porque:

- protegem arquivos críticos
- evitam alterações acidentais
- suportam ambientes multiusuário
- reduzem riscos de segurança
- controlam execução de scripts e programas

---

## 8. Resumo

As permissões no Linux são essenciais para controlar acesso a arquivos e diretórios.

São uma habilidade fundamental para:

- administração de sistemas
- gerenciamento de servidores
- automação
- fluxos DevOps
- segurança

Entender permissões ajuda a trabalhar com mais segurança, solucionar problemas de acesso e administrar sistemas Linux com confiança.
