# Rede — Comandos Essenciais

Comandos para ver a configuração de rede e testar conectividade.

---

## Resumo rápido

| Comando | Para que serve |
|---------|----------------|
| `ip a` | Interfaces e endereços IP |
| `ip r` | Tabela de rotas (gateway padrão) |
| `hostname -I` | IPs da máquina |
| `ping` | Testar se um host responde |
| `traceroute` / `mtr` | Caminho até o destino |
| `dig` / `nslookup` / `host` | Consultas DNS |
| `curl ifconfig.me` | IP público |
| `nmcli` | Gerenciar conexões (NetworkManager) |

---

## Interfaces e IPs

```bash
ip a                     # todas as interfaces (abreviação de ip addr)
ip -br a                 # visão resumida
ip link                  # estado das interfaces (UP/DOWN)
hostname                 # nome da máquina
hostname -I              # IPs locais
curl -s ifconfig.me      # IP público
```

> `ifconfig` (pacote `net-tools`) é antigo; prefira `ip`.

---

## Rotas e gateway

```bash
ip r                     # rotas; a linha "default via" é o gateway
ip route get 8.8.8.8     # por qual interface/gateway sai o tráfego
```

---

## Testando conectividade

```bash
ping -c 4 8.8.8.8            # 4 pacotes e para
ping -c 4 google.com         # testa DNS + conectividade
traceroute google.com        # cada salto até o destino
mtr google.com               # ping + traceroute contínuo
```

Raciocínio de diagnóstico:

1. `ping` no gateway (`ip r`) → rede local ok?
2. `ping 8.8.8.8` → saída para a internet ok?
3. `ping google.com` → DNS ok?

Se o passo 2 funciona e o 3 não, o problema é **DNS**.

---

## DNS

```bash
dig google.com                # consulta completa
dig +short google.com         # só o IP
dig MX gmail.com +short       # servidores de e-mail
dig @1.1.1.1 meusite.com      # pergunta a um servidor DNS específico
host meusite.com
nslookup meusite.com
resolvectl status             # servidores DNS em uso (systemd-resolved)
cat /etc/resolv.conf
```

Resolução local (sobrepõe o DNS):

```bash
sudo nano /etc/hosts
# 192.168.0.10   app.local
```

---

## NetworkManager (`nmcli`)

```bash
nmcli device status
nmcli connection show
nmcli device wifi list
nmcli device wifi connect "MinhaRede" password "senha"
sudo nmcli connection up "Nome da Conexão"
```

---

## Configuração permanente (Ubuntu Server — Netplan)

`/etc/netplan/01-netcfg.yaml`:

```yaml
network:
  version: 2
  ethernets:
    eth0:
      addresses: [192.168.0.50/24]
      routes:
        - to: default
          via: 192.168.0.1
      nameservers:
        addresses: [1.1.1.1, 8.8.8.8]
```

```bash
sudo netplan try      # aplica com reversão automática se perder acesso
sudo netplan apply
```

---

## Resumo

- `ip a` e `ip r` mostram IPs e rotas
- `ping` → gateway, IP externo, nome: isola o problema
- `dig +short` para DNS
- Veja portas e conexões em [ports-and-connections.md](ports-and-connections.md)
