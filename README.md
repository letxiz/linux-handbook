# 🐧 Linux Handbook

![Status](https://img.shields.io/badge/status-active_learning-2ea44f)
![Focus](https://img.shields.io/badge/focus-linux%20%7C%20automation%20%7C%20devops-blue)
![Docs](https://img.shields.io/badge/docs-handbook-informational)
![Idioma](https://img.shields.io/badge/idioma-pt--BR-green)

Guia prático de **Linux para o dia a dia**: os comandos que realmente usamos em terminais e servidores, com exemplos prontos para copiar, explicações diretas e roteiros para resolver problemas reais.

> ⚡ Com pressa? Vá direto ao **[CHEATSHEET.md](CHEATSHEET.md)** — todos os comandos essenciais em uma página.

---

## 📚 Sumário

- [Como usar este repositório](#-como-usar-este-repositório)
- [Os 30 comandos mais usados](#-os-30-comandos-mais-usados)
- [Conteúdo](#-conteúdo)
- [Trilha de estudo sugerida](#-trilha-de-estudo-sugerida)
- [Scripts prontos](#-scripts-prontos)
- [Estrutura do projeto](#-estrutura-do-projeto)
- [Roadmap](#-roadmap)
- [Contribuindo](#-contribuindo)

---

## 🧭 Como usar este repositório

| Você quer... | Vá para |
|--------------|---------|
| Lembrar um comando rapidamente | [CHEATSHEET.md](CHEATSHEET.md) |
| Aprender Linux do zero | [Trilha de estudo](#-trilha-de-estudo-sugerida) |
| Resolver um problema em um servidor agora | [troubleshooting-checklist.md](troubleshooting/troubleshooting-checklist.md) |
| Automatizar uma tarefa | [automation/](automation/) e [scripts/](automation/scripts/) |

Cada guia segue o mesmo formato: **tabela-resumo → exemplos práticos → boas práticas → resumo**.

---

## 🔥 Os 30 comandos mais usados

| Categoria | Comandos |
|-----------|----------|
| Navegação | `pwd` · `ls -lah` · `cd` |
| Arquivos | `cp` · `mv` · `rm` · `mkdir -p` · `touch` |
| Texto | `cat` · `less` · `tail -f` · `grep` · `sed` · `awk` |
| Busca | `find` · `which` |
| Permissões | `chmod` · `chown` · `sudo` |
| Sistema | `top` · `ps aux` · `kill` · `df -h` · `free -h` |
| Serviços e logs | `systemctl` · `journalctl` |
| Rede | `ip a` · `ss -tulpn` · `curl` · `ping` |
| Remoto | `ssh` · `scp` / `rsync` |
| Arquivos compactados | `tar` |

---

## 📖 Conteúdo

### 1. Fundamentos — [`basics/`](basics/)

| Guia | O que você aprende |
|------|--------------------|
| [Fundamentos do Linux](basics/linux-fundamentals.md) | Kernel, distribuições, terminal e shell |
| [Sistema de arquivos](basics/file-system.md) | Estrutura de diretórios (`/etc`, `/var`, `/home`...) e caminhos |
| [Navegação no terminal](basics/terminal-navigation.md) | `pwd`, `ls`, `cd`, `mkdir`, `touch` |
| [Arquivos e diretórios](basics/files-and-directories.md) | `cp`, `mv`, `rm`, `ln`, `stat`, curingas |
| [Processamento de texto](basics/text-processing.md) | `cat`, `less`, `grep`, `sort`, `uniq`, `cut`, `sed`, `awk` |
| [Pipes e redirecionamento](basics/pipes-and-redirection.md) | `\|`, `>`, `>>`, `2>&1`, `&&`, `xargs` |
| [Encontrando arquivos](basics/finding-files.md) | `find`, `locate`, `which`, `grep -r` |
| [Permissões](basics/permissions.md) | `chmod`, `chown`, `umask`, permissões especiais |
| [Usuários e grupos](basics/users-and-groups.md) | `useradd`, `usermod`, `passwd`, `sudo` |
| [Gerenciamento de pacotes](basics/package-management.md) | `apt`, `dnf`, `pacman`, `snap` |
| [Compactação](basics/archives-and-compression.md) | `tar`, `gzip`, `zip` |

### 2. Bash e Shell — [`bash/`](bash/)

| Guia | O que você aprende |
|------|--------------------|
| [Fundamentos do Bash](bash/bash-basics.md) | Primeiros scripts, `echo`, `read`, shebang |
| [Produtividade no terminal](bash/shell-productivity.md) | Atalhos, histórico, aliases, `tmux` |
| [Variáveis](bash/variables.md) | Variáveis, ambiente e substituição de comando |
| [Condicionais](bash/conditionals.md) | `if`, `elif`, comparações e testes |
| [Loops](bash/loops.md) | `for`, `while`, `until` |
| [Funções](bash/functions.md) | Funções, argumentos e retorno |

### 3. Monitoramento — [`monitoring/`](monitoring/)

| Guia | O que você aprende |
|------|--------------------|
| [Conceitos de monitoramento](monitoring/monitoring-basics.md) | O que e por que monitorar |
| [CPU](monitoring/cpu-monitoring.md) | `top`, `htop`, `uptime`, load average |
| [Memória](monitoring/memory-monitoring.md) | `free`, `vmstat`, swap |
| [Disco](monitoring/disk-monitoring.md) | `df`, `du`, `ncdu`, `lsblk`, disco cheio |
| [Processos](monitoring/process-monitoring.md) | `ps`, `kill`, sinais, `nohup`, `jobs` |
| [Serviços (systemd)](monitoring/services.md) | `systemctl`, criar serviços próprios |
| [Logs](monitoring/logs.md) | `/var/log`, `journalctl`, `dmesg`, `logrotate` |

### 4. Rede — [`networking/`](networking/)

| Guia | O que você aprende |
|------|--------------------|
| [Comandos essenciais de rede](networking/network-basics.md) | `ip`, `ping`, `traceroute`, `dig`, `nmcli` |
| [Portas, conexões e firewall](networking/ports-and-connections.md) | `ss`, `lsof`, `nc`, `ufw`, `firewalld` |
| [curl e wget](networking/curl-and-wget.md) | Downloads, testes de API e health checks |

### 5. SSH — [`ssh/`](ssh/)

| Guia | O que você aprende |
|------|--------------------|
| [SSH: conceitos e uso diário](ssh/ssh-basics.md) | Conexão, `~/.ssh/config`, túneis, comandos remotos |
| [Chaves SSH](ssh/ssh-keys.md) | `ssh-keygen`, `ssh-copy-id`, `ssh-agent` |
| [SCP e rsync](ssh/scp.md) | Cópia e sincronização de arquivos |
| [SFTP](ssh/sftp.md) | Transferência interativa |
| [Segurança SSH](ssh/ssh-security.md) | `sshd_config`, `fail2ban`, checklist |

### 6. Automação — [`automation/`](automation/)

| Guia | O que você aprende |
|------|--------------------|
| [Conceitos de automação](automation/automation-basics.md) | Por que e o que automatizar |
| [Cron e agendamento](automation/cron-jobs.md) | `crontab`, systemd timers, `at`, `flock` |
| [Backups](automation/backups.md) | Arquivos, MySQL, PostgreSQL, retenção e restauração |
| [Manutenção](automation/maintenance.md) | Atualizações e limpeza periódicas |
| [Scripts de monitoramento](automation/monitoring-scripts.md) | Checks, alertas e webhooks |
| [Scripts úteis](automation/useful-scripts.md) | Scripts prontos e one-liners |

### 7. Git — [`git/`](git/)

| Guia | O que você aprende |
|------|--------------------|
| [**Comandos do dia a dia**](git/daily-commands.md) | Referência rápida, desfazer erros, `stash` |
| [Fundamentos do Git](git/git-basics.md) | Controle de versão, Git × GitHub |
| [Repositórios](git/repositories.md) | `init`, `clone` |
| [Staging](git/staging.md) | `add`, `restore` |
| [Commits](git/commits.md) | `commit`, `log`, Conventional Commits |
| [Branches](git/branches.md) | Criar, trocar e apagar branches |
| [Merge](git/merge.md) | Mesclar e resolver conflitos |
| [Repositórios remotos](git/remote-repositories.md) | `push`, `pull`, `fetch` |
| [.gitignore](git/gitignore.md) | Ignorar arquivos |
| [Fluxo no GitHub](git/github-workflow.md) | Branch → PR → merge |

### 8. Solução de problemas — [`troubleshooting/`](troubleshooting/)

| Guia | O que você aprende |
|------|--------------------|
| [Checklist de troubleshooting](troubleshooting/troubleshooting-checklist.md) | Servidor lento, disco cheio, OOM, serviço caído, SSH, permissões |

---

## 🎯 Trilha de estudo sugerida

1. **Primeiros passos** — fundamentos → sistema de arquivos → navegação → arquivos e diretórios
2. **Trabalhando com texto** — processamento de texto → pipes → encontrando arquivos
3. **Administração básica** — permissões → usuários → pacotes → compactação
4. **Produtividade** — produtividade no terminal → Git do dia a dia
5. **Servidores** — SSH → rede → serviços → logs
6. **Operação** — monitoramento (CPU, memória, disco, processos) → troubleshooting
7. **Automação** — Bash (variáveis, condicionais, loops, funções) → cron → backups → scripts

---

## 🛠️ Scripts prontos

Em [`automation/scripts/`](automation/scripts/):

| Script | Descrição |
|--------|-----------|
| [`system-report.sh`](automation/scripts/system-report.sh) | Resumo da saúde do servidor |
| [`backup.sh`](automation/scripts/backup.sh) | Backup `.tar.gz` com verificação e retenção |
| [`disk-usage.sh`](automation/scripts/disk-usage.sh) | Alerta de disco acima do limite |
| [`memory-check.sh`](automation/scripts/memory-check.sh) | Alerta de memória acima do limite |
| [`service-status.sh`](automation/scripts/service-status.sh) | Verifica e reinicia serviços |
| [`cleanup.sh`](automation/scripts/cleanup.sh) | Limpa temporários antigos |
| [`update-system.sh`](automation/scripts/update-system.sh) | Atualiza o sistema (apt/dnf) |

```bash
cd automation/scripts
chmod +x *.sh
./system-report.sh
```

---

## 📁 Estrutura do projeto

```text
linux-handbook/
├── README.md
├── CHEATSHEET.md            # referência rápida de uma página
├── basics/                  # fundamentos e comandos essenciais
├── bash/                    # shell, scripts e produtividade
├── monitoring/              # CPU, memória, disco, processos, serviços, logs
├── networking/              # rede, portas, firewall, curl
├── ssh/                     # acesso remoto, chaves, transferência, segurança
├── automation/              # cron, backups, manutenção
│   └── scripts/             # scripts prontos para uso
├── git/                     # controle de versão
└── troubleshooting/         # roteiros para resolver problemas
```

---

## 🗺️ Roadmap

- [x] Fundamentos, Bash, Git, SSH
- [x] Monitoramento, rede e troubleshooting
- [x] Cheatsheet e scripts de automação
- [ ] Docker no dia a dia
- [ ] Servidores web (Nginx/Apache) e certificados SSL
- [ ] Administração e migração de Moodle
- [ ] Bancos de dados (MySQL/PostgreSQL) para administradores
- [ ] Armazenamento: LVM, montagem de discos, `fstab`

---

## 🤝 Contribuindo

Sugestões e correções são bem-vindas! Abra uma *issue* ou envie um *pull request*.

- Escreva em português, com exemplos testáveis
- Siga o formato dos guias: resumo → exemplos → boas práticas → resumo
- Use [Conventional Commits](https://www.conventionalcommits.org/pt-br/) (`feat:`, `fix:`, `docs:`)

---

Linux Handbook é mantido como uma referência viva: guiado por estudo, fundamentado em operação e construído para melhoria contínua.
