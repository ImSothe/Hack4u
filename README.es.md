# Hack4u

Mi diario de aprendizaje de la academia [Hack4u](https://hack4u.io): qué he estudiado, qué he montado mientras seguía cada curso y las pruebas (apuntes, configuraciones, scripts, certificados).

🇬🇧 [Read in English](README.md)

![Estado](https://img.shields.io/badge/estado-en%20curso-yellow)
![Arch Linux](https://img.shields.io/badge/Arch%20Linux-bspwm-1793D1?logo=archlinux&logoColor=white)
![Licencia](https://img.shields.io/badge/licencia-MIT-blue)

---

## Por qué existe este repo

Trabajo en IT y quiero un sitio que muestre **lo que sé hacer**, no solo una lista de cursos. A un reclutador le sirve para ver mi nivel y mi forma de trabajar. A mí me sirve de manual al que volver cuando olvido un atajo o un comando.

## Cursos

| Curso | Nivel | Estado | Notas |
|---|---|---|---|
| **Arch Linux desde Cero** | Principiante | Hecho | [Apuntes](docs/arch-linux-desde-cero.md) · [Diagramas](docs/diagrams.md) · [configs](configs/) · [scripts](scripts/) |
| **Scripting en Bash** | Intermedio | En curso | [Apuntes](docs/scripting-en-bash.md) · [Diagramas](docs/diagrams-bash.md) · [scripts](scripts/bash/) |
| Más cursos | | Previsto | Se añaden aquí al terminarlos |

Los certificados están en [`certificates/`](certificates/) y se pueden verificar en la web de Hack4u:

- **Arch Linux desde Cero** (11-12-2026): [verificar certificado 3207-4834-2217-2798](https://hack4u.io/certificate/3207-4834-2217-2798)

[![Certificado Arch Linux desde Cero](certificates/arch-linux-desde-cero.jpg)](https://hack4u.io/certificate/3207-4834-2217-2798)

## Arch Linux desde Cero: lo que sé hacer ahora

- **Instalar y recuperar un sistema:** Arch en una VM de VMware, red (NAT, DHCP), usuarios, grupos y `sudo`. Arreglé una VM que arrancaba en un shell de emergencia (`init=/bin/bash`) y sin red.
- **Montar un escritorio en mosaico:** LightDM + **bspwm** + **sxhkd** + Polybar + picom + rofi, con los dotfiles de gh0stzk. Leí el instalador antes de ejecutarlo.
- **Personalizarlo:** atajos propios (y resolver un conflicto), terminal Kitty con la paleta Tokyo Night, zsh, **Neovim con NvChad** y `fzf` compilado desde el código fuente.
- **Gestionar paquetes:** `pacman`, el AUR con `paru`, y qué hacer cuando un paquete del AUR desaparece (instalé `recon-ng` desde el código fuente en un entorno virtual de Python).
- **Administración remota:** SSH con un par de claves propio, para configurar la máquina desde Windows.
- **Reproducibilidad:** exportar la VM como OVA para crear más máquinas, y saber por qué no vale como instalador de un PC físico.

El detalle, los comandos y los errores que cometí por el camino están en [docs/arch-linux-desde-cero.md](docs/arch-linux-desde-cero.md).

## Estructura

```text
Hack4u/
├── README.md / README.es.md   esta página en inglés y en español
├── docs/                      apuntes por curso
├── configs/                   mis ficheros de configuración (kitty, sxhkd)
├── scripts/                   scripts de ayuda
└── certificates/              certificados de los cursos (próximamente)
```

## Seguridad y alcance

- Aquí no hay contraseñas, claves ni tokens.
- Las herramientas de seguridad ofensiva que aparecen en los apuntes son solo para **mi laboratorio y práctica autorizada**.

## Autor

**Ángel Baz Monteiro**: [github.com/ImSothe](https://github.com/ImSothe)

## Licencia

[MIT](LICENSE)
