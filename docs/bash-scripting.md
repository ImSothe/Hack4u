# Scripting en Bash: notes

Diagrams: [diagrams-bash.md](diagrams-bash.md). Course: *Scripting en Bash* (Hack4u). Lab: Arch Linux (zsh) in VMware, NAT network. 🇪🇸 [Versión en español](scripting-en-bash.md)

> These notes combine what I **practised** in each lesson (taken from my command history) with a short summary of what the lesson covers.

## Lesson 1: introduction, basic reconnaissance and a first script (2026-12-16)

### What the lesson covered

The course introduction, summarised in my own words:

- **What Bash is:** the default shell on almost every Linux system (servers, containers, embedded devices). It is both where you type commands and a language to automate tasks.
- **Why it matters in cybersecurity:** it is almost always available, even when there is no Python or none of your tools. With it you can enumerate a system, automate repetitive work and process output with `grep`, `awk` or `sed`.
- **Interactive vs scripting:** the first is typing commands by hand; the second is saving them in a file with logic and conditions. Even if you use zsh every day, scripts are written in Bash for compatibility.
- **Checking the shell:** `echo $SHELL`, `echo $BASH_VERSION` and `cat /etc/shells`.
- **Preview:** a ping sweep and `/dev/tcp`, which I practised afterwards.
- **Scope:** a hands-on, console-only course focused on cybersecurity. It assumes you already move around the terminal; otherwise the course itself points to Introducción a Linux.

### What I practised

The first steps when auditing a Linux system **I own**: which users exist, what listens on the network, which processes run and which files have special permissions. And my first script: a ping sweep.

| Command | What it is for |
|---|---|
| `which bash` · `which python3` | Where a program lives and whether it is installed |
| `cat /etc/passwd \| grep -vE 'nologin\|false'` | Users with a real shell (no service accounts) |
| `ss -nltp` | Listening TCP ports and the process behind them (`-n` numeric, `-l` listening, `-t` TCP, `-p` process) |
| `ps -faux \| grep root \| head` | Process tree and what runs as root |
| `find / -perm -4000 -type f 2>/dev/null` | SUID binaries (they run with their owner's permissions) |
| `getcap -r / 2>/dev/null` | Files with *capabilities*, a finer alternative to SUID |
| `seq 1 254` | Generates a list of numbers for a loop |

`2>/dev/null` discards the "permission denied" errors that would otherwise flood the screen.

### Checking whether a host answers

```bash
ping -c 1 192.168.1.100 &>/dev/null && echo "[+] Host Active"
```
`&>/dev/null` hides the output of `ping`, and `&&` runs the `echo` only if the ping succeeded (exit code 0).

### Ping sweep: [scripts/bash/ping-sweep.sh](../scripts/bash/ping-sweep.sh)

```bash
for i in $(seq 1 254); do
  ping -c 1 -W 1 "$prefix.$i" &>/dev/null && echo "[+] Host $prefix.$i - ACTIVE" &
done; wait
```
The `&` launches every ping at once, and `wait` stops the script from ending before they do. For 254 addresses it takes a couple of seconds instead of minutes.

### Checking a port without nmap

```bash
(echo '' > /dev/tcp/192.168.1.100/445) 2>/dev/null && echo "open" || echo "closed"
```
`/dev/tcp/IP/PORT` is a **bash** feature (it does not exist in zsh). You must give the IP **and** the port.

> Only on networks and machines I own or have permission to test.

### Mistakes I made

| Mistake | Cause | Fix |
|---|---|---|
| `cat /etc/passwd grep -vE ¨...¨` | Missing `\|` and typed `¨` instead of quotes | `\|` is AltGr+1; `"` is Shift+2; `'` is next to `?` |
| `ping -c 192.168.1.X` | `-c` needs a packet count | `ping -c 1 ...` |
| Empty IPs (`192.168.1.`) | Used `$1` (script argument) instead of `$i` (loop variable) | `$i` |
| `/dev/tcp/192.168.1.100: No such file` | Missing the port | `/dev/tcp/192.168.1.100/445` |
| `ping` to the video's IP gets no answer | That IP does not exist on my network (the VM is on a different NAT network) | Use IPs from my own network |
| `echo $shell` is empty | Environment variables are uppercase | `echo $SHELL` |
| `cat /home/angel/Escritorio/...` | The folder is `Desktop` on an English-language system | `~/Desktop` |

### What I learned

- In Bash `&&` and `||` depend on the **exit code**, which is the base of many short scripts.
- Loops with `&` and `wait` turn a slow task into a fast one.
- `$1`, `$2`... are script arguments; the loop variable is something else.
- Linux is case-sensitive and quotes matter: half of my mistakes were keyboard layout.
- Many network checks can be done without installing any tool.

---

*Technical documentation by: Ángel Baz Monteiro · https://github.com/ImSothe*
