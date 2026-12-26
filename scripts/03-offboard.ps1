param([Parameter(Mandatory)][string]$Username)

$user = Get-ADUser $Username -ErrorAction Stop
Disable-ADAccount $user
Get-ADPrincipalGroupMembership $user |
    Where-Object Name -ne "Domain Users" |
    ForEach-Object { Remove-ADGroupMember $_ -Members $user -Confirm:$false }
Move-ADObject $user -TargetPath ("OU=Disabled,OU=Corp," + (Get-ADDomain).DistinguishedName)
Write-Output "$Username disabled and moved"
