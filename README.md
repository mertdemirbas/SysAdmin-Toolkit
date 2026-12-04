# SysAdmin Toolkit

[![Tests](https://github.com/mertdemirbas/SysAdmin-Toolkit/actions/workflows/tests.yml/badge.svg)](https://github.com/mertdemirbas/SysAdmin-Toolkit/actions/workflows/tests.yml)

A small collection of read-only local administration scripts for Linux and Windows. No proprietary code, network telemetry or automatic remediation.

## Linux
Run `bash linux/inventory.sh`. Reports kernel, uptime, memory, filesystem capacity and a top-process CPU snapshot. Requires Bash and standard GNU/Linux utilities (procps, coreutils, sed). Exit 0 on successful collection, 1 if a section fails, 2 for invalid usage or unsupported OS. This is inventory, not a health verdict.

## Windows
On Windows PowerShell 5.1+ run `.\windows\Get-SystemInventory.ps1 -ServiceName Spooler,W32Time`. Returns JSON with OS version, total/free memory (KiB), local fixed disk sizes (bytes), and requested service states. Missing/inaccessible services are Unknown. Requires local CIM access and compatible Windows cmdlets. Respect organizational script execution policy.

## Tests
Run `bash tests/test_inventory.sh` on Linux. Syntax, help, invalid arguments and output sections verified in a Linux container. Windows script is an initial implementation, not yet executed on Windows. Review output before sharing; filesystem and process names may be sensitive.

## Roadmap
Add targeted systemd diagnostics, certificate inventory and Windows automated tests. Keep all default actions read-only.

MIT licensed. Contributions welcome.

## Related projects

- [InfraGuard](https://github.com/mertdemirbas/InfraGuard) — Read-only Linux health checks.
- [LogPilot](https://github.com/mertdemirbas/LogPilot) — Local log and Oracle error-code summaries.

These are independent early-stage projects; the links do not imply implemented integrations.
