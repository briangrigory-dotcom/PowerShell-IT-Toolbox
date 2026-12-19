# Path to the servers.txt file
$serversFilePath = "C:\temp\servers.txt"

# Read the list of servers from the file
if (Test-Path -Path $serversFilePath) {
    $servers = Get-Content -Path $serversFilePath
} else {
    Write-Error "servers.txt file not found at C:\temp. Please create a servers.txt file with a list of server names."
    exit
}

# Function to check for the presence and size of the Memory.dmp file
function Get-MemoryDumpFileSize {
    param (
        [string]$ComputerName
    )
    try {
        $remotePath = "\\${ComputerName}\C$\windows\memory.dmp"
        if (Test-Path -Path $remotePath) {
            $fileInfo = Get-Item -Path $remotePath
            $fileSizeGB = [math]::Round($fileInfo.Length / 1GB, 2)
            return "Memory.dmp found on ${ComputerName}, Size: ${fileSizeGB} GB"
        } else {
            return "Memory.dmp not found on ${ComputerName}"
        }
    } catch {
        return "Error accessing ${ComputerName}: $(${($_.Exception.Message)})"
    }
}

# Loop through each server and check for the Memory.dmp file size
$results = @()
foreach ($server in $servers) {
    $result = Get-MemoryDumpFileSize -ComputerName $server
    $results += $result
}

# Output the results
$results | ForEach-Object { Write-Output $_ }
