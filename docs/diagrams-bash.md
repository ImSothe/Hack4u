# Diagrams / Diagramas: Scripting en Bash

Visual cheat sheet of the course so far (lesson 1). GitHub draws the diagrams (Mermaid) on this page. / Chuleta visual del curso hasta ahora (clase 1). GitHub dibuja los diagramas (Mermaid) en esta página.

Back to the notes / Volver a los apuntes: [EN](bash-scripting.md) · [ES](scripting-en-bash.md)

---

## 1. Interactive vs scripting / Interactivo vs scripting

```mermaid
flowchart LR
    A["Terminal<br/>(zsh, bash...)"] --> B["Interactive / Interactivo<br/>type a command, get an answer"]
    A --> C["Scripting<br/>commands saved in a file"]
    C --> D["shebang line: /bin/bash"]
    D --> E["chmod +x script.sh"]
    E --> F["./script.sh"]
    C -. "logic: if, for, &&, ||" .-> G["Automation / Automatización"]
```

Scripts are written in Bash even if your daily shell is zsh. / Los scripts se escriben en Bash aunque tu shell diaria sea zsh.

## 2. `&&` and `||`: exit codes / códigos de salida

```mermaid
flowchart TD
    A["command 1"] --> B{"exit code<br/>código de salida"}
    B -->|"0 = success / éxito"| C["&& runs command 2"]
    B -->|"not 0 = failure / fallo"| D["|| runs command 3"]
    C --> E["next line / siguiente línea"]
    D --> E
```

```bash
ping -c 1 192.168.1.100 &>/dev/null && echo "up" || echo "down"
```

## 3. Ping sweep with `&` and `wait` / Barrido de ping

```mermaid
flowchart TD
    S["for i in seq 1 254"] --> P1["ping .1 &"]
    S --> P2["ping .2 &"]
    S --> P3["ping .3 &"]
    S --> PN["... ping .254 &"]
    P1 --> W["wait<br/>(until all pings finish)"]
    P2 --> W
    P3 --> W
    PN --> W
    W --> O["only hosts that answered<br/>print [+] Host ... ACTIVE"]
```

Sequential: about 254 s with 1 s timeout. In parallel: a couple of seconds. / Secuencial: unos 254 s con 1 s de espera. En paralelo: un par de segundos.

## 4. The three bugs of my first script / Los tres fallos de mi primer script

```mermaid
flowchart LR
    A["ping -c 192.168.1.$1"] --> B["no packet count:<br/>-c needs a number"]
    A --> C["$1 is empty:<br/>the loop variable is $i"]
    B --> D["ping -c 1 192.168.1.$i"]
    C --> D
    D --> E["script works / funciona"]
```

## 5. System reconnaissance map / Mapa de enumeración

```mermaid
mindmap
  root((Linux host I own))
    Users / Usuarios
      cat /etc/passwd
      grep -vE nologin
    Network / Red
      ss -nltp
      ping + /dev/tcp
    Processes / Procesos
      ps -faux
      grep root
    Permissions / Permisos
      SUID: find -perm -4000
      getcap -r /
    Tools / Herramientas
      which bash
      which python3
```

Only on systems you own or are authorised to test. / Solo en sistemas propios o con permiso.

## 6. Checking a port without nmap / Puerto sin nmap

```mermaid
flowchart TD
    A["echo '' > /dev/tcp/IP/PORT"] --> B{"IP and port given?<br/>¿IP y puerto?"}
    B -->|"No"| C["bash: No such file or directory<br/>(it is only a path)"]
    B -->|"Yes"| D{"connection OK?"}
    D -->|Yes| E["open / abierto"]
    D -->|No| F["closed / cerrado"]
```

Works in bash only (not in zsh). / Solo funciona en bash (no en zsh).

---

*Documentación técnica elaborada por: Ángel Baz Monteiro · https://github.com/ImSothe*
