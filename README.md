# Active Directory Automation & Security Hardening Lab

## Overview
Simulated enterprise Windows Server 2019/2022 Active Directory environment featuring automated identity lifecycle management, DNS/DHCP high availability, NTFS RBAC file shares, and GPO security hardening.

## Architecture & Services
- **Domain Controller:** Windows Server 2022 (`DC01.corp.fernandezlab.local`)
- **Services:** Active Directory Domain Services (AD DS), DNS, DHCP (failover scope), File Server Resource Manager (FSRM)
- **Clients:** Windows 11 Enterprise workstations

## Key Implementations
1. **Identity Lifecycle Automation (PowerShell):**
   - Automated bulk onboarding via CSV (`scripts/Bulk-User-Provisioning.ps1`) with automatic OU placement and RBAC security group assignment.
   - Automated offboarding script that disables accounts, revokes group memberships, moves objects to a `Disabled_Users` OU, and logs audit events.
2. **File Server & Access Control:**
   - Configured departmental network shares using the **AGDLP** (Accounts -> Global Groups -> Domain Local Groups -> Permissions) methodology.
   - Enforced NTFS permissions and FSRM storage quotas (5GB hard limit per user).
3. **Security Hardening via Group Policy (GPO):**
   - Enforced 14-character minimum password policy and account lockout thresholds (5 invalid attempts / 30-min lockout).
   - Disabled SMBv1, NTLMv1, and LLMNR to mitigate credential relay and pass-the-hash attacks.
   - Enabled PowerShell Script Block Logging and Command Line Process Auditing.
