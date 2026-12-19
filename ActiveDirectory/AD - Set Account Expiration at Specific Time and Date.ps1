Set-ADAccountExpiration -Identity APERKINS -DateTime '10/01/2020 13:00'
Get-ADUser -Identity APERKINS -Properties AccountExpirationDate | Select-Object -Property SamAccountName, AccountExpirationDate

Set-ADAccountExpiration -Identity AGADIRAJU -DateTime '10/09/2020 17:00'
Get-ADUser -Identity AGADIRAJU -Properties AccountExpirationDate | Select-Object -Property SamAccountName, AccountExpirationDate

