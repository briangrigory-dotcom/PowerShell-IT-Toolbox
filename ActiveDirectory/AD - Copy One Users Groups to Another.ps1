# Define the usernames
$sourceUser = "TRamani"
$targetUser = "RKumpati"

# Import the Active Directory module
Import-Module ActiveDirectory

# Get the source user's group memberships
$groups = Get-ADUser -Identity $sourceUser -Properties MemberOf | Select-Object -ExpandProperty MemberOf

# Add the target user to each group
foreach ($group in $groups) {
    Add-ADGroupMember -Identity $group -Members $targetUser
}

Write-Host "Group memberships for $sourceUser have been copied to $targetUser."
