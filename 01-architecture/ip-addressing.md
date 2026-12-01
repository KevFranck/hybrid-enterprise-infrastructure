# IP Addressing Plan

## Overview

The initial enterprise infrastructure uses the 192.168.8.0/24 network. Static IP addresses are allocated to infrastructure components and servers, while client devices receive dynamic addresses from the existing DHCP server.

## Network Parameters

| Parameter          | Value          |
| ------------------ | -------------- |
| Network Address    | 192.168.8.0/24 |
| Subnet Mask        | 255.255.255.0  |
| Default Gateway    | 192.168.8.1    |
| Broadcast Address  | 192.168.8.255  |
| DHCP Server        | Tenda Router   |
| DHCP Start Address | 192.168.8.100  |
| DHCP End Address   | 192.168.8.249  |
| DHCP Pool Capacity | 150 addresses  |

## Address Allocation Strategy

| IP Range          | Purpose               |
| ----------------- | --------------------- |
| 192.168.8.1–9     | Network devices       |
| 192.168.8.10–19   | Hypervisors           |
| 192.168.8.20–49   | Enterprise servers    |
| 192.168.8.50–99   | Future infrastructure |
| 192.168.8.100–249 | DHCP clients          |
| 192.168.8.250–254 | Reserved addresses    |

## Infrastructure Addressing

| Device       | IP Address   | Assignment | Status      |
| ------------ | ------------ | ---------- | ----------- |
| Tenda Router | 192.168.8.1  | Static     | Operational |
| Proxmox VE   | 192.168.8.10 | Static     | Operational |
| DC01         | 192.168.8.20 | Static     | Operational |
| LNX01        | 192.168.8.21 | Static     | Planned     |
| FS01         | 192.168.8.22 | Static     | Reserved    |
| SYNC01       | 192.168.8.23 | Static     | Reserved    |
| MON01        | 192.168.8.24 | Static     | Reserved    |
| PC01         | DHCP         | Dynamic    | Planned     |

## Design Rationale

- Prevent overlapping static and dynamic IP address allocations.
- Provide predictable addressing for critical infrastructure services.
- Simplify server administration and troubleshooting.
- Maintain compatibility with the existing residential network.
- Avoid conflicts between multiple DHCP servers.

## Current Limitations

The infrastructure currently operates on a flat network shared with residential devices.

Dedicated VLANs, firewall policies, and network segmentation will be implemented during the hybrid networking phase.

## Validation

The existing DHCP allocation range was verified through the Tenda router administration interface.

Individual static IP address availability must be verified before assignment.

![DHCP pool validation](screenshots/dhcp-pool.png)

## Last Updated

November 30, 2026
