# Ensure the Active Directory module is imported
Import-Module ActiveDirectory

# Define the output file path
$outputFile = "C:\temp\ADUsersInfo.csv"

# Retrieve the list of users and their specified properties
$users = Get-ADUser -Filter * -Properties Enabled, CanonicalName, DistinguishedName, SamAccountName, UserPrincipalName, PasswordNeverExpires, WhenCreated, LastLogonDate, DisplayName, EmailAddress, Description | Select-Object Enabled, CanonicalName, DistinguishedName, SamAccountName, UserPrincipalName, PasswordNeverExpires, WhenCreated, LastLogonDate, DisplayName, EmailAddress, Description

# Export the results to a CSV file
$users | Export-Csv -Path $outputFile -NoTypeInformation

# Output the path to the CSV file
Write-Output "User information has been exported to $outputFile"
