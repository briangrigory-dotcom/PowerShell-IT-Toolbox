Get-ADDirectReports -Identity "Divya Tiwari"
Get-ADUser -Identity DTiwari -Properties directreports | Select-Object -ExpandProperty DirectReports