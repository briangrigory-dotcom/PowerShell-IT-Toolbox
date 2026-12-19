# Adding Users to the Azure Global Reader Role
# Install the AzureAD module if not already installed
Install-Module AzureAD -Force

# Connect to Azure AD
Connect-AzureAD

# Define the list of user UPNs to be added to the Global Reader role
$userUPNs = @("AEgberongbe@newcentuyhealth.com", "KMithalal@newcentuyhealth.com", "RMahajan@newcentuyhealth.com")

# Get the ObjectId of the Global Reader role
$role = Get-AzureADDirectoryRole | Where-Object { $_.DisplayName -eq "Global Reader" }

if ($role -eq $null) {
    Write-Host "Global Reader role not found."
    exit
}

# Add each user to the Global Reader role
foreach ($userUPN in $userUPNs) {
    # Get the user object
    $user = Get-AzureADUser -Filter "UserPrincipalName eq '$userUPN'"
    
    if ($user -eq $null) {
        Write-Host "User $userUPN not found."
    } else {
        # Add the user to the Global Reader role
        Add-AzureADDirectoryRoleMember -ObjectId $role.ObjectId -RefObjectId $user.ObjectId
        Write-Host "User $userUPN added to the Global Reader role."
    }
}
