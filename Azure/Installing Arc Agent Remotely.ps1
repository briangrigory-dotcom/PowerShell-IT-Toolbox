$sessions = New-PSSession -ComputerName LSS
Connect-AzConnectedMachine -ResourceGroupName DefaultResourceGroup-WUS -Location westus2 -PSSession $sessions

$sessions = New-PSSession -ComputerName CACHEDEVSRV
Connect-AzConnectedMachine -ResourceGroupName DefaultResourceGroup-WUS -Location westus2 -PSSession $sessions
