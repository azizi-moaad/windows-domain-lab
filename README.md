# Windows Domain Lab

A small company network (`corp.internal`) built on KVM: Active Directory, DNS, DHCP,
Group Policy, file shares, least privilege, backup and restore.

## Architecture

```mermaid
graph TD
    Host[CachyOS host - KVM/libvirt] --> Net[Lab network 192.168.10.0/24]
    Net --> DC01[DC01 Server 2022: AD DS, DNS, DHCP]
    Net --> FS01[FS01 Server 2022 Core: file shares, backup]
    Net --> CL01[CL01: Windows 10 Pro client]
```

## What it does
- OU structure and user provisioning from a CSV file, with offboarding
- Separate admin account and delegated password reset for a helpdesk group
- Department shares with AGDLP groups, NTFS permissions and quotas
- Group Policy: drive mapping, screen lock, firewall, restricted Control Panel
- AD Recycle Bin and Windows Server Backup, both restore-tested

## Scripts
| Script | Runs on | Does |
| --- | --- | --- |
| `01-ous.ps1` | DC01 | Creates the OU structure |
| `02-users.ps1` | DC01 | Creates users and groups from `data/users.csv` |
| `03-offboard.ps1` | DC01 | Disables and moves an account |
| `04-groups.ps1` | DC01 | Creates domain local groups |
| `05-shares.ps1` | FS01 | Creates shares, permissions and quotas |
| `06-gpo.ps1` | DC01 | Creates and links the GPOs ([drive mappings are added by hand](runbooks/drive-maps.md)) |
| `07-health.ps1` | DC01 | Health report |

## Documentation
[Design](docs/00-design.md) · [Troubleshooting](docs/troubleshooting.md) ·
[Drive mappings](runbooks/drive-maps.md) ·
[Restore a file](runbooks/restore-file.md) · [Restore a user](runbooks/restore-user.md)

## Limitations
- One domain controller, no redundancy
- Windows 10 was chosen because of hardware limits (8 GB RAM). It is out of support; production would use Windows 11
- Backups are on virtual disks on the same physical drive

## Evidence

### DC01 network
![DC01 network](screenshots/01-dc01-network.png)

### Organizational units
![Organizational units](screenshots/02-ou-tree.png)

### DNS resolution
![DNS resolution](screenshots/03-dns-dcdiag.png)

### DHCP lease on the client
![DHCP lease on the client](screenshots/04-dhcp-lease.png)

### DHCP scope
![DHCP scope](screenshots/05-dhcp-scope.png)

### Users in the HR OU
![Users in the HR OU](screenshots/06-usershr.png)

### Offboarded account
![Offboarded account](screenshots/07-offboard.png)

### Delegated helpdesk rights
![Delegated helpdesk rights](screenshots/08-delegation.png)

### Shares and NTFS permissions
![Shares and NTFS permissions](screenshots/09-shares.png)

### Finance refused to an HR user
![Finance refused to an HR user](screenshots/10-share-accessfinance.png)

### Group Policy objects
![Group Policy objects](screenshots/11-gpo.png)

### Applied policies
![Applied policies](screenshots/12-gpresult.png)

### Mapped drive
![Mapped drive](screenshots/13-drive-map.png)

### Deleted user restored
![Deleted user restored](screenshots/14-user-restore.png)

### Deleted file restored
![Deleted file restored](screenshots/15-file-restore.png)

### Health report
![Health report](screenshots/16-health-report1.png)
