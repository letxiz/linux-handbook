# SSH — Conceitos básicos

- O que é SSH
  - SSH (Secure Shell) é um protocolo que permite acesso seguro a um terminal remoto e a execução de comandos, além de suportar tunelamento e transferência de arquivos.

- Para que serve
  - Acessar servidores remotos de forma segura, executar comandos, gerir serviços e transferir arquivos com criptografia.

- Como funciona (cliente e servidor)
  - O `sshd` (daemon) roda no servidor e espera conexões na porta padrão 22.
  - O cliente `ssh` inicia a conexão, negocia algoritmos criptográficos, e autentica o usuário (por chave ou senha).

- Como estabelecer uma conexão
  - Exemplo básico:

```bash
ssh user@host
```

- Porta padrão
  - A porta padrão do SSH é a 22; pode ser alterada no servidor e passada com `-p` no cliente.

- Sintaxe básica do comando `ssh`
  - `ssh [opções] usuário@host`
  - Exemplos:

```bash
ssh user@host            # usar porta 22
ssh -p 2222 user@host    # porta personalizada
ssh -i ~/.ssh/key user@host  # usar chave específica
```
