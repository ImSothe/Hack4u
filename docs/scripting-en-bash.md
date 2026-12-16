# Scripting en Bash: apuntes

Diagramas: [diagrams-bash.md](diagrams-bash.md). Curso: *Scripting en Bash* (Hack4u). Laboratorio: Arch Linux (zsh) en VMware, red NAT. 🇬🇧 [English version](bash-scripting.md)

> Estos apuntes combinan lo que **practiqué** en cada clase (sacado de mi historial de comandos) con un resumen breve de lo que explica.

## Clase 1: introducción, reconocimiento básico y primer script (2026-12-16)

### Qué explicó la clase

Es la introducción del curso, resumida con mis palabras:

- **Qué es Bash:** el intérprete por defecto en casi todo Linux (servidores, contenedores, sistemas embebidos). Sirve para escribir comandos a mano y como lenguaje para automatizar tareas.
- **Por qué importa en ciberseguridad:** casi siempre está disponible, aunque no haya Python ni tus herramientas. Con él se enumera un sistema, se automatiza lo repetitivo y se procesan salidas con `grep`, `awk` o `sed`.
- **Interactivo vs scripting:** lo primero es teclear comandos; lo segundo, guardarlos en un fichero con lógica y condiciones. Aunque uses zsh a diario, los scripts se escriben en Bash por compatibilidad.
- **Comprobar el shell:** `echo $SHELL`, `echo $BASH_VERSION` y `cat /etc/shells`.
- **Adelanto:** un barrido de ping y `/dev/tcp`, que practiqué después.
- **Alcance:** curso práctico, en consola y enfocado a ciberseguridad. Da por hecho que ya te mueves por el terminal; si no, el propio curso remite a Introducción a Linux.

### Qué practiqué

Los primeros pasos al auditar un Linux **propio**: qué usuarios hay, qué escucha en la red, qué procesos corren y qué ficheros tienen permisos especiales. Y mi primer script: un barrido de ping.

| Comando | Para qué sirve |
|---|---|
| `which bash` · `which python3` | Dónde está un programa y si está instalado |
| `cat /etc/passwd \| grep -vE 'nologin\|false'` | Usuarios con una shell de verdad (sin cuentas de servicio) |
| `ss -nltp` | Puertos TCP en escucha y qué proceso los abre (`-n` números, `-l` escuchando, `-t` TCP, `-p` proceso) |
| `ps -faux \| grep root \| head` | Procesos en árbol y los que corren como root |
| `find / -perm -4000 -type f 2>/dev/null` | Binarios con SUID (se ejecutan con los permisos de su dueño) |
| `getcap -r / 2>/dev/null` | Ficheros con *capabilities*, una alternativa más fina al SUID |
| `seq 1 254` | Genera una lista de números para un bucle |

`2>/dev/null` descarta los errores de "permiso denegado", que si no llenan la pantalla.

### Comprobar si un host responde

```bash
ping -c 1 192.168.1.100 &>/dev/null && echo "[+] Host Activo"
```
`&>/dev/null` esconde la salida de `ping`, y `&&` ejecuta el `echo` solo si el ping acertó (código de salida 0).

### Barrido de ping: [scripts/bash/ping-sweep.sh](../scripts/bash/ping-sweep.sh)

```bash
for i in $(seq 1 254); do
  ping -c 1 -W 1 "$prefix.$i" &>/dev/null && echo "[+] Host $prefix.$i - ACTIVE" &
done; wait
```
El `&` lanza todos los pings a la vez, y `wait` hace que el script no termine antes que ellos. Con 254 direcciones tarda un par de segundos en vez de minutos.

### Comprobar un puerto sin nmap

```bash
(echo '' > /dev/tcp/192.168.1.100/445) 2>/dev/null && echo "abierto" || echo "cerrado"
```
`/dev/tcp/IP/PUERTO` es una función de **bash** (no existe en zsh). Hay que dar IP **y** puerto.

> Todo esto solo en redes y equipos propios o con permiso.

### Errores que cometí

| Error | Causa | Solución |
|---|---|---|
| `cat /etc/passwd grep -vE ¨...¨` | Faltaba el `\|` y puse `¨` en vez de comillas | `\|` es AltGr+1; `"` es Shift+2; `'` junto a la `?` |
| `ping -c 192.168.1.X` | `-c` necesita un número de paquetes | `ping -c 1 ...` |
| IPs vacías (`192.168.1.`) | Usé `$1` (argumento del script) en vez de `$i` (variable del bucle) | `$i` |
| `/dev/tcp/192.168.1.100: No existe el fichero` | Faltaba el puerto | `/dev/tcp/192.168.1.100/445` |
| `ping` a la IP del vídeo no responde | Esa IP no existe en mi red (la VM va en una red NAT distinta) | Usar IPs de mi propia red |
| `echo $shell` vacío | Las variables de entorno van en mayúsculas | `echo $SHELL` |
| `cat /home/angel/Escritorio/...` | La carpeta es `Desktop` en un sistema en inglés | `~/Desktop` |

### Lo aprendido

- En Bash `&&` y `||` dependen del **código de salida**, y es la base de muchos scripts cortos.
- Los bucles con `&` y `wait` convierten una tarea lenta en una rápida.
- `$1`, `$2`... son argumentos del script; la variable del bucle es otra cosa.
- Linux distingue mayúsculas y las comillas importan: mitad de mis errores fueron de teclado.
- Muchas comprobaciones de red se pueden hacer sin instalar herramientas.

---

*Documentación técnica elaborada por: Ángel Baz Monteiro · https://github.com/ImSothe*
