# SFTP — Transferência de arquivos interativa

- O que é SFTP
  - SFTP (SSH File Transfer Protocol) permite gerenciar arquivos remotamente sobre uma sessão SSH de forma interativa e segura.

- Como iniciar

```bash
sftp user@host
```

- Comandos comuns dentro do `sftp`:
  - `ls` — listar arquivos remotos
  - `pwd` — mostrar diretório remoto atual
  - `cd` — mudar diretório remoto
  - `put` — enviar arquivo do local para o remoto
  - `get` — baixar arquivo do remoto para o local
  - `exit` — sair da sessão

- Uso não interativo (exemplo simples)

```bash
sftp user@host:/remote/path <<< $'put arquivo.txt'
```
