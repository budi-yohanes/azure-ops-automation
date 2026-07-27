<#
.SYNOPSIS
    Automated Log Cleanup & Disk Space Optimization Script
.DESCRIPTION
    Purges stale Windows event logs, IIS log files, and temp diagnostics exceeding retention thresholds.
.NOTES
    Author: Budi Yohanes Satrio W.
#>

param (
    [string]$TargetLogFolder = "C:\inetpub\logs\LogFiles",
    [int]$RetentionDays = 30
)

Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host " [LOG CLEANUP] Purging logs older than $RetentionDays days in $TargetLogFolder" -ForegroundColor Cyan
Write-Host "==========================================================================" -ForegroundColor Cyan

if (Test-Path $TargetLogFolder) {
    $staleLogs = Get-ChildItem -Path $TargetLogFolder -Recurse -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$RetentionDays) }
    
    $freedBytes = 0
    foreach ($file in $staleLogs) {
        $freedBytes += $file.Length
        Remove-Item -Path $file.FullName -Force
    }
    
    Write-Host "[SUCCESS] Cleaned up $($staleLogs.Count) log files." -ForegroundColor Green
    Write-Host "[SUMMARY] Total disk space reclaimed: $([math]::Round($freedBytes / 1MB, 2)) MB" -ForegroundColor Green
} else {
    Write-Host "[INFO] Target log directory $TargetLogFolder does not exist. Skipping." -ForegroundColor Gray
}
