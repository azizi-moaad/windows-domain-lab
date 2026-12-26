$corp = "OU=Corp," + (Get-ADDomain).DistinguishedName

New-GPO -Name "Computer baseline" | Out-Null
Set-GPRegistryValue -Name "Computer baseline" -Key "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" -ValueName "InactivityTimeoutSecs" -Type DWord -Value 600
Set-GPRegistryValue -Name "Computer baseline" -Key "HKLM\SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile" -ValueName "EnableFirewall" -Type DWord -Value 1
New-GPLink -Name "Computer baseline" -Target "OU=Computers,$corp"

New-GPO -Name "Restrict Control Panel" | Out-Null
Set-GPRegistryValue -Name "Restrict Control Panel" -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -ValueName "NoControlPanel" -Type DWord -Value 1
foreach ($dept in "HR", "Finance", "Sales") {
    New-GPLink -Name "Restrict Control Panel" -Target "OU=$dept,OU=Users,$corp"
}

New-GPO -Name "Drive maps" | New-GPLink -Target "OU=Users,$corp"
