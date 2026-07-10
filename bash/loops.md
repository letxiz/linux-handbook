# Loops (Laços) em Bash

Loops permitem repetir comandos várias vezes.

## `for` loop

```bash
for i in 1 2 3
do
	echo $i
done
```

Também é comum iterar sobre arquivos:

```bash
for file in /var/log/*.log
do
	echo "Processando $file"
done
```

## `while` loop

Executa enquanto uma condição for verdadeira:

```bash
i=0
while [ $i -lt 5 ]
do
	echo $i
	i=$((i+1))
done
```

## `until` loop

Executa até a condição tornar-se verdadeira:

```bash
counter=0
until [ $counter -ge 3 ]
do
	echo $counter
	counter=$((counter+1))
done
```

## Controle de fluxo

- `break` sai do loop
- `continue` pula para a próxima iteração

Exemplo com `break`:

```bash
for i in 1 2 3 4 5
do
	if [ $i -eq 3 ]; then
		break
	fi
	echo $i
done
```

## Boas práticas

- Evite loops infinitos sem condição de parada
- Prefira ferramentas como `find` e `xargs` para processamento em lote quando apropriado
- Mantenha corpo do loop leve para desempenho

Loops são ferramentas poderosas para automação e processamento repetitivo.
