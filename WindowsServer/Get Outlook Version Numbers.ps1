# Define the list of servers
$servers = @(
    "ABBYOCR",
    "BIAPPS",
    "BISCOM",
    "DEVUIPWS1",
    "DEVUIPWS2",
    "DEVUIPWS4",
    "IT-UTIL-01"
)

# Function to get the Outlook version
function Get-OutlookVersion {
    param (
        [string]$server
    )

    $paths = @(
        "C$\Program Files\Microsoft Office\root\Office16\Outlook.exe",
        "C$\Program Files (x86)\Microsoft Office\root\Office16\Outlook.exe",
        "C$\Program Files\Microsoft Office\Office16\Outlook.exe",
        "C$\Program Files (x86)\Microsoft Office\Office16\Outlook.exe"
    )

    foreach ($path in $paths) {
        $fullPath = "\\$server\$path"
        if (Test-Path -Path $fullPath) {
            $fileInfo = Get-Item -Path $fullPath
            return [PSCustomObject]@{
                Server = $server
                Path = $fullPath
                Version = (Get-ItemProperty -Path $fileInfo.FullName).VersionInfo.ProductVersion
            }
        }
    }

    return [PSCustomObject]@{
        Server = $server
        Path = "Not Found"
        Version = "N/A"
    }
}

# Initialize an array to store results
$results = @()

# Loop through each server and get Outlook version
foreach ($server in $servers) {
    $results += Get-OutlookVersion -server $server
}

# Display the results
$results | Format-Table -AutoSize
