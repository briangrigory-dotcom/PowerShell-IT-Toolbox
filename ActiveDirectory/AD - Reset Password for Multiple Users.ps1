# Specify the path to the text file containing a list of usernames
$usernamesFilePath = "C:\TEMP_LOCAL\Usernames.txt"

# Specify the Organizational Unit (OU) where users are located
#$ouPath = "OU= NCHMS_VENDORS,DC=Headquarters,DC=NewCenturyHealth,DC=com"
$ouPath = "OU=NCHMS_DISABLED_USERS,DC=Headquarters,DC=NewCenturyHealth,DC=com"
#$ouPath = "OU=NCH_USERS,OU=Admins,OU=CarePro,DC=Headquarters,DC=NewCenturyHealth,DC=com"
#$ouPath = "OU=NCHMS_SHARED_EMAIL_ACCOUNTS,DC=Headquarters,DC=NewCenturyHealth,DC=com"  # Replace with your actual domain details

# Read the list of usernames from the text file
$usernames = Get-Content $usernamesFilePath

# Loop through each username and set a random 12-character password
foreach ($username in $usernames) {
    # Generate a random password with numbers, uppercase letters, and symbols
    $password = -join ((33..47) + (58..64) + (91..96) + (123..126) + (65..90) + (97..122) + (48..57) | Get-Random -Count 12 | ForEach-Object { [char]$_ })

    # Get the user from the specified OU
    $user = Get-AdUser -Filter { SamAccountName -eq $username } -SearchBase $ouPath

    if ($user) {
        # Set the password for the user in Active Directory
        Set-AdAccountPassword -Identity $user -NewPassword (ConvertTo-SecureString -AsPlainText $password -Force) -Reset

        # Display the username and password (remove this line in production)
        Write-Output "Username: $username, Password: $password"
    } else {
        Write-Output "User $username not found in the specified OU."
    }
}

Write-Output "Password reset complete."
