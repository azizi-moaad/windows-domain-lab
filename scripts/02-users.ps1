$base = "OU=Corp," + (Get-ADDomain).DistinguishedName
$users = Import-Csv "$PSScriptRoot\..\data\users.csv"
$password = Read-Host "Temporary password (12+ characters)" -AsSecureString

foreach ($u in $users) {
    $group = "GG_$($u.Department)"
    if (-not (Get-ADGroup -Filter "Name -eq '$group'")) {
        New-ADGroup -Name $group -GroupScope Global -Path "OU=Groups,$base"
    }

    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($u.Username)'")) {
        New-ADUser -Name "$($u.FirstName) $($u.LastName)" `
            -GivenName $u.FirstName -Surname $u.LastName `
            -SamAccountName $u.Username -UserPrincipalName "$($u.Username)@corp.internal" `
            -Department $u.Department -Path "OU=$($u.Department),OU=Users,$base" `
            -AccountPassword $password -ChangePasswordAtLogon $true -Enabled $true
        Write-Output "Created $($u.Username)"
    }
    Add-ADGroupMember -Identity $group -Members $u.Username
}
