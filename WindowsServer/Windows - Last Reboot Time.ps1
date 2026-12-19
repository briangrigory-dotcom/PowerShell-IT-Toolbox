# Define the remote server name
$serverName = "DIPLOMAT"

# Function to get the last restart time
function Get-LastRestartTime {
    param (
        [string]$ComputerName
    )
    
    # Query event log for Event ID 6005 (Event log service started)
    $lastBoot = Get-WinEvent -ComputerName $ComputerName -FilterHashtable @{LogName='System'; Id=6005} -MaxEvents 1

    # Query event log for Event ID 6006 (Event log service stopped)
    $lastShutdown = Get-WinEvent -ComputerName $ComputerName -FilterHashtable @{LogName='System'; Id=6006} -MaxEvents 1

    # Output the results
    [PSCustomObject]@{
        ServerName = $ComputerName
        LastRestartTime = $lastBoot.TimeCreated
        LastShutdownTime = $lastShutdown.TimeCreated
    }
}

# Get the last restart time for the specified server
$result = Get-LastRestartTime -ComputerName $serverName

# Display the result
$result | Format-Table -AutoSize
