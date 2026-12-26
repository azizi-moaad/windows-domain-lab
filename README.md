# Windows Domain Lab

A small company network built from scratch: Active Directory, DNS, DHCP,
Group Policy, file storage, least privilege, backup and restore.

**Status:** in progress

## Architecture

```mermaid
graph TD
    Host[CachyOS host - KVM/libvirt] --> Net[Lab network 192.168.10.0/24]
    Net --> DC01[DC01: AD DS, DNS, DHCP]
    Net --> FS01[FS01: file shares, backup]
    Net --> CL01[CL01: Windows 11 client]
```

## Progress

- [x] 0. Design and repo setup
- [x] 1. Virtualization
- [x] 2. Active Directory and DNS
- [x] 3. DHCP
- [x] 4. Users and groups with PowerShell
- [ ] 5. Least privilege
- [ ] 6. Storage and file shares
- [ ] 7. Group Policy
- [ ] 8. Backup and restore
- [ ] 9. Health check and polish
