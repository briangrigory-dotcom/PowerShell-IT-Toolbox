# Can you take this list of users and add them to a security group called ZEBRA?
# Define the security group name
$groupName = "CareXchange Read Only"

# List of users to be added to the security group
$users = @(
    "jmer",
    "mpsoni",
    "JFrye",
    "KRonan",
    "jsnyder",
    "JLBrown",
    "AMuthalif",
    "Bsingh",
    "Gsuryavanshi",
    "Mchaudhari",
    "Pdeopujari",
    "Ssubudhi",
    "Ssayyed",
    "SShravage",
    "Vbhagat"
)

# Import the Active Directory module
Import-Module ActiveDirectory

# Loop through each user and add them to the security group
foreach ($user in $users) {
    try {
        # Add the user to the group
        Add-ADGroupMember -Identity $groupName -Members $user
        Write-Output "Successfully added $user to $groupName"
    } catch {
        Write-Output "Failed to add $user to $groupName. Error: $_"
    }
}
