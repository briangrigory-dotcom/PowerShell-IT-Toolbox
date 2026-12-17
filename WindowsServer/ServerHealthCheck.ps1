
# Windows Server Health Check
# Author: Griggs
# Purpose: Collect basic Windows Server health information

Write-Host "===== WINDOWS SERVER HEALTH CHECK =====" -ForegroundColor Cyan

# Computer Information
$Computer = Get-CimInstance Win32_ComputerSystem
$OS = Get-CimInstance Win32_OperatingSystem

Write-Host "`nSERVER INFORMATION" -ForegroundColor Yellow

[PSCustomObject]@{
    ServerName = $Computer.Name
    Domain     = $Computer.Domain
    OS         = $OS.Caption
    Version    = $OS.Version
    LastBoot   = $OS.LastBootUpTime
} | Format-List

# Memory Usage
Write-Host "MEMORY USAGE" -ForegroundColor Yellow

$TotalMemory = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
$FreeMemory  = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
$UsedMemory  = [math]::Round($TotalMemory - $FreeMemory, 2)

[PSCustomObject]@{
    TotalGB = $TotalMemory
    UsedGB  = $UsedMemory
    FreeGB  = $FreeMemory
} | Format-List

# Disk Space
Write-Host "DISK SPACE" -ForegroundColor Yellow

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID,
    @{Name="TotalGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
    @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
    @{Name="FreePercent";Expression={
        [math]::Round(($_.FreeSpace / $_.Size) * 100, 2)
    }} |
Format-Table -AutoSize

Write-Host "`n===== HEALTH CHECK COMPLETE =====" -ForegroundColor Green
