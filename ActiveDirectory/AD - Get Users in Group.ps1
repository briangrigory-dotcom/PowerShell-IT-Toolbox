# Function to get all members of a group, including nested group members
function Get-AllGroupMembers {
    param (
        [string]$GroupName
    )

    # Store the members in a hash set to avoid duplicates
    $members = @{}

    # Function to recursively get group members
    function Get-MembersRecursively {
        param (
            [string]$GroupDN
        )

        # Get the members of the current group
        $currentMembers = Get-ADGroupMember -Identity $GroupDN

        foreach ($member in $currentMembers) {
            # If the member is a group, recurse
            if ($member.objectClass -eq 'group') {
                Get-MembersRecursively -GroupDN $member.DistinguishedName
            } else {
                # Add the user to the hash set if not already added
                if (-not $members.ContainsKey($member.SamAccountName)) {
                    $user = Get-ADUser -Identity $member.SamAccountName
                    $members[$member.SamAccountName] = $user.Name
                }
            }
        }
    }

    # Get the DistinguishedName of the initial group
    $group = Get-ADGroup -Identity $GroupName
    if ($null -eq $group) {
        Write-Error "Group '$GroupName' not found."
        return
    }

    # Start the recursive function
    Get-MembersRecursively -GroupDN $group.DistinguishedName

    # Return the members
    return $members.Values
}

# Get all members of the "Zebra" group
$groupName = "nch_it_edi"
$allMembers = Get-AllGroupMembers -GroupName $groupName

# Sort the members alphabetically by name and output the results
$allMembers | Sort-Object | Format-Table -AutoSize
