Install-Module -Name Az -Repository PSGallery -Force
Update-Module -Name Az -Force
Connect-AzAccount
Get-AzSubscription
Connect-AzureAD

az account list
az account set --subscription '0587866f-40b1-466d-a75b-a0152b75bf33'


Get-AzRoleAssignment -ResourceGroupName "Global Reader"  | Select DisplayName
