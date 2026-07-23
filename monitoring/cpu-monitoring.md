# Monitoramento da CPU

## O que é a CPU?

A CPU (Central Processing Unit), também conhecida como processador, é o componente responsável por executar instruções e processar as tarefas do sistema operacional e dos programas.

Toda ação realizada no computador, como abrir um navegador, executar um script ou iniciar um serviço, utiliza a CPU.

---

## O que significa monitorar a CPU?

Monitorar a CPU significa acompanhar como o processador está sendo utilizado pelo sistema.

Esse monitoramento permite identificar situações como:

- Alto consumo de processamento.
- Processos utilizando CPU em excesso.
- Sobrecarga do sistema.
- Baixo desempenho.

Essas informações ajudam na identificação de gargalos e na solução de problemas.

---

## O que pode ser analisado?

Durante o monitoramento da CPU, os principais indicadores são:

- Uso da CPU (%)
- Load Average
- Processos que mais consomem CPU
- Tempo de atividade (uptime)

---

## Ferramentas para monitorar a CPU

O Linux oferece diversas ferramentas para acompanhar o uso do processador.

Neste capítulo serão apresentados os seguintes comandos:

- top
- htop
- uptime
- mpstat (opcional)

Cada ferramenta apresenta informações diferentes sobre o estado da CPU.

---

## Comando `top`

### O que é?

O `top` exibe informações em tempo real sobre o sistema.

Entre os dados apresentados estão:

- Uso da CPU
- Uso da memória
- Processos em execução
- Tempo de atividade

### Sintaxe

```bash
top
```

### Exemplo

```bash
top
```

### Quando utilizar?

Utilize o `top` quando desejar acompanhar o sistema em tempo real e identificar quais processos estão consumindo mais recursos.

---

## Comando `htop`

### O que é?

O `htop` é uma versão mais moderna e interativa do `top`.

Ele oferece uma interface mais organizada e facilita a navegação pelos processos.

### Sintaxe

```bash
htop
```

> Em algumas distribuições pode ser necessário instalar o `htop`.

---

## Comando `uptime`

### O que é?

O comando `uptime` mostra há quanto tempo o sistema está ligado e informa o **Load Average**.

### Sintaxe

```bash
uptime
```

### Exemplo de saída

```text
15:42:18 up 3 days, 2:15, 2 users, load average: 0.35, 0.28, 0.22
```

---

## O que é Load Average?

O Load Average representa a quantidade média de processos aguardando ou utilizando a CPU.

São apresentados três valores:

- Último 1 minuto
- Últimos 5 minutos
- Últimos 15 minutos

Quanto maior esse valor, maior é a carga sobre o processador.

---

## Boas práticas

- Verifique regularmente o consumo da CPU.
- Identifique processos com uso excessivo.
- Compare o uso da CPU com o consumo de memória.
- Analise os logs caso o uso permaneça elevado.

---

## Resumo

- A CPU executa as tarefas do sistema.
- Monitorar a CPU ajuda a identificar gargalos.
- `top` fornece informações em tempo real.
- `htop` apresenta uma interface mais amigável.
- `uptime` informa o tempo de atividade e o Load Average.