# Gerenciamento de Pacotes

Cada família de distribuições tem seu gerenciador de pacotes:

| Família | Distribuições | Ferramenta |
|---------|---------------|------------|
| Debian | Debian, Ubuntu, Mint | `apt` / `dpkg` |
| Red Hat | RHEL, Fedora, Rocky, Alma | `dnf` (antigo `yum`) / `rpm` |
| Arch | Arch, Manjaro | `pacman` |
| Universal | várias | `snap`, `flatpak` |

---

## APT (Debian/Ubuntu)

```bash
sudo apt update                  # atualiza a lista de pacotes
sudo apt upgrade                 # atualiza os pacotes instalados
sudo apt full-upgrade            # atualiza resolvendo dependências (pode remover pacotes)
sudo apt install nginx           # instala
sudo apt install -y htop curl    # instala vários, sem perguntar
sudo apt remove nginx            # remove (mantém configurações)
sudo apt purge nginx             # remove com configurações
sudo apt autoremove              # remove dependências não usadas
sudo apt clean                   # limpa cache de downloads
```

Pesquisa e informação:

```bash
apt search nginx
apt show nginx                   # versão, descrição, dependências
apt list --installed
apt list --upgradable
apt-cache policy nginx           # versão instalada e disponível
```

Pacotes `.deb` e `dpkg`:

```bash
sudo apt install ./pacote.deb    # instala resolvendo dependências
dpkg -l | grep nginx             # está instalado?
dpkg -L nginx                    # arquivos instalados pelo pacote
dpkg -S /usr/sbin/nginx          # qual pacote instalou este arquivo
```

Segurar uma versão:

```bash
sudo apt-mark hold nginx
sudo apt-mark unhold nginx
```

---

## DNF (Fedora/RHEL/Rocky)

```bash
sudo dnf check-update
sudo dnf upgrade
sudo dnf install nginx
sudo dnf remove nginx
dnf search nginx
dnf info nginx
dnf list installed
sudo dnf autoremove
dnf provides /usr/sbin/nginx     # qual pacote fornece o arquivo
rpm -qa | grep nginx
```

---

## Pacman (Arch)

```bash
sudo pacman -Syu                 # atualiza tudo
sudo pacman -S nginx             # instala
sudo pacman -R nginx             # remove
pacman -Ss nginx                 # pesquisa
pacman -Qi nginx                 # informações do instalado
```

---

## Snap e Flatpak

```bash
snap list
sudo snap install code --classic
sudo snap refresh

flatpak list
flatpak install flathub org.gimp.GIMP
flatpak update
```

---

## Equivalências

| Ação | apt | dnf | pacman |
|------|-----|-----|--------|
| Atualizar lista | `apt update` | `dnf check-update` | `pacman -Sy` |
| Atualizar sistema | `apt upgrade` | `dnf upgrade` | `pacman -Syu` |
| Instalar | `apt install x` | `dnf install x` | `pacman -S x` |
| Remover | `apt remove x` | `dnf remove x` | `pacman -R x` |
| Pesquisar | `apt search x` | `dnf search x` | `pacman -Ss x` |
| Info | `apt show x` | `dnf info x` | `pacman -Si x` |

---

## Boas práticas

- Rode `apt update` antes de instalar qualquer coisa
- Em produção, teste upgrades em homologação primeiro
- Revise o que será removido antes de confirmar `autoremove`/`full-upgrade`
- Consulte o histórico em `/var/log/apt/history.log` quando algo quebrar após uma atualização
