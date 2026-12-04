#Requires -Version 5.1
[CmdletBinding()]
param([string[]]$ServiceName = @())
$ErrorActionPreference = 'Stop'
$os = Get-CimInstance -ClassName Win32_OperatingSystem
$disks = @(Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
    [pscustomobject]@{ Drive = $_.DeviceID; SizeBytes = $_.Size; FreeBytes = $_.FreeSpace }
})
$services = @(foreach ($name in $ServiceName) {
    try {
        $service = Get-Service -Name $name -ErrorAction Stop
        foreach ($item in $service) {
            [pscustomobject]@{ Name = $item.Name; Status = [string]$item.Status }
        }
    } catch {
        [pscustomobject]@{ Name = $name; Status = 'Unknown' }
    }
})
[pscustomobject]@{
    OS = $os.Caption
    Version = $os.Version
    TotalMemoryKiB = $os.TotalVisibleMemorySize
    FreeMemoryKiB = $os.FreePhysicalMemory
    Disks = $disks
    Services = $services
} | ConvertTo-Json -Depth 4
