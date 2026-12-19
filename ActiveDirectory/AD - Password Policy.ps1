# Import the Active Directory module if not already imported
Import-Module ActiveDirectory

# Get the default domain password policy
$passwordPolicy = Get-ADDefaultDomainPasswordPolicy

# Display the password policy
Write-Host "Default Password Policy:" -ForegroundColor Cyan
Write-Host "---------------------------------"
Write-Host "Minimum Password Length: $($passwordPolicy.MinPasswordLength)"
Write-Host "Maximum Password Age: $($passwordPolicy.MaxPasswordAge.Days) days"
Write-Host "Minimum Password Age: $($passwordPolicy.MinPasswordAge.Days) days"
Write-Host "Password History Count: $($passwordPolicy.PasswordHistoryCount)"
Write-Host "Complexity Enabled: $($passwordPolicy.ComplexityEnabled)"
Write-Host "Reversible Encryption Enabled: $($passwordPolicy.ReversibleEncryptionEnabled)"
Write-Host "---------------------------------"
