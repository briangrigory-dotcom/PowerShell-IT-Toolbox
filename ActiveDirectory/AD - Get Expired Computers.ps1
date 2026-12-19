import-module activedirectory 

$logdate = Get-Date -format yyyyMMdd
$logfile = "c:\temp\ExpiredComputers - "+$logdate+".csv"
$domain = "headquarters.newcenturyhealth.com" 
$DaysInactive = 90 
$time = (Get-Date).Adddays(-($DaysInactive))
 
# Change this line to the specific OU that you want to search
$searchOU = "OU=Brea,OU=NCHMS_WORKSTATIONS,DC=Headquarters,DC=NewCenturyHealth,DC=com"

# Get all AD computers with LastLogon less than our time
Get-ADComputer -SearchBase $searchOU -Filter {LastLogon -lt $time -and enabled -eq $true} -Properties LastLogon, description | select-object Name,DistinguishedName, description, enabled,@{Name="Stamp"; Expression={[DateTime]::FromFileTime($_.LastLogon)}} | export-csv $logfile -notypeinformation
