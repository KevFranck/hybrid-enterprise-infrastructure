# Virtual Machine Inventory

## Overview

The Proxmox virtualization environment currently hosts two virtual machines dedicated to Windows and Linux enterprise services.

## Virtual Machine Inventory

| Parameter           | Windows Server | Red Hat     |
| ------------------- | -------------- | ----------- |
| VM ID               | 100            | 101         |
| VM Name             | WIN-SRV        | RHEL        |
| CPU Sockets         | 1              | 1           |
| CPU Cores           | 2              | 2           |
| Memory              | 6144 MiB       | 2048 MiB    |
| Boot Disk           | 50 GiB         | 150 GiB     |
| Storage Pool        | local-lvm      | hdd-data    |
| Disk Controller     | VirtIO SCSI    | VirtIO SCSI |
| Network Adapter     | VirtIO         | VirtIO      |
| Network Bridge      | vmbr0          | vmbr0       |
| NIC Firewall Option | Enabled        | Enabled     |
| CPU Type            | x86-64-v2-AES  | host        |

## VM 100 - Windows Server

### Current Configuration

- Windows Server 2025 installation media.
- UEFI firmware using OVMF.
- TPM version 2.0.
- SSD-backed system disk.
- VirtIO storage and network drivers.
- Q35 virtual machine architecture.

### Planned Enterprise Services

- Active Directory Domain Services.
- Domain Name System.
- Group Policy management.
- Centralized user administration.
- Microsoft Entra ID integration.

Planned hostname: DC01.

## VM 101 - Red Hat Enterprise Linux

### Current Configuration

- RHEL 10.3 installation media.
- HDD-backed system disk.
- Host CPU model.
- VirtIO storage and network interfaces.

### Planned Enterprise Services

- Linux server administration.
- Active Directory domain integration.
- Centralized authentication.
- SSH access management.
- Application hosting.
- Azure Arc integration.
- Infrastructure automation.

Planned hostname: LNX01.

## Resource Allocation

| Resource           | Total Allocated |
| ------------------ | --------------- |
| vCPU               | 4               |
| Memory             | 8 GiB           |
| Boot Disk Capacity | 200 GiB         |

## Validation Commands

```bash
qm list
qm config 100
qm config 101
```

## Future Improvements

- Confirm installed operating system versions.
- Configure standardized hostnames.
- Assign static IP addresses.
- Validate guest agent availability.
- Remove unnecessary installation media.
- Configure virtual machine backups.
- Optimize resource allocation based on workload requirements.

## Last Updated

November 30, 2026
