# Scripts Úteis

Coleção de ideias e pequenos scripts úteis no dia a dia de administração.

## Exemplos de scripts úteis
- Criar usuários rapidamente
- Limpar cache de aplicações
- Verificar espaço em disco
- Mostrar uptime do sistema
- Listar portas abertas e serviços escutando

### Exemplo: criar usuário
```bash
sudo useradd -m -s /bin/bash novo_usuario
sudo passwd novo_usuario
```

### Exemplo: verificar portas abertas
```bash
ss -tuln | less
```

Veja a pasta `scripts/` para implementações práticas desses exemplos.
