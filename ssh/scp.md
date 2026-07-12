# SCP — Copiando arquivos via SSH

- O que é SCP
  - `scp` (secure copy) copia arquivos entre máquinas usando o canal SSH, preservando criptografia durante a transferência.

- Exemplos de uso

```bash
scp file.txt user@host:/home/user/
```

Copiar diretório recursivamente:

```bash
scp -r folder user@host:/home/user/
```

Copiar do remoto para local:

```bash
scp user@host:/home/user/file.txt ./
```

- Observações
  - `scp` é simples e útil em scripts; para transferências interativas prefira `sftp` ou `rsync` sobre SSH para mais opções e performance.
