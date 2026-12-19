# Function to get the password expiration date for a user
function Get-PasswordExpirationDate {
    param (
        [string]$username
    )

    # Import the Active Directory module
    Import-Module ActiveDirectory

    try {
        # Get the user object
        $user = Get-ADUser -Identity $username -Properties "msDS-UserPasswordExpiryTimeComputed" -ErrorAction Stop

        # Check if the property exists and is not null
        if ($user."msDS-UserPasswordExpiryTimeComputed") {
            # Get the password expiration time
            $expiryTime = [datetime]::FromFileTime($user."msDS-UserPasswordExpiryTimeComputed")
            # Output the expiration time
            return $expiryTime
        }
        else {
            Write-Output "Password expiration date is not available for this user (password may never expire)."
        }
    }
    catch {
        Write-Output "Error: User '$username' not found or does not have the 'msDS-UserPasswordExpiryTimeComputed' property."
    }
}

# Get the username
$username = (Read-Host "Enter the username").Trim()

# Get the password expiration date
$passwordExpirationDate = Get-PasswordExpirationDate -username $username

# Output the result
if ($passwordExpirationDate) {
    Write-Output "Password expiration date and time for ${username}: ${passwordExpirationDate}"
}
