# Hybrid Enterprise Infrastructure Lab

![Status](https://img.shields.io/badge/Status-In%20Progress-orange)
![Proxmox](https://img.shields.io/badge/Proxmox-VE-E57000)
![Windows](https://img.shields.io/badge/Windows-Server-0078D4)
![Linux](https://img.shields.io/badge/Linux-Red%20Hat-EE0000)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4)

## Project Overview

This project focuses on the design, deployment, administration, automation, and security of a hybrid enterprise IT infrastructure combining an on-premises environment with Microsoft Azure cloud services.

The infrastructure simulates a small enterprise named NexaCorp, with 30 employees distributed across five departments.

## Objectives

- Build and administer a virtualized on-premises infrastructure.
- Implement centralized identity and access management.
- Integrate Windows and Linux systems.
- Connect on-premises infrastructure to Microsoft Azure.
- Implement secure networking and access controls.
- Configure monitoring, backup, and disaster recovery solutions.
- Automate infrastructure deployment and administrative tasks.
- Document technical configurations, troubleshooting, and validation procedures.

## Technologies

| Category            | Technologies                                         |
| ------------------- | ---------------------------------------------------- |
| Virtualization      | Proxmox VE                                           |
| Operating Systems   | Windows Server, Windows 11, Red Hat Enterprise Linux |
| Identity Management | Active Directory, Microsoft Entra ID, SSSD           |
| Networking          | Cisco, VLANs, DNS, DHCP, VPN, OPNsense               |
| Cloud               | Microsoft Azure, Azure Arc, Azure Virtual Network    |
| Monitoring          | Azure Monitor, Grafana, Zabbix                       |
| Automation          | PowerShell, Bash, Ansible, Terraform                 |
| Version Control     | Git, GitHub                                          |

## Project Roadmap

- [ ] Infrastructure planning and architecture
- [ ] Proxmox infrastructure configuration and validation
- [ ] Hybrid identity and access management
- [ ] Centralized server management with Azure Arc
- [ ] Secure hybrid network connectivity
- [ ] Storage, backup and disaster recovery
- [ ] Infrastructure monitoring and security
- [ ] Infrastructure automation

## Project Documentation

| Module | Documentation                                      |
| ------ | -------------------------------------------------- |
| 01     | [Infrastructure Architecture](01-architecture/)    |
| 02     | [Proxmox Virtualization](02-proxmox/)              |
| 03     | [Hybrid Identity Management](03-hybrid-identity/)  |
| 04     | [Azure Arc](04-azure-arc/)                         |
| 05     | [Hybrid Networking](05-hybrid-networking/)         |
| 06     | [Storage and Backup](06-storage-backup/)           |
| 07     | [Monitoring and Security](07-monitoring-security/) |
| 08     | [Infrastructure Automation](08-automation/)        |

## Troubleshooting

Technical issues, root cause analysis, and implemented solutions will be documented in the [Troubleshooting](troubleshooting/) section.

## Project Status

This project is under active development. Each module will be documented as its implementation and validation are completed.

## Disclaimer

This infrastructure is a personal homelab designed for practical learning and professional skills development. NexaCorp is a fictional enterprise.
