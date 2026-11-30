# Hardware Inventory

## Overview

The on-premises infrastructure is hosted on a Dell Inspiron 5680 workstation repurposed as a dedicated virtualization server.

The server provides the computing, memory, storage, and networking resources required to host the enterprise homelab.

## Hardware Specifications

| Component               | Specification                 |
| ----------------------- | ----------------------------- |
| Hardware Model          | Dell Inspiron 5680            |
| Processor               | Intel Core i7-8700 @ 3.20 GHz |
| Physical Cores          | 6                             |
| Logical Processors      | 12                            |
| Architecture            | x86_64                        |
| Hardware Virtualization | Intel VT-x                    |
| Installed RAM           | 16 GB                         |
| OS-visible Memory       | 15 GiB                        |
| System Disk             | 119.2 GiB                     |
| Data Disk               | 3.6 TiB                       |
| Swap                    | 8 GiB                         |

## Hypervisor

| Component             | Version          |
| --------------------- | ---------------- |
| Hypervisor            | Proxmox VE       |
| Proxmox Version       | 9.3.1            |
| Kernel Version        | 7.0.14-30-pve    |
| Base Operating System | Debian GNU/Linux |

## Design Considerations

- Reuse existing hardware to minimize infrastructure costs.
- Prioritize system disk performance for critical workloads.
- Use the dedicated data disk for additional virtual machines, data storage, and local backups.
- Optimize virtual machine memory allocation to prevent resource exhaustion.
- Consider upgrading the physical memory to support additional workloads.

## Inventory and Validation

The following Linux commands were executed to collect and validate the hardware specifications:

| Command      | Purpose                                                  |
| ------------ | -------------------------------------------------------- |
| pveversion   | Identify the hypervisor version                          |
| lscpu        | Inspect CPU architecture and virtualization capabilities |
| free -h      | Review memory and swap utilization                       |
| lsblk        | Identify physical disks and partitions                   |
| pvesm status | Inspect Proxmox storage availability                     |

## Assessment

The current hardware is suitable for a small-scale hybrid enterprise infrastructure. Memory capacity is the primary constraint when running multiple Windows and Linux virtual machines concurrently.

## Last Updated

November 30, 2026
