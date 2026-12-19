# Path to the text file containing the list of servers
$serverListPath = "C:\temp\servers.txt" # Update this path to where your servers.txt is located

# Read the server names or IP addresses from the text file
$servers = Get-Content -Path $serverListPath

# Function to check if IIS is installed on a remote server
function Check-IISInstallation {
    param (
        [string]$ServerName
    )

    Invoke-Command -ComputerName $ServerName -ScriptBlock {
        $iisFeature = Get-WindowsFeature -Name Web-Server
        if ($iisFeature.Installed) {
            return "IIS is installed"
        } else {
            return "IIS is not installed"
        }
    } -ErrorAction SilentlyContinue
}

# Loop through each server and check IIS installation
foreach ($server in $servers) {
    Write-Host "Checking IIS installation for server: $server"
    $result = Check-IISInstallation -ServerName $server

    if ($result -eq "IIS is installed") {
        Write-Host "Server: $server - $result" -ForegroundColor Green
    } elseif ($result -eq "IIS is not installed") {
        Write-Host "Server: $server - $result" -ForegroundColor Red
    } else {
        Write-Host "Server: $server - Could not connect or check IIS installation" -ForegroundColor Yellow
    }
}
