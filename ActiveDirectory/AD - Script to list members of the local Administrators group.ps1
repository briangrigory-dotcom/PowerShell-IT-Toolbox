# Script to list members of the local Administrators group

# Define the group name
$groupName = "Administrators"

try {
    # Get the members of the Administrators group
    $members = Get-LocalGroupMember -Group $groupName

    # Check if there are any members
    if ($members) {
        Write-Host "Members of the local Administrators group:" -ForegroundColor Green
        Write-Host "---------------------------------------------"
        
        # Loop through each member and display their name and type (User/Group)
        foreach ($member in $members) {
            Write-Host "Name: $($member.Name)"
            Write-Host "Type: $($member.ObjectClass)"
            Write-Host "SID: $($member.SID)"
            Write-Host "---------------------------------------------"
        }
    } else {
        Write-Host "No members found in the Administrators group." -ForegroundColor Yellow
    }
}
catch {
    Write-Host "An error occurred while retrieving the Administrators group members:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}