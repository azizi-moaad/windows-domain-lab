"Health report: $(Get-Date)"
"`nServices"
Get-Service NTDS, DNS, DHCPServer, Netlogon, Kdc | Format-Table Name, Status
"Disks"
Get-Volume | Where-Object DriveLetter |
    Select-Object DriveLetter, @{n = "FreeGB"; e = { [math]::Round($_.SizeRemaining / 1GB, 1) } } | Format-Table
"Locked accounts"
Search-ADAccount -LockedOut | Select-Object SamAccountName
"`ndcdiag (problems only)"
dcdiag /q
"`nBackups"
wbadmin get versions -backupTarget:E:
