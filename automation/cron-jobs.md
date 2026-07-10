# Cron e Agendamento de Tarefas

## O que é Cron
Cron é o serviço de agendamento tradicional em sistemas Unix/Linux que executa comandos ou scripts em horários programados.

## `crontab`
- `crontab -e`: edita a tabela de crons do usuário atual
- `crontab -l`: lista crons do usuário
- `crontab -r`: remove todos os crons do usuário

## Sintaxe
```
# ┌────────── minuto (0 - 59)
# │ ┌──────── hora (0 - 23)
# │ │ ┌────── dia do mês (1 - 31)
# │ │ │ ┌──── mês (1 - 12)
# │ │ │ │ ┌── dia da semana (0 - 7) (0 ou 7 = domingo)
# * * * * * comando a executar
```
Exemplo:
```
0 2 * * * /home/user/backup.sh
```

## Exemplos
- Executar diariamente às 03:30: `30 3 * * * /path/to/script.sh`
- Executar a cada 15 minutos: `*/15 * * * * /path/to/check.sh`

## Boas práticas
- Use caminhos absolutos em scripts
- Faça logs de saída/erro (`>> /var/log/meu-script.log 2>&1`)
- Teste o script manualmente antes de agendar
- Controle permissões e variáveis de ambiente (crons rodam com ambiente reduzido)
- Evite tarefas que demorem além do próximo agendamento (use travas/lockfiles)
