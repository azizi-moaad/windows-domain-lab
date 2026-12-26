Install-WindowsFeature FS-Resource-Manager -IncludeManagementTools | Out-Null

foreach ($dept in "IT", "HR", "Finance", "Sales") {
    $folder = "E:\Shares\$dept"
    $group = "CORP\DL_${dept}_Modify"
    New-Item -ItemType Directory -Force $folder | Out-Null
    icacls $folder /inheritance:r /grant "SYSTEM:(OI)(CI)F" "BUILTIN\Administrators:(OI)(CI)F" "${group}:(OI)(CI)M"

    if (-not (Get-SmbShare -Name $dept -ErrorAction SilentlyContinue)) {
        New-SmbShare -Name $dept -Path $folder -ChangeAccess $group -FullAccess "BUILTIN\Administrators"
    }
    if (-not (Get-FsrmQuota -Path $folder -ErrorAction SilentlyContinue)) {
        New-FsrmQuota -Path $folder -Size 1GB
    }
}
