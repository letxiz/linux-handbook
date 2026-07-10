# Variáveis em Bash

Variáveis armazenam valores que podem ser usados durante a execução do script.

## Definição e leitura

```bash
name="Leticia"
echo $name
```

Não use espaços ao definir variáveis (`name = value` é incorreto).

## Tipos de variáveis

- Strings: `greeting="Olá"`
- Números: `count=5`
- Arrays: `arr=(one two three)` e acesso `${arr[0]}`

## Variáveis de ambiente

Variáveis exportadas ficam disponíveis para processos-filhos:

```bash
export PATH="$PATH:/opt/bin"
```

## Variáveis especiais

- `$0` - nome do script
- `$1`, `$2`, ... - argumentos posicionais
- `$#` - número de argumentos
- `$@` - todos os argumentos
- `$?` - código de saída do último comando
- `$$` - PID do processo atual

## Substituição de comando

Você pode capturar a saída de um comando em uma variável:

```bash
today=$(date +%F)
echo $today
```

## Boas práticas

- Use nomes descritivos
- Use `local` dentro de funções para evitar poluir o escopo global
- Cite variáveis entre aspas quando possível: `"$var"` para evitar problemas com espaços

Variáveis são essenciais para tornar scripts parametrizáveis e flexíveis.
