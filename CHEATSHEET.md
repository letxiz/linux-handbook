# Linux Cheatsheet — Comandos do Dia a Dia

Referência rápida dos comandos mais usados. Cada seção aponta para o guia completo.

---

## Navegação → [terminal-navigation.md](basics/terminal-navigation.md)

```bash
pwd                      # onde estou
ls -lah                  # listar tudo, com detalhes
cd /caminho              # entrar em diretório
cd ..                    # subir um nível
cd ~  |  cd -            # home  |  diretório anterior
tree -L 2                # árvore de diretórios
```

## Arquivos e diretórios → [files-and-directories.md](basics/files-and-directories.md)

```bash
mkdir -p a/b/c           # criar diretórios aninhados
touch arquivo            # criar arquivo vazio
cp -r origem destino     # copiar (pastas com -r)
cp arq{,.bak}            # backup rápido: arq.bak
mv antigo novo           # mover / renomear
rm -r pasta              # apagar (sem lixeira!)
ln -s alvo link          # link simbólico
stat arquivo             # detalhes do arquivo
```

## Ler e filtrar texto → [text-processing.md](basics/text-processing.md)

```bash
cat arq  |  less arq     # exibir  |  ler com rolagem
head -n 20 arq           # início
tail -f arq.log          # acompanhar em tempo real
grep -rin "texto" dir/   # buscar (recursivo, sem caixa, com linha)
grep -v "DEBUG" arq      # linhas que NÃO contêm
wc -l arq                # contar linhas
sort | uniq -c | sort -rn   # ranking de ocorrências
cut -d: -f1 /etc/passwd  # extrair coluna
awk '{print $1}' arq     # imprimir coluna
sed -i 's/de/para/g' arq # substituir no arquivo
```

## Pipes e redirecionamento → [pipes-and-redirection.md](basics/pipes-and-redirection.md)

```bash
cmd > arq                # sobrescrever
cmd >> arq               # acrescentar
cmd > log 2>&1           # saída + erros
cmd1 | cmd2              # encadear
cmd1 && cmd2             # cmd2 só se cmd1 der certo
cmd1 || cmd2             # cmd2 só se cmd1 falhar
echo $?                  # código de saída do último comando
```

## Buscar arquivos → [finding-files.md](basics/finding-files.md)

```bash
find . -name "*.log"                 # por nome
find / -xdev -size +100M             # maiores que 100 MB
find /tmp -mtime +7 -delete          # mais antigos que 7 dias
which comando                        # onde está o executável
```

## Permissões → [permissions.md](basics/permissions.md)

```bash
chmod +x script.sh                   # tornar executável
chmod 644 arq  |  chmod 755 dir      # padrões comuns
chmod 600 ~/.ssh/id_ed25519          # chave privada
sudo chown -R usuario:grupo dir/     # trocar dono
```

## Usuários → [users-and-groups.md](basics/users-and-groups.md)

```bash
whoami  |  id                        # quem sou eu
sudo adduser nome                    # criar usuário
sudo usermod -aG sudo nome           # adicionar ao grupo sudo
sudo passwd nome                     # alterar senha
su - nome                            # trocar de usuário
w  |  last                           # logados  |  histórico
```

## Pacotes → [package-management.md](basics/package-management.md)

```bash
sudo apt update && sudo apt upgrade  # atualizar tudo
sudo apt install pacote              # instalar
sudo apt remove pacote               # remover
apt search termo                     # pesquisar
sudo apt autoremove                  # limpar dependências
```

## Compactação → [archives-and-compression.md](basics/archives-and-compression.md)

```bash
tar -czvf arq.tar.gz pasta/          # criar
tar -xzvf arq.tar.gz                 # extrair
tar -tzvf arq.tar.gz                 # listar
zip -r arq.zip pasta/  |  unzip arq.zip
```

## Processos → [process-monitoring.md](monitoring/process-monitoring.md)

```bash
top  |  htop                         # tempo real
ps aux --sort=-%cpu | head           # quem usa mais CPU
pgrep -a nome                        # achar processo
kill PID  |  kill -9 PID             # encerrar  |  forçar
nohup cmd > out.log 2>&1 &           # rodar em background
```

## Recursos do sistema → [monitoring/](monitoring/)

```bash
uptime                               # carga do sistema
free -h                              # memória
df -h                                # espaço em disco
du -h --max-depth=1 | sort -h        # o que ocupa espaço
lsblk                                # discos e partições
```

## Serviços e logs → [services.md](monitoring/services.md) · [logs.md](monitoring/logs.md)

```bash
systemctl status nginx               # estado do serviço
sudo systemctl restart nginx         # reiniciar
sudo systemctl enable --now nginx    # iniciar e habilitar no boot
systemctl --failed                   # serviços com falha
journalctl -u nginx -f               # logs do serviço em tempo real
journalctl -p err -b                 # erros desde o boot
sudo tail -f /var/log/syslog         # log do sistema
```

## Rede → [networking/](networking/)

```bash
ip a  |  ip r                        # IPs  |  rotas
ping -c 4 host                       # conectividade
dig +short dominio.com               # DNS
sudo ss -tulpn                       # portas abertas
nc -zv host 443                      # testar porta remota
curl -I https://site.com             # cabeçalhos HTTP
wget URL                             # baixar arquivo
```

## SSH → [ssh/](ssh/)

```bash
ssh usuario@host                     # conectar
ssh-keygen -t ed25519                # gerar chave
ssh-copy-id usuario@host             # instalar chave no servidor
scp arq usuario@host:/destino/       # copiar arquivo
rsync -avz pasta/ usuario@host:/dst/ # sincronizar
```

## Git → [daily-commands.md](git/daily-commands.md)

```bash
git status  |  git diff              # o que mudou
git add .  &&  git commit -m "msg"   # registrar
git pull  |  git push                # sincronizar
git switch -c nova-branch            # criar branch
git log --oneline --graph            # histórico
git stash  |  git stash pop          # guardar / recuperar alterações
git restore arquivo                  # descartar alterações
```

## Agendamento → [cron-jobs.md](automation/cron-jobs.md)

```bash
crontab -e                           # editar crons
crontab -l                           # listar crons
# min hora dia mês dia-semana comando
0 2 * * * /opt/scripts/backup.sh /var/www
```

## Atalhos do terminal → [shell-productivity.md](bash/shell-productivity.md)

```text
Tab        autocompletar          Ctrl+R   buscar no histórico
Ctrl+C     interromper            Ctrl+L   limpar tela
Ctrl+A/E   início/fim da linha    !!       repetir último comando
Ctrl+Z     pausar (fg retoma)     sudo !!  repetir com sudo
```

## Ajuda

```bash
man comando              # manual completo
comando --help           # resumo de opções
tldr comando             # exemplos práticos
```
