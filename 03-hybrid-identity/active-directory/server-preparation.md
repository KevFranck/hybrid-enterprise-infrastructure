# Domain Controller Preparation

## Objective

Prepare a dedicated Windows Server virtual machine to host Active Directory Domain Services and DNS for the NexaCorp enterprise infrastructure.

## Initial Server Inventory

| Parameter            | Configuration                  |
| -------------------- | ------------------------------ |
| Hypervisor           | Proxmox VE                     |
| Virtual Machine ID   | 100                            |
| Operating System     | Windows Server 2025 Datacenter |
| OS Build             | 26100                          |
| vCPU                 | 2                              |
| Memory               | 6 GiB                          |
| System Disk          | 50 GiB                         |
| Partition Style      | GPT                            |
| Network Adapter      | VirtIO Ethernet                |
| Initial IPv4 Address | 192.168.8.247                  |
| Default Gateway      | 192.168.8.1                    |
| Address Assignment   | DHCP                           |

## Initial Role Assessment

The following server roles were available but not installed:

- Active Directory Domain Services
- DNS Server
- DHCP Server

## Server Naming Convention

A standardized naming convention is adopted to simplify infrastructure administration and identify server functions.

| Hostname | Purpose                               |
| -------- | ------------------------------------- |
| DC01     | Primary domain controller             |
| LNX01    | Linux server                          |
| FS01     | File server                           |
| SYNC01   | Cloud identity synchronization server |
| MON01    | Monitoring server                     |

## Hostname Configuration

The Windows Server hostname was changed using PowerShell.

```powershell
Rename-Computer -NewName "DC01" -Restart
```

## Validation

The hostname was verified after restarting the server.

```powershell
hostname
```

Expected output:

```text
DC01
```

![Hostname validation](../screenshots/dc01-hostname-validation.png)

## Design Rationale

- Standardize server naming.
- Identify infrastructure components by their assigned functions.
- Simplify administration and troubleshooting.
- Prepare the server for Active Directory deployment.

## Implementation Checklist

- [x] Collect server inventory
- [x] Verify existing server roles
- [x] Configure server hostname
- [ ] Validate time synchronization
- [ ] Configure static IPv4 address
- [ ] Configure DNS settings
- [ ] Install Active Directory Domain Services
- [ ] Promote the server to a domain controller
