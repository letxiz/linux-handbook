# Monitoramento de Memória

## O que é a memória?

A memória RAM (Random Access Memory) é responsável por armazenar temporariamente os dados e programas que estão sendo utilizados pelo sistema operacional e pelos processos em execução.

Diferente do armazenamento em disco, a memória RAM é volátil, ou seja, seus dados são perdidos quando o computador é desligado.

---

## Por que monitorar a memória?

O monitoramento da memória permite identificar problemas relacionados ao consumo excessivo de RAM e à falta de recursos para execução dos processos.

Quando a memória disponível é insuficiente, o sistema pode:

- Apresentar lentidão.
- Utilizar memória Swap com maior frequência.
- Encerrar processos automaticamente.
- Comprometer o desempenho das aplicações.

---

## O que pode ser analisado?

Durante o monitoramento da memória, é comum analisar:

- Memória total instalada.
- Memória em uso.
- Memória livre.
- Memória disponível.
- Uso da memória Swap.
- Processos que mais consomem memória.

---

## Ferramentas para monitoramento

Neste capítulo serão apresentados os seguintes comandos:

- free
- top
- htop
- vmstat

Cada ferramenta fornece informações diferentes sobre a utilização da memória.

---

## Comando `free`

### O que é?

O comando `free` exibe informações sobre o uso da memória RAM e da memória Swap.

### Sintaxe

```bash
free -h
```

### O que observar?

- Total de memória.
- Memória utilizada.
- Memória livre.
- Memória disponível.
- Uso da Swap.

---

## Comando `top`

### O que é?

Além de monitorar a CPU, o `top` também apresenta informações sobre o consumo de memória e permite identificar processos que utilizam mais recursos.

```bash
top
```

---

## Comando `htop`

### O que é?

O `htop` oferece uma interface mais amigável para visualizar o consumo de memória e os processos ativos.

```bash
htop
```

---

## Comando `vmstat`

### O que é?

O `vmstat` fornece estatísticas sobre memória, processos, CPU e paginação.

```bash
vmstat
```

---

## Boas práticas

- Verifique periodicamente o consumo de memória.
- Observe o uso da memória Swap.
- Identifique processos com consumo elevado.
- Analise o comportamento da memória antes de reiniciar serviços ou aplicações.

---

## Resumo

- A memória RAM armazena temporariamente os dados utilizados pelo sistema.
- O monitoramento ajuda a identificar gargalos e problemas de desempenho.
- O comando `free` apresenta uma visão geral da memória.
- `top` e `htop` permitem acompanhar o consumo em tempo real.
- `vmstat` fornece estatísticas detalhadas sobre o sistema.