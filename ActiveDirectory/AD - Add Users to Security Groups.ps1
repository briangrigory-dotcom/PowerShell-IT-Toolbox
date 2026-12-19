# Replace the group name and user SAMAccountNames with your actual values
$groupName = "AdminQAWebHost"
$userSAMAccountNames = "MEmprechtinger", "GMurugesan", "ALabetskiy", "VStirbu", "NSathappan", "EHameyie"

# Add multiple users to the specified group
Add-ADGroupMember -Identity $groupName -Members $userSAMAccountNames

# Replace the group name and user SAMAccountNames with your actual values
$groupName = "AdminQAAppint"
$userSAMAccountNames = "MEmprechtinger", "GMurugesan", "ALabetskiy", "VStirbu", "NSathappan", "EHameyie"

# Add multiple users to the specified group
Add-ADGroupMember -Identity $groupName -Members $userSAMAccountNames

# Replace the group name and user SAMAccountNames with your actual values
$groupName = "AdminITGDEVWEB"
$userSAMAccountNames = "MEmprechtinger", "GMurugesan", "ALabetskiy", "VStirbu", "NSathappan", "EHameyie"

# Add multiple users to the specified group
Add-ADGroupMember -Identity $groupName -Members $userSAMAccountNames