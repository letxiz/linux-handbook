# Monitoramento no Linux

## O que é monitoramento?

Monitoramento é o processo de acompanhar o estado e o funcionamento de um sistema operacional.

Seu principal objetivo é identificar problemas, analisar o consumo de recursos e verificar se todos os componentes do sistema estão funcionando corretamente.

Em ambientes de produção, o monitoramento é essencial para manter a disponibilidade dos serviços e detectar falhas antes que elas afetem os usuários.

---

## O que pode ser monitorado?

Praticamente tudo em um sistema Linux pode ser monitorado.

Os principais recursos são:

- Processador (CPU)
- Memória RAM
- Disco
- Processos
- Serviços
- Logs
- Rede

Cada recurso fornece informações importantes sobre a saúde do sistema.

---

## O que significa monitorar um sistema?

Monitorar significa observar continuamente como o sistema está se comportando.

Por exemplo:

- A CPU está sendo muito utilizada?
- Há memória RAM suficiente?
- O disco está quase cheio?
- Algum serviço foi interrompido?
- Existe algum processo consumindo recursos em excesso?

Responder essas perguntas ajuda a encontrar problemas rapidamente.

---

## Monitoramento preventivo

Nem sempre o monitoramento é realizado apenas quando ocorre um problema.

Em muitos casos ele é utilizado para prevenir falhas.

Alguns exemplos:

- Verificar diariamente o espaço em disco.
- Acompanhar o uso da memória.
- Confirmar se os serviços estão ativos.
- Identificar aumentos inesperados no consumo de CPU.

Essa prática reduz o risco de indisponibilidade do sistema.

---

## Monitoramento corretivo

Quando um problema acontece, o monitoramento auxilia na investigação da causa.

Por exemplo:

Um site está lento.

O administrador pode verificar:

1. Uso da CPU.
2. Consumo de memória.
3. Espaço em disco.
4. Processos ativos.
5. Status dos serviços.
6. Logs do sistema.

Essas informações ajudam a localizar a origem do problema.

---

## Ferramentas de monitoramento

O Linux possui diversas ferramentas para monitoramento.

Ao longo desta documentação serão apresentadas ferramentas como:

- top
- htop
- ps
- free
- df
- du
- systemctl
- journalctl

Cada uma possui uma finalidade específica.

---

## Resumo

Monitoramento é uma atividade essencial na administração de sistemas Linux.

Seu objetivo é acompanhar o estado do sistema, identificar problemas, prevenir falhas e garantir que os serviços permaneçam disponíveis.
