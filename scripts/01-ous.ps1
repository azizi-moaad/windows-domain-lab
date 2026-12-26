$base = (Get-ADDomain).DistinguishedName

function Add-Ou($Name, $Path) {
    $found = Get-ADOrganizationalUnit -LDAPFilter "(ou=$Name)" -SearchBase $Path -SearchScope OneLevel
    if (-not $found) { New-ADOrganizationalUnit -Name $Name -Path $Path }
}

Add-Ou "Corp" $base
$corp = "OU=Corp,$base"
foreach ($name in "Users", "Groups", "Computers", "Servers", "Admins", "Disabled") { Add-Ou $name $corp }
foreach ($dept in "IT", "HR", "Finance", "Sales") { Add-Ou $dept "OU=Users,$corp" }
