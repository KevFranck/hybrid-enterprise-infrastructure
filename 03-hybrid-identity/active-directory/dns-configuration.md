# DNS Infrastructure Configuration

## Objective

Implement centralized DNS services to support Active Directory, internal hostname resolution, external name resolution, and reverse DNS lookups.

## DNS Server Configuration

| Parameter       | Value            |
| --------------- | ---------------- |
| DNS Server      | DC01             |
| IPv4 Address    | 192.168.8.20     |
| DNS Domain      | ad.nexacorp.test |
| DNS Forwarder   | 192.168.8.1      |
| DNS Integration | Active Directory |

## Forward Lookup Zones

| Zone                     | Purpose                            |
| ------------------------ | ---------------------------------- |
| ad.nexacorp.test         | Internal domain name resolution    |
| \_msdcs.ad.nexacorp.test | Active Directory service discovery |

## DNS Client Configuration

```powershell
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" `
    -ServerAddresses 192.168.8.20
```

## DNS Forwarder Configuration

External DNS queries are forwarded to the existing network router.

```powershell
Set-DnsServerForwarder -IPAddress 192.168.8.1
```

## Reverse Lookup Zone

An Active Directory-integrated reverse lookup zone was configured for the local IPv4 subnet.

```powershell
Add-DnsServerPrimaryZone `
    -NetworkID "192.168.8.0/24" `
    -ReplicationScope "Domain" `
    -DynamicUpdate Secure
```

## PTR Record Configuration

```powershell
Add-DnsServerResourceRecordPtr `
    -Name "20" `
    -ZoneName "8.168.192.in-addr.arpa" `
    -PtrDomainName "dc01.ad.nexacorp.test"
```

## DNS Validation

| Test                     | Expected Result                          |
| ------------------------ | ---------------------------------------- |
| Internal name resolution | DC01 resolves to 192.168.8.20            |
| External name resolution | Public domains resolve successfully      |
| SRV record resolution    | Active Directory LDAP service discovered |
| Reverse lookup           | IP address resolves to DC01 FQDN         |
| DNS diagnostics          | No unresolved critical DNS errors        |

### Validation Commands

```powershell
Get-DnsServerZone
Get-DnsServerForwarder
Resolve-DnsName dc01.ad.nexacorp.test
Resolve-DnsName google.com
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.ad.nexacorp.test
Resolve-DnsName 192.168.8.20 -Type PTR
dcdiag /test:DNS
```

## Security and Design Considerations

- Use Active Directory-integrated DNS zones.
- Restrict dynamic updates to secure updates.
- Avoid external DNS resolvers on domain member network adapters.
- Maintain centralized DNS management.
- Support forward and reverse name resolution.

## Current Limitations

DNS services currently depend on a single domain controller. Additional DNS redundancy is planned for future infrastructure improvements.
