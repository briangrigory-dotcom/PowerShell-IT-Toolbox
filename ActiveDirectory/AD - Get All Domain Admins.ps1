# Import the Active Directory module
Import-Module ActiveDirectory

# Get the Domain Admins group
$domainAdminsGroup = Get-ADGroup -Identity "Domain Admins"

# Get the members of the Domain Admins group
$domainAdmins = Get-ADGroupMember -Identity $domainAdminsGroup -Recursive

# Display the members
$domainAdmins | Select-Object Name, SamAccountName | Format-Table -AutoSize
