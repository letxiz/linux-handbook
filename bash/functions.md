# Funções em Bash

Funções permitem agrupar comandos e reutilizar lógica dentro de scripts.

## Sintaxe básica

```bash
my_function() {
	# comandos
}

# chamar a função
my_function
```

## Exemplo

```bash
greet() {
	local name="$1"
	echo "Olá, $name"
}

greet "Leticia"
```

## Passando argumentos

Argumentos da função ficam em `$1`, `$2`, ... e o número total em `$#`.

Exemplo:

```bash
sum() {
	echo $(($1 + $2))
}

sum 3 4 # imprime 7
```

## Variáveis locais

Use `local` para evitar poluir o escopo global:

```bash
myfunc() {
	local tmp="value"
	echo $tmp
}
```

## Valores de retorno

Funções retornam um código de saída (0 = sucesso). Para retornar valores use `echo` e capture a saída.

```bash
get_date() {
	date +%F
}

today=$(get_date)
echo "Hoje: $today"
```

## Boas práticas

- Mantenha funções pequenas e com responsabilidade única
- Use nomes descritivos
- Documente parâmetros e retornos
- Use `local` para variáveis internas

Funções tornam scripts mais legíveis e reutilizáveis.
