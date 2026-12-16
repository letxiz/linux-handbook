# curl e wget

`curl` e `wget` fazem requisições e downloads pela linha de comando. São muito usados para testar APIs, verificar sites e baixar arquivos em servidores.

---

## `wget` — downloads

```bash
wget https://exemplo.com/arquivo.tar.gz
wget -O nome.tar.gz https://exemplo.com/arquivo.tar.gz   # define o nome
wget -c https://exemplo.com/grande.iso                    # continua download interrompido
wget -q https://exemplo.com/arquivo                       # silencioso
wget -i lista-de-urls.txt                                 # vários downloads
```

---

## `curl` — requisições HTTP

### Básico

```bash
curl https://exemplo.com                  # mostra o conteúdo
curl -O https://exemplo.com/arquivo.zip   # salva com o nome original
curl -o saida.html https://exemplo.com    # salva com outro nome
curl -L https://exemplo.com               # segue redirecionamentos
curl -s https://exemplo.com               # silencioso (sem barra de progresso)
curl -fsSL https://exemplo.com/install.sh # padrão comum em scripts
```

### Inspecionando respostas

```bash
curl -I https://exemplo.com               # só os cabeçalhos
curl -v https://exemplo.com               # detalhado (TLS, headers, etc.)
curl -s -o /dev/null -w "%{http_code}\n" https://exemplo.com          # só o status
curl -s -o /dev/null -w "%{time_total}s\n" https://exemplo.com        # tempo de resposta
```

### APIs

```bash
curl https://api.exemplo.com/users
curl -X POST https://api.exemplo.com/users \
  -H "Content-Type: application/json" \
  -d '{"nome": "Ana", "email": "ana@exemplo.com"}'
curl -H "Authorization: Bearer $TOKEN" https://api.exemplo.com/me
curl -X DELETE https://api.exemplo.com/users/10
curl -u usuario:senha https://exemplo.com/privado
curl -s https://api.exemplo.com/users | jq '.[0].nome'   # formatar JSON com jq
```

### Testes úteis

```bash
# Testar um vhost antes de apontar o DNS
curl -H "Host: meusite.com" http://192.168.0.10/

# Forçar resolução para um IP específico (útil com HTTPS)
curl --resolve meusite.com:443:192.168.0.10 https://meusite.com/

# Ignorar certificado inválido (apenas para testes!)
curl -k https://localhost:8443

# Ver validade do certificado
curl -vI https://meusite.com 2>&1 | grep -i "expire"
```

---

## Health check simples

```bash
#!/bin/bash
URL="https://meusite.com"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

if [ "$STATUS" != "200" ]; then
  echo "$(date) - $URL retornou $STATUS" >> /var/log/healthcheck.log
fi
```

---

## Resumo

- `wget -c` para downloads longos
- `curl -I` para cabeçalhos, `-v` para depurar
- `-w "%{http_code}"` para status em scripts
- `-X`, `-H`, `-d` para APIs
- Evite `-k` em produção
