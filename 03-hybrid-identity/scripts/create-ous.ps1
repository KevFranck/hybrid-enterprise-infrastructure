# NexaCorp Active Directory OU deployment

Import-Module ActiveDirectory

$Domain = (Get-ADDomain).DistinguishedName
$BaseOU = "OU=NexaCorp,$Domain"

function Create-OU {
    param ($Name, $Path)

    $DN = "OU=$Name,$Path"

    $ExistingOU = Get-ADOrganizationalUnit `
        -Identity $DN `
        -ErrorAction SilentlyContinue

    if (-not $ExistingOU) {
        New-ADOrganizationalUnit -Name $Name `
            -Path $Path `
            -ProtectedFromAccidentalDeletion $true

        Write-Host "Created: $Name"
    }
    else {
        Write-Host "Already exists: $Name"
    }
}

# Create root OU
Create-OU -Name "NexaCorp" -Path $Domain

# Create main OUs
$OUs = "Users", "Workstations", "Servers",
       "Groups", "Admins", "Service Accounts"

foreach ($OU in $OUs) {
    Create-OU -Name $OU -Path $BaseOU
}

# Create departmental OUs
$Departments = "IT", "Finance", "HR",
               "Sales", "Management"

foreach ($Department in $Departments) {
    Create-OU -Name $Department `
        -Path "OU=Users,$BaseOU"
}
