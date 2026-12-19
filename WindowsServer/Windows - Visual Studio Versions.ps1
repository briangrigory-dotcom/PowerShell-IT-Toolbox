# Define the list of servers
$servers = @(
    "appint0",
    "az-sftp-01",
    "claimsrpa",
    "datamover",
    "deploycp1",
    "deploycp2",
    "devuipath01",
    "devuipws1",
    "devuipws2",
    "devuipws3",
    "devuipws4",
    "emsdev",
    "itbuild"
)

# Function to get the Visual Studio version
function Get-VSVersion {
    param (
        [string]$server
    )

    $paths = @(
        "C$\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2022\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2022\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2022\Community\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2022\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2022\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2019\Community\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2019\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2019\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2019\Community\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2019\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2019\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2017\Community\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2017\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2017\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2017\Community\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2017\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2017\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2015\Community\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2015\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio\2015\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2015\Community\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2015\Professional\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio\2015\Enterprise\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio 14.0\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio 14.0\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio 12.0\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio 12.0\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio 11.0\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio 11.0\Common7\IDE\devenv.exe",
        "C$\Program Files\Microsoft Visual Studio 10.0\Common7\IDE\devenv.exe",
        "C$\Program Files (x86)\Microsoft Visual Studio 10.0\Common7\IDE\devenv.exe"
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

# Loop through each server and get Visual Studio version
foreach ($server in $servers) {
    $results += Get-VSVersion -server $server
}

# Display the results
$results | Format-Table -AutoSize
