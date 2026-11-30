# Network Configuration

## Overview

The Proxmox host is connected to the local network through a Linux bridge. This configuration provides virtual machines with direct connectivity to the physical LAN.

## Network Parameters

| Parameter             | Value          |
| --------------------- | -------------- |
| Network Address       | 192.168.8.0/24 |
| Subnet Mask           | 255.255.255.0  |
| Default Gateway       | 192.168.8.1    |
| Proxmox Management IP | 192.168.8.10   |
| Address Assignment    | Static         |
| Virtual Bridge        | vmbr0          |
| Physical Bridge Port  | nic0           |

## Network Interfaces

| Interface  | Function                                           |
| ---------- | -------------------------------------------------- |
| lo         | Loopback interface                                 |
| nic0       | Physical Ethernet uplink                           |
| nic1       | Additional interface declared in the configuration |
| wlp3s0     | Wireless network interface                         |
| vmbr0      | Linux virtual bridge                               |
| tailscale0 | Remote management interface                        |

## Bridge Configuration

The following configuration was validated on the Proxmox host.

```text
auto vmbr0
iface vmbr0 inet static
    address 192.168.8.10/24
    gateway 192.168.8.1
    bridge-ports nic0
    bridge-stp off
    bridge-fd 0
```

## Virtual Machine Connectivity

Both virtual machines are connected to vmbr0 using VirtIO network adapters.

| Virtual Machine | Adapter | Bridge |
| --------------- | ------- | ------ |
| WIN-SRV         | VirtIO  | vmbr0  |
| RHEL            | VirtIO  | vmbr0  |

## Remote Management

Tailscale is configured to provide remote access to the Proxmox infrastructure.

Private remote access identifiers and device-specific information are excluded from public documentation.

## Validation Commands

```bash
ip -br addr
ip route
cat /etc/network/interfaces
```

## Current Limitations

- Virtual machines currently share the same LAN.
- Network segmentation has not yet been implemented.
- Connectivity and availability of the additional physical interface require validation.
- Firewall enforcement requires further validation.
- Azure virtual network connectivity has not yet been implemented.

## Future Improvements

- Implement VLAN-based network segmentation.
- Deploy a dedicated virtual firewall.
- Separate management, server, and client networks.
- Establish secure connectivity between the on-premises infrastructure and Microsoft Azure.

## Last Updated

November 30, 2026
