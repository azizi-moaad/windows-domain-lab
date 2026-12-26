# Restore a deleted user

**When:** an account was deleted by mistake. Requires the AD Recycle Bin (enabled).

Run on DC01 as a domain admin, replacing `username`:

```powershell
Get-ADObject -Filter 'SamAccountName -eq "username"' -IncludeDeletedObjects | Select-Object Name, Deleted
Get-ADObject -Filter 'SamAccountName -eq "username"' -IncludeDeletedObjects | Restore-ADObject
Get-ADUser username
```

**Verify:** the account is back in its OU with its group memberships.

**Tested:** 26 December 2026 with `test.restore2`.
