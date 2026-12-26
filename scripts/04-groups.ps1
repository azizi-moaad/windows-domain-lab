$path = "OU=Groups,OU=Corp," + (Get-ADDomain).DistinguishedName
foreach ($dept in "IT", "HR", "Finance", "Sales") {
    $name = "DL_${dept}_Modify"
    if (-not (Get-ADGroup -Filter "Name -eq '$name'")) {
        New-ADGroup -Name $name -GroupScope DomainLocal -Path $path
    }
    Add-ADGroupMember $name -Members "GG_$dept"
}
