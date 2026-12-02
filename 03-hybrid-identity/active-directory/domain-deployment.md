# Active Directory Domain Deployment

## Objective

Implement centralized identity and access management for NexaCorp using Active Directory Domain Services on Windows Server 2025.

## Domain Architecture

| Parameter         | Value                 |
| ----------------- | --------------------- |
| Organization      | NexaCorp              |
| Forest Name       | ad.nexacorp.test      |
| Domain Name       | ad.nexacorp.test      |
| NetBIOS Name      | NEXACORP              |
| Domain Controller | DC01                  |
| FQDN              | dc01.ad.nexacorp.test |
| IPv4 Address      | 192.168.8.20          |

## Design Decisions

- Use a single forest and domain for the initial enterprise infrastructure.
- Implement centralized authentication and authorization.
- Use a reserved test domain namespace for the homelab environment.
- Configure a verified UPN suffix during Microsoft Entra ID integration.
- Organize enterprise resources using organizational units.

## AD DS Role Installation

The Active Directory Domain Services role and management tools were installed using PowerShell.

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
```

## Installation Validation

```powershell
Get-WindowsFeature AD-Domain-Services
```

## Domain Controller Promotion

DC01 was promoted to the first domain controller of a new Active Directory forest using PowerShell.

### Deployment Command

```powershell
Install-ADDSForest `
    -DomainName "ad.nexacorp.test" `
    -DomainNetbiosName "NEXACORP" `
    -InstallDNS
```

### Deployment Configuration

| Parameter          | Value            |
| ------------------ | ---------------- |
| Deployment Type    | New Forest       |
| Forest Root Domain | ad.nexacorp.test |
| NetBIOS Name       | NEXACORP         |
| Domain Controller  | DC01             |
| DNS Server         | Installed        |
| IPv4 Address       | 192.168.8.20     |

### Security Considerations

- A dedicated DSRM password was configured for directory recovery operations.
- Administrative credentials are excluded from source control.
- A pre-deployment virtual machine backup was performed.

### Validation Commands

```powershell
Get-ADForest
Get-ADDomain
Get-ADDomainController
Get-WindowsFeature AD-Domain-Services, DNS
Get-Service NTDS, DNS, Netlogon, KDC
ipconfig /all
```

### Design Rationale

Active Directory provides a centralized identity infrastructure for managing enterprise users, computers, authentication, authorization, and security policies.

DNS integration enables domain members to discover Active Directory services and domain controllers.

## Deployment Results

The Active Directory forest and domain were successfully deployed on Windows Server 2025.

| Component               | Result                  |
| ----------------------- | ----------------------- |
| Forest                  | ad.nexacorp.test        |
| Domain                  | ad.nexacorp.test        |
| Domain Functional Level | Windows2025Domain       |
| Forest Functional Level | Windows2025Forest       |
| Domain Controller       | DC01                    |
| Global Catalog          | Enabled                 |
| FSMO Roles              | All five hosted on DC01 |
| NTDS Service            | Running                 |
| DNS Service             | Running                 |
| Netlogon Service        | Running                 |
| Kerberos KDC Service    | Running                 |

## Infrastructure Limitations

The current infrastructure relies on a single domain controller, which represents a single point of failure.

Additional domain controllers may be deployed in future phases to improve availability and resilience.

## Validation Evidence

![Active Directory domain](../screenshots/ad-domain-validation.webp)

![Active Directory forest](../screenshots/ad-forest-validation.webp)

![Domain controller](../screenshots/domain-controller-validation.webp)

![Active Directory services](../screenshots/ad-services-validation.webp)

## Implementation Checklist

- [x] Prepare Windows Server
- [x] Configure static IPv4 addressing
- [x] Define domain architecture
- [x] Install Active Directory Domain Services
- [ ] Promote DC01 to a domain controller
- [ ] Create the Active Directory forest
- [ ] Configure DNS
- [ ] Validate domain services
- [ ] Create organizational units
- [ ] Configure users and security groups
- [ ] Configure Group Policy
- [ ] Integrate Linux systems
- [ ] Integrate Microsoft Entra ID
