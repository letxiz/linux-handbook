# Scripts de Monitoramento

Scripts simples ajudam a detectar condições de alerta antes que virem incidentes.

## O que monitorar
- Uso de CPU
- Uso de memória
- Uso de disco
- Processo específico (ex.: php-fpm, apache2)
- Status de serviços (systemd)

## Exemplos de verificações
- CPU: `top -bn1 | head -n5` ou `mpstat`
- Memória: `free -h`
- Disco: `df -h` e `du` para diretórios grandes
- Processo: `pgrep -fl nome_do_processo` ou `ps aux | grep`
- Serviços: `systemctl is-active nome.service`

## Integração
- Logar saída e enviar alertas por e-mail ou webhook
- Executar checks via cron e agregar em um painel (Prometheus, Zabbix)

## Boas práticas
- Scripts devem retornar códigos de saída (0 = ok, !=0 = erro)
- Filtrar ruído: defina thresholds sensíveis
- Evite rodar checks a cada segundo; ajuste frequência conforme criticidade
