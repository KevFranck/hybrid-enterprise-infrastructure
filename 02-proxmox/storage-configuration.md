# Storage Configuration

## Overview

The Proxmox host uses a two-disk storage architecture to separate system workloads from high-capacity storage requirements.

## Physical Storage

| Device   | Model                      | Type | Capacity |
| -------- | -------------------------- | ---- | -------- |
| /dev/sda | Seagate ST4000DM004-2CV104 | HDD  | 4 TB     |
| /dev/sdb | SK Hynix SC311 SATA        | SSD  | 128 GB   |

## Storage Architecture

The SSD hosts the Proxmox operating system and performance-sensitive virtual machine disks.

The HDD provides additional capacity for virtual machines, ISO images, backups, and container templates.

## Proxmox Storage Pools

| Storage ID | Type      | Location      | Supported Content                        |
| ---------- | --------- | ------------- | ---------------------------------------- |
| local      | Directory | /var/lib/vz   | ISO images, backups, templates, imports  |
| local-lvm  | LVM Thin  | pve/data      | VM disks, container root filesystems     |
| hdd-data   | Directory | /mnt/hdd-data | VM disks, ISO images, backups, templates |

## SSD Logical Volume Layout

| Logical Volume | Capacity | Purpose                      |
| -------------- | -------- | ---------------------------- |
| pve-root       | 39.6 GiB | Proxmox operating system     |
| pve-swap       | 8 GiB    | Swap space                   |
| pve-data       | 63.9 GiB | LVM thin-provisioned storage |

## Storage Utilization

The following values were recorded during the initial infrastructure inventory.

| Storage Pool | Utilization |
| ------------ | ----------- |
| local        | 11.49%      |
| local-lvm    | 25.16%      |
| hdd-data     | 0.29%       |

## Virtual Machine Disk Placement

| Virtual Machine | Storage Pool | Provisioned Capacity |
| --------------- | ------------ | -------------------- |
| WIN-SRV         | local-lvm    | 50 GiB               |
| RHEL            | hdd-data     | 150 GiB              |

## Design Rationale

- Use SSD storage for the hypervisor and critical workloads.
- Use LVM thin provisioning to optimize SSD capacity utilization.
- Use high-capacity HDD storage for additional workloads and local backups.
- Separate operating system disks from future application and user data disks.

## Validation Commands

```bash
lsblk
lsblk -d -o NAME,SIZE,ROTA,MODEL
pvesm status
cat /etc/pve/storage.cfg
```

## Limitations and Future Improvements

- Limited SSD capacity.
- No verified storage redundancy.
- Local backups do not provide protection against the loss of the entire host.
- Off-site backup integration with Microsoft Azure is planned.
- Additional data disks will be provisioned as required.

## Last Updated

November 30, 2026
