# Scripts de Monitoramento

Scripts simples ajudam a detectar condições de alerta antes que virem incidentes.

---

## O que monitorar

| Recurso | Comando de verificação | Script |
|---------|------------------------|--------|
| CPU / carga | `uptime`, `top -bn1 \| head -n 5` | — |
| Memória | `free -h` | [memory-check.sh](scripts/memory-check.sh) |
| Disco | `df -h`, `df -i` | [disk-usage.sh](scripts/disk-usage.sh) |
| Processo específico | `pgrep -a php-fpm` | — |
| Serviços (systemd) | `systemctl is-active nginx` | [service-status.sh](scripts/service-status.sh) |
| Site / API | `curl -s -o /dev/null -w "%{http_code}" URL` | — |
| Visão geral | — | [system-report.sh](scripts/system-report.sh) |

---

## Exemplos de verificações

### Carga da CPU acima do número de núcleos

```bash
load=$(cut -d' ' -f1 /proc/loadavg)
cores=$(nproc)
if awk -v l="$load" -v c="$cores" 'BEGIN {exit !(l > c)}'; then
  echo "ALERTA: load $load maior que $cores núcleos"
fi
```

### Processo rodando

```bash
pgrep -x nginx > /dev/null || echo "ALERTA: nginx não está rodando"
```

### Site respondendo

```bash
code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 https://meusite.com)
[[ "$code" == "200" ]] || echo "ALERTA: site retornou $code"
```

### Certificado SSL perto de expirar

```bash
echo | openssl s_client -servername meusite.com -connect meusite.com:443 2>/dev/null \
  | openssl x509 -noout -enddate
```

---

## Enviando alertas

Registrar no log do sistema:

```bash
logger -t monitor "disco acima do limite"
```

Webhook (Slack, Discord, Teams, etc.):

```bash
curl -s -X POST -H "Content-Type: application/json" \
  -d '{"text": "ALERTA: disco em 92% no servidor web1"}' \
  "$WEBHOOK_URL"
```

Combinando com os scripts do repositório:

```bash
/opt/scripts/disk-usage.sh 85 > /tmp/disk.txt || \
  curl -s -X POST -H "Content-Type: application/json" \
    -d "{\"text\": \"$(hostname): $(grep ALERTA /tmp/disk.txt)\"}" "$WEBHOOK_URL"
```

---

## Agendando

```text
*/5 * * * * /opt/scripts/service-status.sh --restart nginx php8.3-fpm >> /var/log/monitor.log 2>&1
*/15 * * * * /opt/scripts/disk-usage.sh 85 >> /var/log/monitor.log 2>&1
```

---

## Indo além

Para vários servidores, histórico e painéis, use ferramentas dedicadas:

- **Prometheus + Grafana** (métricas e painéis)
- **Zabbix** (monitoramento completo)
- **Netdata** (painel em tempo real, instalação simples)
- **Uptime Kuma** (monitoramento de sites)

---

## Boas práticas

- Scripts devem retornar códigos de saída (`0` = ok, diferente de `0` = erro)
- Defina limites (thresholds) realistas para evitar alertas falsos
- Ajuste a frequência conforme a criticidade (não rode a cada segundo)
- Registre tudo em log para ter histórico
