# Define the remote server name
$remoteServer = "DMOBIDATACA2"

# Define the script block to be executed on the remote server
$scriptBlock = {
    # Set the threshold for file size (1GB)
    $sizeThreshold = 1GB

    # Get the list of files over 1GB in size
    $largeFiles = Get-ChildItem -Path "C:\" -Recurse -File | Where-Object { $_.Length -gt $sizeThreshold }

    # Output the results
    $largeFiles | Select-Object FullName, Length
}

# Use Invoke-Command to run the script block on the remote server
Invoke-Command -ComputerName $remoteServer -ScriptBlock $scriptBlock
