#!/usr/bin/env bash
set -euo pipefail

cpus=$(nproc)
load=$(cut -d ' ' -f1 /proc/loadavg)
available=$(free -h | awk '/^Mem:/ {print $7}')

echo "CPUs: $cpus"
echo "Load (1 min): $load"
echo "Available memory: $available"
