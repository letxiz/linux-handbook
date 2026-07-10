# Condicionais em Bash

Condicionais são usadas para tomar decisões em scripts Bash.

Elas permitem que o sistema execute comandos diferentes dependendo de uma condição.

Pense assim:

Se algo acontecer,
então faça isto.

## Estrutura básica `if`

```bash
if [ condição ]
then
	comando
fi
```

## Exemplo simples

```bash
if [ 5 -gt 3 ]
then
	echo "Verdadeiro"
fi
```

Explicação:

- `5 -gt 3`: verifica se 5 é maior que 3
- `echo`: imprime uma mensagem
- `fi`: fecha o bloco `if`

## Comparações comuns

| Operador | Significado |
| --- | --- |
| `-eq` | igual a |
| `-ne` | diferente de |
| `-gt` | maior que |
| `-lt` | menor que |
| `-ge` | maior ou igual |
| `-le` | menor ou igual |

## Exemplos

Igualdade:

```bash
if [ 10 -eq 10 ]
then
	echo "Igual"
fi
```

Maior que:

```bash
if [ 20 -gt 10 ]
then
	echo "Maior"
fi
```

Diferente:

```bash
if [ 5 -ne 3 ]
then
	echo "Diferente"
fi
```

## `if` + `else`

`else` executa uma ação alternativa quando a condição for falsa.

```bash
if [ 5 -gt 10 ]
then
	echo "Verdadeiro"
else
	echo "Falso"
fi
```

## `if` + `elif`

Usado para múltiplas condições.

```bash
if [ "$age" -lt 18 ]
then
	echo "Menor"
elif [ "$age" -ge 18 ]
then
	echo "Adulto"
fi
```

## Comparando strings

Exemplo:

```bash
name="Leticia"

if [ "$name" = "Leticia" ]
then
	echo "Correto"
fi
```

## Recebendo entrada com `read`

```bash
read age

if [ "$age" -ge 18 ]
then
	echo "Adulto"
else
	echo "Menor"
fi
```

## Conceitos importantes

- `if` cria condições
- `then` executa comandos
- `else` executa alternativa
- `elif` adiciona condições
- `fi` fecha o bloco

## Resumo rápido

- `if` = condição
- `then` = executar ação
- `else` = alternativa
- `elif` = nova condição
- `fi` = fim do `if`

## Aplicações reais

Condicionais são amplamente usadas em:

- automação
- scripts de servidor
- validação de usuários
- backups
- monitoramento
- deploys
- fluxos DevOps

## Exemplo simples de validação

```bash
#!/bin/bash

read password

if [ "$password" = "linux123" ]
then
	echo "Acesso permitido"
else
	echo "Acesso negado"
fi
```

Isso cria um fluxo simples de validação usando condicional.
