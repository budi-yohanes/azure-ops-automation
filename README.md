# ⚡ Azure Operations & Infrastructure Automation Utility Suite (`azure-ops-automation`)

[![PowerShell](https://img.shields.io/badge/PowerShell-7.4+-5391FE?style=for-the-badge&logo=powershell)](https://learn.microsoft.com/en-us/powershell/)
[![Bash](https://img.shields.io/badge/Bash-Shell%20Scripting-4EAA25?style=for-the-badge&logo=gnubash)](https://www.gnu.org/software/bash/)

This repository contains an **enterprise automation utility suite** designed for **Azure Local (Azure Stack HCI)**, Hyper-V Failover Clusters, Microsoft Entra ID Hybrid Identity, and Linux container nodes. Developed and refined over 15+ years of infrastructure operation, these scripts enforce operational excellence, automated maintenance, backup verification, and disaster recovery readiness.

---

## 📂 Included Utility Scripts

| Script Name | Environment | Description & Utility |
| :--- | :--- | :--- |
| 📄 [`Test-ClusterFailover.ps1`](./scripts/Test-ClusterFailover.ps1) | PowerShell (Windows Core / HCI) | Automated Hyper-V Failover Cluster node validation, S2D storage pool health check, and live migration drain simulation. |
| 📄 [`Test-BackupHealth.ps1`](./scripts/Test-BackupHealth.ps1) | PowerShell | Validates daily backup completion for Percona XtraDB Galera SQL, YugabyteDB snapshots, and AKS Arc Velero cluster backups. |
| 📄 [`Invoke-LogCleanup.ps1`](./scripts/Invoke-LogCleanup.ps1) | PowerShell | Automated log retention enforcement and disk space reclamation for IIS/Windows diagnostic logs. |
| 📄 [`Test-EntraIDHybridSync.ps1`](./scripts/Test-EntraIDHybridSync.ps1) | PowerShell | Validates Active Directory LDAPS (636), NPS RADIUS authentication endpoints (1812), and Entra Connect sync cycle health. |
| 📄 [`log_cleanup.sh`](./scripts/log_cleanup.sh) | Bash (Ubuntu / CentOS) | Truncates container runtime logs, vacuums systemd journal logs to 500M, and purges archived syslog files. |

---

## 🛠️ Usage Examples

```powershell
# Run cluster health & S2D failover validation
.\scripts\Test-ClusterFailover.ps1 -ClusterName "THC-HCI-CL01" -SimulateDrain

# Run daily multi-site backup health audit
.\scripts\Test-BackupHealth.ps1 -BackupStoragePath "\\10.200.0.50\backups" -MaxAgeHours 24

# Verify Entra ID & NPS RADIUS auth endpoints
.\scripts\Test-EntraIDHybridSync.ps1 -DomainController "dc01.transhybrid.local" -NpsServer "nps01.transhybrid.local"
```
