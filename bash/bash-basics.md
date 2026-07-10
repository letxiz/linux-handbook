# Fundamentos do Bash

O Bash é um dos componentes mais importantes do Linux.

É usado para:

- executar comandos
- automatizar tarefas
- criar scripts
- gerenciar sistemas

Aprender Bash é essencial para:

- Linux
- Administração de Sistemas
- DevOps
- automação
- servidores

---

## 1. O que é o Bash?

Bash significa:

```text
Bourne Again Shell
```

É um shell do Linux.

Um shell é o programa responsável por:

- interpretar comandos
- executar ações no sistema
- conectar o usuário ao sistema operacional

---

## 2. Terminal vs Shell

### Terminal

É a interface onde você digita comandos.

### Shell

É o interpretador que executa os comandos digitados.

---

## Resumo simples

```text
Terminal = interface
Shell = interpretador de comandos
Bash = um shell do Linux
```

---

## 3. Verificando o shell atual

Comando:

```bash
echo $SHELL
```

Exemplo de saída:

```bash
/bin/bash
```

---

## 4. Executando comandos

O Bash executa comandos digitados no terminal.

Exemplo:

```bash
pwd
ls
whoami
```

Cada comando executa uma ação no sistema.

---

## 5. Comando `echo`

`echo` exibe mensagens no terminal.

Exemplo:

```bash
echo "Olá Linux"
```

Saída:

```text
Olá Linux
```

---

## 6. Variáveis

Variáveis armazenam valores temporários.

Exemplo:

```bash
nome="Leticia"
```

Para acessar o valor:

```bash
echo $nome
```

Saída:

```text
Leticia
```

---

## 7. Entrada do usuário (`read`)

O comando `read` recebe informação digitada pelo usuário.

Exemplo:

```bash
read nome
echo $nome
```

O Bash armazena o valor digitado na variável `nome`.

---

## 8. Scripts Bash

Um script Bash é um arquivo contendo vários comandos.

Exemplo:

```bash
#!/bin/bash

echo "Iniciando script"
pwd
whoami
```

---

## 9. Shebang (`#!/bin/bash`)

A primeira linha do script:

```bash
#!/bin/bash
```

indica que o script deve ser executado usando o Bash.

---

## 10. Executando scripts

Primeiro:

```bash
chmod +x script.sh
```

Depois:

```bash
./script.sh
```

---

## 11. Estruturas condicionais (`if`)

Permitem tomar decisões.

Exemplo:

```bash
if [ 5 -gt 3 ]
then
	echo "Verdadeiro"
fi
```

---

## 12. Loops

Loops são usados para repetição.

Exemplo:

```bash
for i in 1 2 3
do
	echo $i
done
```

Saída:

```text
1
2
3
```

---

## 13. Conceitos importantes

- Bash é um shell do Linux
- Scripts automatizam tarefas
- Variáveis armazenam dados
- `echo` exibe mensagens
- `read` recebe entrada
- `if` cria condições
- Loops executam repetições

---

## 14. Aplicações reais do Bash

O Bash é amplamente usado para:

- automação de servidores
- backups
- deploys
- monitoramento
- administração Linux
- scripts DevOps
- tarefas agendadas com cron

---

## 15. Resumo final

O Bash é uma das ferramentas mais importantes no ecossistema Linux.

Aprender Bash permite:

- automatizar tarefas
- gerenciar sistemas
- criar scripts
- trabalhar com servidores
- avançar para funções em DevOps e infraestrutura
