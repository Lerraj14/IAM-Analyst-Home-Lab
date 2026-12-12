# Active Directory | Joiner, mover and leaver lab

**Jarrel Del Rosario · IAM Project 01 · 12 December 2026**

I built a Windows Server 2022 domain in VMware Workstation and managed five fictional employees at Horizon Technologies. My final review compared each account’s status and direct group memberships with the assignments expected after a transfer and a resignation.

**Result** — Four enabled accounts, one disabled account and zero discrepancies across the five reviewed records. The most important check was whether John still belonged to Finance after moving to Operations.

## Lab setup

I installed AD DS on IAM-DC-01 (192.168.189.10), promoted it in the corp.example.test forest and created six organizational units under Horizon Technologies. I used Active Directory Users and Computers for provisioning and PowerShell for changes and validation.

## What changed

| Request | Action | Evidence |
|---|---|---|
| IAM-REQ-001 | Created five accounts and assigned department groups | [06-user-provisioning](screenshots/06-user-provisioning.webp) |
| IAM-REQ-002 | Moved John Santos to Operations and replaced his Finance membership | [07a-before-transfer](screenshots/07a-before-transfer.webp) → [07b-after-transfer](screenshots/07b-after-transfer.webp) |
| IAM-REQ-003 | Disabled Mark Mendoza, removed both business groups and retained the account for review | [08a-before-deprovisioning](screenshots/08a-before-deprovisioning.webp) → [08b-after-deprovisioning](screenshots/08b-after-deprovisioning.webp) |
| IAM-REV-001 | Checked final direct groups and account status against the matrix | [09-access-review-audit](screenshots/09-access-review-audit.webp) |

## Review the evidence

- [Simulated requests](access-request-tickets.md)
- [Expected assignments](access-control-matrix.csv)
- [Final report transcribed from screenshot 09](access-review-report.csv)
- [Findings and scope](audit-findings.md)
- [Read-only PowerShell review](iam-lifecycle.ps1)

Run the script from this directory in Windows PowerShell with the ActiveDirectory module and read access to the lab. It writes a timestamped CSV and leaves the directory objects unchanged. This companion script was prepared after the lab and has not been run against the VM.

## Infrastructure evidence

- [01-windows-server-installation](screenshots/01-windows-server-installation.webp)
- [02-active-directory-installation](screenshots/02-active-directory-installation.webp)
- [03-domain-controller-configuration](screenshots/03-domain-controller-configuration.webp)
- [04-organizational-units](screenshots/04-organizational-units.webp)
- [05-security-groups](screenshots/05-security-groups.webp)
