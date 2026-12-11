#!/usr/bin/env bash
# Practice tools for my own lab. Use ONLY on systems you own or are authorised to test.
# recon-ng is left out: its AUR dependency (python-flasgger) no longer exists.
# Install it from source in a venv instead (see docs/arch-linux-from-scratch.md, section 9).
set -euo pipefail

df -h /   # these packages are big: make sure there is room first

paru -S --needed jdk21-openjdk aircrack-ng wfuzz burpsuite nikto john hashcat hydra \
  wireshark-qt tcpdump netcat metasploit exploitdb curl wget git jq python-pip \
  hcxtools hcxdumptool bettercap sherlock impacket proxychains-ng ghidra radare2 \
  gdb pwndbg binwalk foremost volatility3 steghide exiftool openvpn seclists caido
