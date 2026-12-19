# Define the list of servers
$servers = @("mgmtca2", "qaappint4", "qacrmca1", "qawebhost3" , "qawebhost4" , "sccm" , "wdvapcpintdbg01")

# Function to get Chrome version from a remote server
function Get-ChromeVersion {
    param (
        [string]$ComputerName
    )
    try {
        $remoteCommand = {
            $chromePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
            $chromePathX86 = "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"

            if (Test-Path $chromePath) {
                $version = (Get-Item $chromePath).VersionInfo.ProductVersion
            } elseif (Test-Path $chromePathX86) {
                $version = (Get-Item $chromePathX86).VersionInfo.ProductVersion
            } else {
                $version = "Google Chrome not found"
            }

            return $version
        }

        $chromeVersion = Invoke-Command -ComputerName $ComputerName -ScriptBlock $remoteCommand
        return $chromeVersion
    } catch {
        return "Error: $_"
    }
}

# Create an array to hold the results
$results = @()

# Loop through each server and get the Chrome version
foreach ($server in $servers) {
    $version = Get-ChromeVersion -ComputerName $server
    $results += [PSCustomObject]@{
        Server = $server
        ChromeVersion = $version
    }
}

# Output the results
$results | Format-Table -AutoSize