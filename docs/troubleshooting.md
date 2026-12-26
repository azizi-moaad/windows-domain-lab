# Troubleshooting

## Mapped drives did not appear
- **Symptom:** no `H:` drive for an HR user, although the share opened manually.
- **Checks:** `gpresult` showed the GPO applied and the user in `GG_HR`. `Drives.xml` in SYSVOL had `sid=""` in every targeting filter.
- **Cause:** group names were typed without being resolved, so targeting could not match.
- **Fix:** picked each group with the browse button and Check Names.
- **Verification:** `HR (H:)` appeared after signing in again.

## Domain join succeeded but rename failed (FS01)
- **Symptom:** "The directory service is busy".
- **Fix:** restarted, then ran `Rename-Computer` with domain credentials.

## Share script failed on FS01
- **Symptom:** "A drive with the name 'E' does not exist".
- **Cause:** the data disk had not been added to the VM.
- **Fix:** added the virtual disk, initialized and formatted it, ran the script again.

## File restore reported "backup not found"
- **Cause:** the version identifier in the command did not match an existing backup.
- **Fix:** read it from `wbadmin get versions` instead of typing it.

## dcdiag warnings
DFSREvent and SystemLog report old events (QEMU guest agent timeouts, setup reboots).
SYSVOL and NETLOGON are shared and DNS resolves.
