# Import the Active Directory module
Import-Module ActiveDirectory

# Function to get user password policy information
function Get-UserPasswordPolicy {
    param (
        [Parameter(Mandatory = $true)]
        [string]$UserName
    )

    # Get user information
    $user = Get-ADUser -Identity $UserName -Properties "DisplayName", "PasswordLastSet", "msDS-UserPasswordExpiryTimeComputed"

    if ($null -eq $user) {
        Write-Host "User not found." -ForegroundColor Red
        return
    }

    # Get domain password policy
    $domain = (Get-ADDomain).DistinguishedName
    $passwordPolicy = Get-ADDefaultDomainPasswordPolicy -Identity $domain

    # Calculate password expiry date
    $passwordExpiry = [datetime]::FromFileTime([int64]::Parse($user."msDS-UserPasswordExpiryTimeComputed"))

    # Display user password policy information
    Write-Host "User: $($user.DisplayName)" -ForegroundColor Green
    Write-Host "----------------------------------------"
    Write-Host "Password Last Set: $($user.PasswordLastSet)"
    Write-Host "Password Expiry Date: $passwordExpiry"
    Write-Host "----------------------------------------"
    Write-Host "Domain Password Policy:"
    Write-Host "Minimum Password Age (days): $($passwordPolicy.MinPasswordAge.TotalDays)"
    Write-Host "Maximum Password Age (days): $($passwordPolicy.MaxPasswordAge.TotalDays)"
    Write-Host "Minimum Password Length: $($passwordPolicy.MinPasswordLength)"
    Write-Host "Password History Count: $($passwordPolicy.PasswordHistoryCount)"
    Write-Host "Password Complexity Enabled: $($passwordPolicy.ComplexityEnabled)"
    Write-Host "Reversible Encryption Enabled: $($passwordPolicy.ReversibleEncryptionEnabled)"
}

# Input user name
$userName = Read-Host "Enter the username (sAMAccountName) of the user"

# Get and display the user's password policy information
Get-UserPasswordPolicy -UserName $userName
