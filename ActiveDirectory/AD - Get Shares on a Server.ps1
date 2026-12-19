# Define the server name
$serverName = "BITOOLSCA1"

# Retrieve all shares on the server, excluding hidden ones
Get-CimInstance -ClassName Win32_Share -ComputerName $serverName |
Where-Object { $_.Name -notlike '*$' } |
Select-Object Name, Path, Description |
Format-Table -AutoSize
