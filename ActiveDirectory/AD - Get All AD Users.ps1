Get-ADuser | Select givenName,surName,emailAddress | Export-CSV C:\Users\bgrigory\Downloads\Exported.csv
Get-ADUser -SearchBase "OU=Brea,OU=NCHMS_USERS,DC=Headquarters,DC=NewCenturyHealth,DC=com" -Filter 'Description -like "Intake*"' | FT Name | Out-File "C:\Intake.txt"

Get-ADUser -Filter 'enabled -eq $true' |fl name | Out-file "C:\temp\AllActiveUsers.csv"

# Get a listing of Disabled Users. Helpful in auditing O365 licences.
Get-ADUser -SearchBase "OU=NCHMS_Disabled_Users,DC=Headquarters,DC=NewCenturyHealth,DC=com" -Filter * | Out-GridView

# This is a good one:
Get-ADUser -Filter * -Properties DisplayName, EmailAddress, Title | select DisplayName, EmailAddress, Title | Export-CSV "C:\Temp\Email_Addresses.csv"