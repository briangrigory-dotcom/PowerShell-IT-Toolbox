# Path to the text file containing the list of servers
$serverListPath = "C:\Temp\servers1.txt" # Update this path to where your servers.txt is located

# Read the server names or IP addresses from the text file
$servers = Get-Content -Path $serverListPath

# Function to get IIS bindings from a remote server
function Get-IISBindings {
    param (
        [string]$ServerName
    )

    Invoke-Command -ComputerName $ServerName -ScriptBlock {
        Import-Module WebAdministration
        Get-WebBinding | Select-Object protocol, bindingInformation
    } -ErrorAction SilentlyContinue
}

# Loop through each server and get IIS bindings
foreach ($server in $servers) {
    Write-Host "Getting IIS bindings for server: $server"
    $bindings = Get-IISBindings -ServerName $server

    if ($bindings) {
        $bindings | ForEach-Object {
            Write-Host "Server: $server, Protocol: $($_.protocol), Binding Information: $($_.bindingInformation)"
        }
    } else {
        Write-Host "No bindings found or could not connect to server: $server"
    }
}
