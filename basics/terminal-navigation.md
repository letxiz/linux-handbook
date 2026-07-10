# Navegação no Terminal

Esta página foca em comandos práticos usados para navegar pelo sistema de arquivos e trabalhar confortavelmente no terminal.

## 1. Localização atual

### `pwd`

Mostra o diretório de trabalho atual.

```bash
pwd
```

Use sempre que quiser confirmar onde está no sistema de arquivos.

## 2. Listar arquivos e diretórios

### `ls`

Lista o conteúdo do diretório atual.

```bash
ls
ls -a
ls -l
```

Opções comuns:

- `-a` inclui arquivos ocultos
- `-l` mostra listagem detalhada

Arquivos ocultos começam com `.` e não são mostrados por padrão.

Exemplo:

```bash
touch .env
ls
ls -a
```

## 3. Mudando de diretório

### `cd`

Move você entre diretórios.

```bash
cd /etc
cd ..
cd ~
cd project-folder
```

Padrões de uso:

- Caminho absoluto: `cd /etc`
- Diretório pai: `cd ..`
- Diretório home: `cd ~`
- Caminho relativo: `cd project-folder`

## 4. Criando espaço de prática

### `mkdir`

Cria diretórios.

```bash
mkdir practice
mkdir docs
```

### `touch`

Cria arquivos vazios.

```bash
touch notes.txt
touch file1.txt
touch .hidden.txt
```

## 5. Limpar o terminal

### `clear`

Limpa a saída visível do terminal para começar com a tela limpa.

```bash
clear
```

## 6. Fluxos de navegação

### Explorar um diretório

```bash
pwd
ls
cd docs
pwd
ls -a
```

### Criar um workspace e entrar nele

```bash
mkdir linux-practice
cd linux-practice
pwd
```

### Criar diretórios aninhados e navegar entre eles

```bash
mkdir practice
cd practice
mkdir docs
cd docs
pwd
cd ..
```

## 7. Sessão de exemplo

Execute estes comandos em sequência:

```bash
pwd
mkdir linux-practice
cd linux-practice
touch file1.txt
touch .hidden.txt
ls
ls -a
ls -l
mkdir src
cd src
pwd
cd ..
clear
```

O que isso demonstra:

- `pwd` confirma sua localização
- `mkdir` cria um diretório de trabalho
- `touch` cria arquivos para praticar
- `ls` e `ls -a` mostram conteúdo visível e oculto
- `cd` navega pela árvore de diretórios
- `clear` limpa a tela para o próximo passo
