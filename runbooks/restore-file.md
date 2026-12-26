# Restore a deleted file

**When:** a file on a department share was deleted. Run on FS01. The backup is on `F:`.

1. Read the latest backup version:

```powershell
$v = (wbadmin get versions -backupTarget:F: | Select-String "Version identifier:" | Select-Object -Last 1).ToString().Split(":",2)[1].Trim()
```

2. Restore into a separate folder, so nothing is overwritten:

```powershell
New-Item -ItemType Directory -Force E:\Restored | Out-Null
wbadmin start recovery -version:$v -backupTarget:F: -itemtype:File -items:E:\Shares\HR\restore-test.txt -recoverytarget:E:\Restored
```

3. **Verify:** open the restored file and check its content, then copy it back to the share.

Files created after the last backup cannot be recovered this way.

**Tested:** 26 December 2026 with `restore-test.txt`.
