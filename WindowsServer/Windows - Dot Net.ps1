# can you write me a script that can tell me what versions of Microsoft .NET Core are installed on a sever names ZEBRA?
# Define the server name
$server = "DEVUIPWS1"

# Function to get .NET Core versions
function Get-DotNetCoreVersions {
    param (
        [string]$server
    )

    # Paths to check for .NET Core versions
    $paths = @(
        "\\$server\C$\Program Files\dotnet\sdk",
        "\\$server\C$\Program Files\dotnet\shared\Microsoft.NETCore.App",
        "\\$server\C$\Program Files (x86)\dotnet\sdk",
        "\\$server\C$\Program Files (x86)\dotnet\shared\Microsoft.NETCore.App"
    )

    # Initialize an array to store results
    $results = @()

    foreach ($path in $paths) {
        if (Test-Path -Path $path) {
            $versions = Get-ChildItem -Path $path -Directory | Select-Object -ExpandProperty Name
            foreach ($version in $versions) {
                $results += [PSCustomObject]@{
                    Server = $server
                    Path = $path
                    Version = $version
                }
            }
        }
    }

    return $results
}

# Get .NET Core versions and display them
$dotNetCoreVersions = Get-DotNetCoreVersions -server $server
$dotNetCoreVersions | Format-Table -AutoSize
