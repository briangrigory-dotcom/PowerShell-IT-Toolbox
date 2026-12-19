Get-ADUser -SearchBase "OU=SAB Members,OU=NCHMS_EXTERNAL PORTAL,DC=Headquarters,DC=NewCenturyHealth,DC=com" -Filter * | select Name | Sort-Object -Descending


