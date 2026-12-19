Invoke-Command -ComputerName WebHostCA1 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | FT name
Invoke-Command -ComputerName WebHost2 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | FT name
Invoke-Command -ComputerName AppIntCA1 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | FT name
Invoke-Command -ComputerName AppInt2 -ScriptBlock{Get-LocalGroupMember -Name 'Administrators'} | FT name
