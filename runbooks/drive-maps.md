# Configure the drive mappings

`06-gpo.ps1` creates and links the empty **Drive maps** GPO. The mappings are Group Policy Preferences, added by hand on DC01 after running the script.

1. Open Group Policy Management, right-click **Drive maps** and select **Edit**.
2. Go to **User Configuration > Preferences > Windows Settings > Drive Maps**.
3. For each department, select **New > Mapped Drive**:
   - **Action:** Update
   - **Location:** `\\FS01\<department>`, for example `\\FS01\HR`
   - **Label as:** the department name
   - **Drive letter:** a fixed letter (HR uses `H:`)
4. On the **Common** tab, enable **Item-level targeting** and add a **Security Group** item for `GG_<department>`. Pick the group with the browse button, so its SID is saved.
5. **Verify:** sign in on CL01 as a user from that department, run `gpupdate /force`, sign out and in again, and check that the drive appears.

If a drive is missing, see [Troubleshooting](../docs/troubleshooting.md).
