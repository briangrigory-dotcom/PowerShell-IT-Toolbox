# Simple script to check for users account expiration date and time.
# Ask for the username
$Username = Read-Host "Enter the user's AD username"

# Get password expiration information
$User = Get-ADUser -Identity $Username -Properties "msDS-UserPasswordExpiryTimeComputed"

# Convert expiration timestamp to readable date/time
$Expiry = [DateTime]::FromFileTime($User.'msDS-UserPasswordExpiryTimeComputed')

# Display results
Write-Host ""
Write-Host "User: $($User.SamAccountName)"
Write-Host "Password expires: $Expiry"
