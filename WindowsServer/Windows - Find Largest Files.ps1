Enter-PSSession -ComputerName CA0062-i3050
Get-ChildItem C:\ -recurse | Sort-Object length -descending | select-object -first 20 | ft name, length -wrap -auto