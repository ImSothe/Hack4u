# Arch Linux desde Cero: apuntes

Diagramas: [docs/diagrams.md](diagrams.md). Curso: *Arch Linux desde Cero* (Hack4u). Laboratorio: Arch Linux en VMware Workstation (NAT), escritorio basado en los dotfiles de **gh0stzk** (bspwm). 🇬🇧 [English version](arch-linux-from-scratch.md)

> Estos apuntes son lo que hice y aprendí en mi propia máquina, no una transcripción de los vídeos. Las rutas y versiones son las de los dotfiles que instalé (nov. 2026) y pueden diferir de las del vídeo.

## 1. Red y portapapeles en la VM

**Problema:** sin internet y sin copiar/pegar desde Windows.

```bash
ip link                       # buscar la interfaz (la que no es "lo")
ip link set ens33 up
dhcpcd ens33                  # o: systemctl enable --now NetworkManager
pacman -S open-vm-tools gtkmm3
systemctl enable --now vmtoolsd vmware-vmblock-fuse
```

Portapapeles en un gestor de ventanas en mosaico: el agente de usuario de VMware debe arrancar con la sesión (`vmware-user &` en `bspwmrc`). En la terminal se pega con `Ctrl+Shift+V`.

**Lección:** una VM que arranca con `init=/bin/bash` no tiene systemd, ni drivers, ni red. Allí se ponen las contraseñas y se reinicia con normalidad.

## 2. Usuarios y sudo

```bash
useradd -m -G wheel angel && passwd angel
echo '%wheel ALL=(ALL:ALL) ALL' > /etc/sudoers.d/10-wheel
visudo -c                     # validar siempre sudoers antes de salir
```

"Error al iniciar sesión" en LightDM no significaba contraseña incorrecta: faltaba la sesión (el escritorio). Se arregló instalando un escritorio y poniendo `user-session=bspwm` en `/etc/lightdm/lightdm.conf`.

## 3. Administración remota con SSH

Un par de claves propio en Windows y la clave pública en `~/.ssh/authorized_keys` de la VM. Con eso configuré la máquina desde mi PC. Para comandos remotos usé `bash -c '...'`, porque zsh como shell de login rompe los comodines en comandos de una línea.

## 4. El rice de gh0stzk (bspwm)

Antes de ejecutar nada de un tercero leí el instalador (`RiceInstaller`). Instala los paquetes, los dotfiles y el ayudante del AUR, y pide confirmación.

- **Diferencia importante con el vídeo:** en mi versión los ficheros de la barra ya no están dentro de cada rice. Están en `~/.config/bspwm/bars/bar07/` (`config.ini`, `modules.ini`, `Bar.bash`), y el rice elige la barra con `main_bar="bar07"` en `rices/emilia/theme-config.bash`.
- `config.ini` aparecía vacío porque Neovim crea un **fichero nuevo** cuando el nombre no existe en la carpeta actual.

## 5. Atajos con sxhkd

Fichero: `~/.config/bspwm/config/sxhkdrc`. Formato: un comentario, las teclas (sin sangría) y el comando (con sangría).

```text
# Open Firefox
super + shift + f
    firefox
```

- Comprobar conflictos antes: `grep -n "super + shift + f" sxhkdrc`. Esa combinación era pantalla completa, así que moví pantalla completa a `super + alt + f`.
- Recargar sin reiniciar: `pkill -USR1 -x sxhkd`.

Mis añadidos: [configs/sxhkd/custom-bindings.conf](../configs/sxhkd/custom-bindings.conf).

Referencia rápida del rice (Super = tecla Windows): `Super+Enter` terminal, `Super+Espacio` lanzador, `Super+Q` cerrar, `Super+1..9` escritorios, `Super+Ctrl+flechas` redimensionar, `Super+Alt+flechas` mover el foco.

## 6. Terminal: Kitty + zsh

Paleta Tokyo Night (fondo `#1a1b26`). Cambios que hice tras revisarla: colores de pestañas y enlaces de la misma paleta, y quitar líneas del cursor que se pisaban más abajo (en Kitty gana la **última** línea). Ficheros: [configs/kitty/](../configs/kitty/). Recargar: `Ctrl+Shift+F5`.

Búferes de Kitty: `F1` copia al búfer a, `F2` lo pega, `F3` copia al b, `F4` lo pega.

## 7. Neovim con NvChad

```bash
git clone https://github.com/NvChad/starter ~/.config/nvim
```

Antes moví mi configuración anterior a `~/.config/nvim.bak-<fecha>`. Guardar y salir: `Esc`, `:wq`, Intro. El primer arranque descarga los plugins con lazy.nvim.

## 8. fzf desde el código fuente

`pacman` se negó a quitar `fzf` porque `fzf-tab-git` depende de él. Quité los dos e instalé desde GitHub:

```bash
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install
```

Después protegí la línea del `.zshrc` que cargaba el plugin eliminado, para que zsh no muestre error:

```bash
[ -f /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.zsh ] && source /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.zsh
```

Útil tras instalarlo: `Ctrl+R` (buscar en el historial), `Ctrl+T` (buscar ficheros).

## 9. Paquetes y el AUR

```bash
paru -Ss nombre      # buscar (los comandos van en minúscula)
paru -S --needed paq1 paq2
```

`recon-ng` falló porque su dependencia `python-flasgger` ya no existía en el AUR. Solución: instalarlo desde el código fuente en un entorno virtual.

```bash
git clone https://github.com/lanmaster53/recon-ng.git
cd recon-ng && python -m venv venv && source venv/bin/activate
pip install -r REQUIREMENTS && ./recon-ng
```

Lista de herramientas que instalé para practicar: [scripts/install-tools.sh](../scripts/install-tools.sh). **Solo para mi laboratorio y objetivos autorizados.**

## 9b. Espacio en disco

El disco de la VM es de unos 32 GB. Herramientas como `seclists`, `metasploit` y `ghidra` son grandes, así que conviene mirar `df -h /` antes de una instalación grande.

## 10. Reproducir la máquina

- **Exportar a OVA** con `ovftool` (VM apagada) da una plantilla para crear más VM. Se abre en VMware con *File → Open*.
- Una OVA es un disco virtual, **no un instalador**. Para tener el mismo entorno en un PC físico, lo correcto es una instalación limpia de Arch más un script de restauración (lista de paquetes + dotfiles).
- Una plantilla hay que limpiarla antes de compartirla: contraseñas, `sudo` sin contraseña, claves SSH e historial de la terminal quedan dentro.
- Los ficheros grandes no caben en un pendrive FAT32 (límite de 4 GB por fichero): usar exFAT.

## Errores que conviene recordar

| Error | Causa |
|---|---|
| `nvin`, `wich`, `Paru` | Erratas; Linux distingue mayúsculas |
| `ç bash ...` | La tecla `ç` está junto al Intro en el teclado español |
| `whoami` en vez de `sudo whoami` | Siempre responde el usuario actual |
| El atajo no hacía nada | Línea de teclas con sangría y ruta mal escrita en el comando |

---

*Documentación técnica elaborada por: Ángel Baz Monteiro · https://github.com/ImSothe*
