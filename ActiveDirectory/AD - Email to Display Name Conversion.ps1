# Import the Active Directory module
Import-Module ActiveDirectory

# Path to the file containing usernames
$usernameListPath = "C:\temp\emails.txt"

# Read the list of usernames
$usernames = Get-Content -Path $usernameListPath

# Function to get the Display Name and account status of a user based on username (sAMAccountName)
function Get-UserInfoByUsername {
    param (
        [Parameter(Mandatory = $true)]
        [string]$Username
    )
    
    # Query Active Directory for the user with the given username
    try {
        $user = Get-ADUser -Filter { sAMAccountName -eq $Username } -Properties DisplayName, Enabled -ErrorAction Stop
        if ($user) {
            return [PSCustomObject]@{
                Username    = $Username
                DisplayName = $user.DisplayName
                Enabled     = $user.Enabled
            }
        } else {
            return [PSCustomObject]@{
                Username    = $Username
                DisplayName = "User not found"
                Enabled     = $null
            }
        }
    } catch {
        return [PSCustomObject]@{
            Username    = $Username
            DisplayName = "User not found"
            Enabled     = $null
        }
    }
}

# Create an empty array to hold the results
$results = @()

# Iterate over each username and get the corresponding Display Name and account status
foreach ($username in $usernames) {
    $userInfo = Get-UserInfoByUsername -Username $username
    $results += $userInfo
}

# Output the results
$results | Format-Table -AutoSize

# Optionally, you can export the results to a CSV file
$results | Export-Csv -Path "C:\path\to\output.csv" -NoTypeInformation
