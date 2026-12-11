# Diagrams / Diagramas: Arch Linux desde Cero

Visual cheat sheet of the course. GitHub draws the diagrams (Mermaid) on this page. / Chuleta visual del curso. GitHub dibuja los diagramas (Mermaid) en esta página.

Back to the notes / Volver a los apuntes: [EN](arch-linux-from-scratch.md) · [ES](arch-linux-desde-cero.md)

---

## 1. The desktop stack / La pila del escritorio

Which piece does what, from power button to window. / Qué hace cada pieza, del botón de encendido a la ventana.

```mermaid
flowchart TD
    A["Power on / Encendido"] --> B["Kernel + systemd"]
    B --> C["LightDM<br/>login screen / pantalla de login"]
    C -->|"user-session=bspwm"| D["bspwm<br/>window manager / gestor de ventanas"]
    D --> E["sxhkd<br/>keybindings / atajos"]
    D --> F["Polybar<br/>bar / barra"]
    D --> G["picom<br/>transparency / transparencias"]
    D --> H["rofi<br/>launcher / lanzador"]
    D --> I["vmware-user<br/>clipboard / portapapeles"]
    E -->|"Super+Enter"| J["Kitty + zsh"]
    J --> K["Neovim NvChad"]
    J --> L["fzf: Ctrl+R / Ctrl+T"]
```

## 2. Where the config lives / Dónde está la configuración

```mermaid
flowchart LR
    R["~/.config/bspwm"] --> S["config/sxhkdrc<br/>my keybindings"]
    R --> T["bspwmrc<br/>autostart"]
    R --> U["rices/emilia/theme-config.bash<br/>colours + main_bar"]
    R --> V["bars/bar07/<br/>config.ini · modules.ini · Bar.bash"]
    U -.->|"main_bar=bar07"| V
    W["~/.config/kitty"] --> X["kitty.conf"]
    W --> Y["color.ini · Tokyo Night"]
    X -->|include| Y
    Z["~/.config/nvim"] --> Z1["NvChad starter"]
    Q["~/.zshrc"] --> Q1["~/.fzf.zsh"]
```

> **Video vs my version / Vídeo vs mi versión:** in the video `config.ini`, `modules.ini` and `bar.bash` live in `rices/emilia/`. In the Nov 2026 dotfiles they moved to `bars/bar07/`. / En el vídeo están en `rices/emilia/`; en los dotfiles de nov. 2026 pasaron a `bars/bar07/`.

## 3. No network in the VM? / ¿Sin red en la VM?

```mermaid
flowchart TD
    A["No internet"] --> B{"Boots with systemd?<br/>¿Arranca con systemd?"}
    B -->|"No: emergency shell"| B1["Set passwords, then reboot normally<br/>Poner contraseñas y reiniciar normal"]
    B1 --> A
    B -->|Yes| C{"ip link shows an interface?<br/>¿ip link muestra interfaz?"}
    C -->|No| C1["Check VMware adapter (NAT)<br/>Revisar adaptador de VMware"]
    C -->|Yes| D["ip link set IFACE up"]
    D --> E{"Network service running?<br/>¿Servicio de red activo?"}
    E -->|No| E1["dhcpcd IFACE<br/>or enable NetworkManager"]
    E -->|Yes| F["ping -c3 archlinux.org"]
    E1 --> F
    F -->|OK| G["Done / Listo"]
    F -->|Fails| H["Check DNS: /etc/resolv.conf"]
```

## 4. Adding a keybinding / Añadir un atajo

```mermaid
flowchart TD
    A["Pick keys / Elegir teclas"] --> B["grep -n 'keys' sxhkdrc"]
    B --> C{"Already used?<br/>¿Ya usada?"}
    C -->|Yes| A
    C -->|No| D["Write: comment, keys (no indent), command (indented)<br/>Escribir: comentario, teclas (sin sangría), comando (con sangría)"]
    D --> E["Save in nvim: Esc, :wq, Enter"]
    E --> F["pkill -USR1 -x sxhkd"]
    F --> G["Test it / Probarlo"]
```

## 5. Installing a package / Instalar un paquete

```mermaid
flowchart TD
    A["Need a tool / Necesito una herramienta"] --> B["paru -Ss name"]
    B --> C{"Found?<br/>¿Aparece?"}
    C -->|Yes| D["paru -S --needed name"]
    C -->|No| E["Official repo of the project (GitHub)"]
    D --> F{"Dependency error?<br/>¿Error de dependencia?"}
    F -->|No| G["Done / Listo"]
    F -->|"Yes, AUR dep removed"| E
    E --> H["git clone → python -m venv venv → pip install -r REQUIREMENTS"]
    H --> G
```

Real case / Caso real: `recon-ng` → `python-flasgger` no longer in the AUR → installed from source in a venv. / ya no estaba en el AUR → instalado desde el código fuente en un venv.

## 6. VM, OVA or real install? / ¿VM, OVA o instalación real?

```mermaid
flowchart TD
    A["I have my configured VM<br/>Tengo mi VM configurada"] --> B{"What do I want?<br/>¿Qué quiero?"}
    B -->|"More VMs / Más VM"| C["Export OVA with ovftool<br/>open in VMware"]
    B -->|"Same on a real PC<br/>Lo mismo en un PC real"| D["Clean Arch install + GRUB<br/>(dual boot with Windows)"]
    D --> E["Restore script:<br/>package list + dotfiles"]
    C --> F["Clean the template first:<br/>passwords, sudo NOPASSWD, SSH keys, history"]
    B -->|"Boot menu choice<br/>Elegir al arrancar"| D
    C -. "NOT an installer / NO es un instalador" .-> D
```

## 7. Window management cheat sheet / Chuleta de ventanas

```mermaid
mindmap
  root((Super = Win key))
    Open / Abrir
      Enter terminal
      Space launcher
      Shift+F Firefox
    Close / Cerrar
      Q close
      X close
      Shift+X kill
    Move focus / Foco
      Alt+arrows
      Alt+Tab
    Resize / Redimensionar
      Ctrl+arrows
      = balance
    Workspaces / Escritorios
      1..9 switch
      Ctrl+1..9 send window
    Kitty
      Ctrl+Shift+V paste
      F1..F4 buffers
      Ctrl+Shift+F5 reload
```

---

*Documentación técnica elaborada por: Ángel Baz Monteiro · https://github.com/ImSothe*
