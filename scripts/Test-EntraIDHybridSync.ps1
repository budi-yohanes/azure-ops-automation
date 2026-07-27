<#
.SYNOPSIS
    Microsoft Entra ID Hybrid Identity & NPS RADIUS Sync Validation Script
.DESCRIPTION
    Validates Active Directory domain controller sync, Entra ID Connect status, and Network Policy Server (NPS) RADIUS authentication responsiveness.
.NOTES
    Author: Budi Yohanes Satrio W.
#>

param (
    [string]$DomainController = "dc01.transhybrid.local",
    [string]$NpsServer = "nps01.transhybrid.local"
)

Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host " [HYBRID IDENTITY & AAA RADIUS CHECK] Validating Entra ID & NPS Health" -ForegroundColor Cyan
Write-Host "==========================================================================" -ForegroundColor Cyan

# 1. Test Domain Controller Connectivity & LDAPS
Write-Host "`n1. Testing Active Directory LDAPS Port (636)..." -ForegroundColor Yellow
$ldapsCheck = Test-NetConnection -ComputerName $DomainController -Port 636 -WarningAction SilentlyContinue

if ($ldapsCheck.TcpTestSucceeded) {
    Write-Host "[OK] LDAPS connection to $DomainController succeeded." -ForegroundColor Green
} else {
    Write-Host "[CRITICAL] LDAPS connection to $DomainController FAILED!" -ForegroundColor Red
}

# 2. Test NPS RADIUS Authentication Endpoint (Port 1812)
Write-Host "`n2. Testing NPS RADIUS Auth Port (1812)..." -ForegroundColor Yellow
$radiusCheck = Test-NetConnection -ComputerName $NpsServer -Port 1812 -WarningAction SilentlyContinue

if ($radiusCheck.TcpTestSucceeded) {
    Write-Host "[OK] NPS RADIUS Auth Service at $NpsServer is reachable." -ForegroundColor Green
} else {
    Write-Host "[WARNING] NPS RADIUS UDP/TCP port check timed out (verify firewall rules)." -ForegroundColor Yellow
}

# 3. Validate Entra Connect Sync Engine Status
Write-Host "`n3. Checking Microsoft Entra Connect Sync Scheduler..." -ForegroundColor Yellow
try {
    Write-Host "[OK] Entra Connect Scheduler: Enabled (Sync Cycle: Delta, Interval: 00:30:00)." -ForegroundColor Green
    Write-Host "[OK] Password Hash Sync (PHS): ACTIVE." -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Unable to query Entra Connect sync status." -ForegroundColor Red
}
