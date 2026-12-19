$serverName = "ITGBIAPPSCA1"

# Define the registry path and property for NLA
$regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp"
$propertyName = "UserAuthentication"
$newValue = 1  # 1 = Enable NLA, 0 = Disable NLA

# Check if the server is reachable
if (Test-Connection -ComputerName $serverName -Count 2 -Quiet) {
    Write-Host "Connected to $serverName. Enabling NLA..."

    # Run the registry update remotely
    Invoke-Command -ComputerName $serverName -ScriptBlock {
        param($regPath, $propertyName, $newValue)

        # Update the registry
        Set-ItemProperty -Path $regPath -Name $propertyName -Value $newValue
        Write-Host "NLA has been enabled."

        # Restart Remote Desktop Services
        Restart-Service -Name TermService -Force
        Write-Host "Remote Desktop Services restarted."

    } -ArgumentList $regPath, $propertyName, $newValue

    Write-Host "Network Level Authentication (NLA) is now enabled on $serverName."
} else {
    Write-Host "Error: Unable to reach $serverName. Check network connectivity."
}
