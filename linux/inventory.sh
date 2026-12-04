#!/usr/bin/env bash
# Local read-only inventory; no elevated privileges or network calls required.
set -u
if [[ $# -gt 1 || ( $# -eq 1 && $1 != --help ) ]]; then
  printf 'Usage: bash linux/inventory.sh [--help]\n' >&2; exit 2
fi
if [[ $# -eq 1 ]]; then
  printf 'Usage: bash linux/inventory.sh [--help]\nRead-only local Linux inventory.\n'; exit 0
fi
if [[ $(uname -s) != Linux ]]; then printf 'Linux required\n' >&2; exit 2; fi
failed=0
section() {
  printf '\n== %s ==\n' "$1"; shift
  if ! "$@"; then printf 'Unavailable\n' >&2; failed=1; fi
}
section Kernel uname -sr
section Uptime uptime
section Memory free -m
section Filesystems df -hP
section 'Top processes (CPU snapshot)' bash -c 'set -o pipefail; ps -eo pid,comm,pcpu,pmem --sort=-pcpu | sed -n "1,11p"'
exit "$failed"
