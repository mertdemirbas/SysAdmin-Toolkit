#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
bash -n linux/inventory.sh
bash linux/inventory.sh --help | grep -q 'Usage:'
if bash linux/inventory.sh --invalid >/dev/null 2>&1; then exit 1; else [[ $? -eq 2 ]]; fi
out=$(bash linux/inventory.sh)
for title in Kernel Uptime Memory Filesystems 'Top processes (CPU snapshot)'; do
  grep -Fq "== $title ==" <<< "$out"
done
printf 'Linux syntax, help, invalid argument and five output sections passed.\n'
