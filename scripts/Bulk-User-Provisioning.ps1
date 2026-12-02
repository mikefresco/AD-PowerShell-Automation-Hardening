<#
.SYNOPSIS
    Automates Active Directory user provisioning from CSV with RBAC group assignment.
.DESCRIPTION
    Reads HR onboarding CSV, creates AD accounts in department OUs, enforces password change at logon,
    and assigns security groups based on job role.
#>

Import-Module ActiveDirectory

$Users = Import-Csv -Path "..\sample-data\new_hires.csv"
$Domain = "corp.fernandezlab.local"

foreach ($User in $Users) {
    $Username = ($User.FirstName.Substring(0,1) + $User.LastName).ToLower()
    $UPN = "$Username@$Domain"
    $OU = "OU=$($User.Department),OU=CorpUsers,DC=corp,DC=fernandezlab,DC=local"
    $Password = ConvertTo-SecureString $User.TempPassword -AsPlainText -Force

    if (Get-ADUser -Filter "SamAccountName -eq '$Username'") {
        Write-Warning "User $Username already exists. Skipping."
        continue
    }

    try {
        New-ADUser `
            -Name "$($User.FirstName) $($User.LastName)" `
            -GivenName $User.FirstName `
            -Surname $User.LastName `
            -SamAccountName $Username `
            -UserPrincipalName $UPN `
            -Department $User.Department `
            -Title $User.Title `
            -Path $OU `
            -AccountPassword $Password `
            -ChangePasswordAtLogon $true `
            -Enabled $true

        Add-ADGroupMember -Identity "GRP_$($User.Department)_Standard" -Members $Username
        Write-Output "[SUCCESS] Provisioned $Username in $OU"
    }
    catch {
        Write-Error "[ERROR] Failed to provision $Username : $_"
    }
}
