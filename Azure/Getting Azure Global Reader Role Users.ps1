Getting Azure Global Reader Role Users

Connect-AzureAD                              
$role = Get-AzureADDirectoryRole | Where-Object { $_.DisplayName -eq "Global Reader" }
$members = Get-AzureADDirectoryRoleMember -ObjectId $role.ObjectId                    
$members
