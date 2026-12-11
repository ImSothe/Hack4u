# Arch Linux desde Cero: notes

Diagrams: [docs/diagrams.md](diagrams.md). Course: *Arch Linux desde Cero* (Hack4u). Lab: Arch Linux in VMware Workstation (NAT), desktop based on the **gh0stzk** dotfiles (bspwm). 🇪🇸 [Versión en español](arch-linux-desde-cero.md)

> These notes are what I did and learned on my own machine, not a transcript of the videos. Paths and versions are those of the dotfiles I installed (Nov 2026) and may differ from the video.

## 1. Network and clipboard in the VM

**Problem:** no internet and no copy/paste from Windows.

```bash
ip link                       # find the interface (not "lo")
ip link set ens33 up
dhcpcd ens33                  # or: systemctl enable --now NetworkManager
pacman -S open-vm-tools gtkmm3
systemctl enable --now vmtoolsd vmware-vmblock-fuse
```

Clipboard on a tiling window manager: the VMware user agent must start with the session (`vmware-user &` in `bspwmrc`). In a terminal, paste is `Ctrl+Shift+V`.

**Lesson:** a VM that boots with `init=/bin/bash` has no systemd, no drivers and no network. Set the passwords there, then reboot normally.

## 2. Users and sudo

```bash
useradd -m -G wheel angel && passwd angel
echo '%wheel ALL=(ALL:ALL) ALL' > /etc/sudoers.d/10-wheel
visudo -c                     # always validate sudoers before leaving
```

"Error al iniciar sesión" in LightDM did not mean a wrong password: the session (desktop) was missing. Fixed by installing a desktop and setting `user-session=bspwm` in `/etc/lightdm/lightdm.conf`.

## 3. Remote administration with SSH

A dedicated key pair on Windows, public key in `~/.ssh/authorized_keys` of the VM. With that I configured the machine from my own PC. I used `bash -c '...'` for remote commands because zsh as the login shell breaks globbing in one-liners.

## 4. The gh0stzk rice (bspwm)

Before running anything from a third party I read the installer (`RiceInstaller`). It installs the packages, the dotfiles and the AUR helper, and asks for confirmation.

- **Important difference from the video:** in my version the bar files are no longer inside each rice. They are in `~/.config/bspwm/bars/bar07/` (`config.ini`, `modules.ini`, `Bar.bash`), and the rice picks the bar with `main_bar="bar07"` in `rices/emilia/theme-config.bash`.
- `config.ini` appeared empty because Neovim creates a **new file** when the name does not exist in the current folder.

## 5. Keybindings with sxhkd

File: `~/.config/bspwm/config/sxhkdrc`. Format: a comment, the keys (no indentation), and the command (indented).

```text
# Open Firefox
super + shift + f
    firefox
```

- Check for conflicts first: `grep -n "super + shift + f" sxhkdrc`. That key was fullscreen, so I moved fullscreen to `super + alt + f`.
- Reload without restarting: `pkill -USR1 -x sxhkd`.

My additions: [configs/sxhkd/custom-bindings.conf](../configs/sxhkd/custom-bindings.conf).

Quick reference of the rice (Super = Windows key): `Super+Enter` terminal, `Super+Space` launcher, `Super+Q` close, `Super+1..9` workspaces, `Super+Ctrl+arrows` resize, `Super+Alt+arrows` focus.

## 6. Terminal: Kitty + zsh

Tokyo Night palette (`#1a1b26` background). Changes I made after reviewing it: tab and URL colours from the same palette, and removing cursor lines that were overridden later in the file (in Kitty the **last** line wins). Files: [configs/kitty/](../configs/kitty/). Reload: `Ctrl+Shift+F5`.

Kitty buffers: `F1` copy to buffer a, `F2` paste a, `F3` copy to b, `F4` paste b.

## 7. Neovim with NvChad

```bash
git clone https://github.com/NvChad/starter ~/.config/nvim
```

I moved my previous config to `~/.config/nvim.bak-<date>` first. Save and quit: `Esc`, `:wq`, Enter. First start downloads the plugins with lazy.nvim.

## 8. fzf from source

`pacman` refused to remove `fzf` because `fzf-tab-git` depends on it. I removed both and installed from GitHub:

```bash
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install
```

Then I guarded the `.zshrc` line that loaded the removed plugin so zsh does not print an error:

```bash
[ -f /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.zsh ] && source /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.zsh
```

Useful after install: `Ctrl+R` (history search), `Ctrl+T` (file search).

## 9. Packages and the AUR

```bash
paru -Ss name      # search (command names are lowercase)
paru -S --needed pkg1 pkg2
```

`recon-ng` failed because its dependency `python-flasgger` no longer existed in the AUR. Fix: install from source in a virtual environment.

```bash
git clone https://github.com/lanmaster53/recon-ng.git
cd recon-ng && python -m venv venv && source venv/bin/activate
pip install -r REQUIREMENTS && ./recon-ng
```

Tool list I installed for practice: [scripts/install-tools.sh](../scripts/install-tools.sh). **Only for my lab and authorised targets.**

## 9b. Disk space

The VM disk is about 32 GB. Tools such as `seclists`, `metasploit` and `ghidra` are large, so check `df -h /` before a big install.

## 10. Reproducing the machine

- **OVA export** with `ovftool` (VM powered off) gives a template for more VMs. Opened in VMware with *File → Open*.
- An OVA is a virtual disk, **not an installer**. To get the same environment on a physical PC the right way is a clean Arch install plus a restore script (package list + dotfiles).
- A template must be cleaned before sharing: passwords, passwordless sudo, SSH keys and shell history end up inside it.
- Large files do not fit on a FAT32 USB drive (4 GB limit per file): use exFAT.

## Mistakes worth remembering

| Mistake | Cause |
|---|---|
| `nvin`, `wich`, `Paru` | Typos; Linux is case-sensitive |
| `ç bash ...` | The `ç` key sits next to Enter on a Spanish keyboard |
| `whoami` instead of `sudo whoami` | It always answers the current user |
| Shortcut did nothing | Indented key line and a mistyped path in the command |

---

*Documentación técnica elaborada por: Ángel Baz Monteiro · https://github.com/ImSothe*
