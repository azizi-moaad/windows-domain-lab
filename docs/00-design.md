# Design

Domain: corp.internal (NetBIOS: CORP)
Departments: IT, HR, Finance, Sales

## IP plan (192.168.10.0/24)

| Device | Address |
|---|---|
| Host / gateway | 192.168.10.1 |
| DC01 | 192.168.10.10 |
| FS01 | 192.168.10.20 |
| DHCP clients | 192.168.10.100 - 192.168.10.200 |

DHCP is served by DC01, so libvirt DHCP stays off on this network.

## Naming

- Servers and clients: role + number (DC01, FS01, CL01)
- Users: first.last
- Groups: GG_ (global), DL_ (domain local)
