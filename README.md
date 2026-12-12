# IAM Analyst Home Lab

**Jarrel Del Rosario · CompTIA Security+ · L2 Application Support**

I use this lab to explore how access should change when employees join, transfer or leave. I document the request, make the change in Active Directory, then compare the resulting group memberships with the approved assignments in a fictional company.

## [Project 01 · Active Directory user lifecycle management](Project-01-Active-Directory-User-Lifecycle-Management/)

I provisioned five accounts on Windows Server 2022 and used PowerShell to verify two changes.

| Scenario | What I verified |
|---|---|
| [Department transfer](Project-01-Active-Directory-User-Lifecycle-Management/screenshots/07b-after-transfer.webp) | John moved to Operations, lost his Finance group membership and kept the employee group. |
| [Offboarding](Project-01-Active-Directory-User-Lifecycle-Management/screenshots/08b-after-deprovisioning.webp) | Mark’s account was disabled and moved to Disabled Accounts. Only Domain Users remained. |

**Final review** — All five accounts matched the expected department, status and direct group assignments. Four remained enabled. The review did not test effective application permissions or active sessions.

[Access matrix](Project-01-Active-Directory-User-Lifecycle-Management/access-control-matrix.csv) · [Review findings](Project-01-Active-Directory-User-Lifecycle-Management/audit-findings.md) · [PowerShell review script](Project-01-Active-Directory-User-Lifecycle-Management/iam-lifecycle.ps1)

## Planned projects

- **02 · Role-based access control and governance** — Test whether group assignments grant the intended resource permissions.
- **03 · Identity security monitoring** — Use Wazuh to investigate Active Directory account changes.
