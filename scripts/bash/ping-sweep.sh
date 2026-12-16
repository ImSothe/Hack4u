#!/bin/bash
# Ping sweep of a /24 network: prints every host that answers.
# Usage: ./ping-sweep.sh [network-prefix]     e.g. ./ping-sweep.sh 192.168.1
# Use it only on networks you own or administer.

prefix="${1:-192.168.1}"

for i in $(seq 1 254); do
  # One ping per address, all launched in parallel (&); output hidden, only the echo is kept.
  ping -c 1 -W 1 "$prefix.$i" &>/dev/null && echo "[+] Host $prefix.$i - ACTIVE" &
done; wait
