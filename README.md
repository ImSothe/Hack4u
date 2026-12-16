# Hack4u

My learning log for the [Hack4u](https://hack4u.io) academy: what I studied, what I built while following each course, and the evidence (notes, configs, scripts, certificates).

🇪🇸 [Leer en español](README.es.md)

![Status](https://img.shields.io/badge/status-in%20progress-yellow)
![Arch Linux](https://img.shields.io/badge/Arch%20Linux-bspwm-1793D1?logo=archlinux&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-blue)

---

## Why this repo exists

I work in IT and I want a place that shows **what I can do**, not only a list of courses. For a recruiter it is a quick way to see my level and my way of working. For me it is a manual I can come back to when I forget a shortcut or a command.

## Courses

| Course | Level | Status | Notes |
|---|---|---|---|
| **Arch Linux desde Cero** | Beginner | Done | [Notes](docs/arch-linux-from-scratch.md) · [Diagrams](docs/diagrams.md) · [configs](configs/) · [scripts](scripts/) |
| **Scripting en Bash** | Intermediate | In progress | [Notes](docs/bash-scripting.md) · [Diagrams](docs/diagrams-bash.md) · [scripts](scripts/bash/) |
| More courses | | Planned | Added here as I finish them |

Certificates are in [`certificates/`](certificates/) and can be verified on the Hack4u website:

- **Arch Linux desde Cero** (2026-12-11): [verify certificate 3207-4834-2217-2798](https://hack4u.io/certificate/3207-4834-2217-2798)

[![Arch Linux desde Cero certificate](certificates/arch-linux-desde-cero.jpg)](https://hack4u.io/certificate/3207-4834-2217-2798)

## Arch Linux desde Cero: what I can do now

- **Install and recover a system:** Arch in a VMware VM, network (NAT, DHCP), users, groups and `sudo`. I fixed a VM that booted into an emergency shell (`init=/bin/bash`) without network.
- **Build a tiling desktop:** LightDM + **bspwm** + **sxhkd** + Polybar + picom + rofi, using the gh0stzk dotfiles. I read the installer before running it.
- **Customise it:** my own keybindings (and solving a conflict), Kitty terminal with the Tokyo Night palette, zsh, **Neovim with NvChad**, `fzf` built from source.
- **Manage packages:** `pacman`, the AUR with `paru`, and what to do when an AUR package disappears (I installed `recon-ng` from source in a Python virtual environment).
- **Remote administration:** SSH with a dedicated key pair, so I can configure the machine from Windows.
- **Reproducibility:** export the VM as an OVA to create more machines, and know why it is not valid as an installer for a physical PC.

Details, commands and the mistakes I made along the way are in [docs/arch-linux-from-scratch.md](docs/arch-linux-from-scratch.md).

## Repository layout

```text
Hack4u/
├── README.md / README.es.md   this page in English and Spanish
├── docs/                      notes per course
├── configs/                   my configuration files (kitty, sxhkd)
├── scripts/                   helper scripts
└── certificates/              course certificates (coming soon)
```

## Security and scope

- No passwords, keys or tokens are stored here.
- The offensive-security tools mentioned in the notes are for **my own lab and authorised practice** only.

## Author

**Ángel Baz Monteiro**: [github.com/ImSothe](https://github.com/ImSothe)

## License

[MIT](LICENSE)
