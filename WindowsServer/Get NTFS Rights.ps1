Get-ACL \\fsca1\Finance\New Century\Month-Ends | Format-List

Get-WMIObject -ComputerName FSCA1 -Query "SELECT * FROM Win32_Share Where Type=0" | FT

# or

(Get-Acl -Path \\fsca1\F$\Shares\Groups\Finance\"New Century"\Month-End).Access
