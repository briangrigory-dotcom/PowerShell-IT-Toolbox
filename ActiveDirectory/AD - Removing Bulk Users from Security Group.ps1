# Connect to Azure AD tenant and prompt for password

Connect-AzureAD

 

# Specify the source Active Directory group and destination Azure AD group names

$ADGroup = "NCH_M365E3"

 

# Read CSV file containing users' UPNs

$csvPath = "C:\Temp\Need_E1.csv"

$users = Import-Csv -Path $csvPath

 

# Loop through each user and perform the group membership changes

foreach ($user in $users) {

    $upn = $user.UPN

    $oid = Get-AzureADUser -Filter "UserPrincipalName eq '$upn'" | select ObjectId

 

    # Remove user from the source Active Directory group

    Remove-ADGroupMember -Identity $ADGroup -Members $upn.Split("@")[0] -Confirm:$false

}

 

# Disconnect from Azure AD tenant

Disconnect-AzureAD
